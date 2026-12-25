package com.reactnativecommunity.webview;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.net.ConnectivityManager;
import android.net.Network;
import android.net.NetworkCapabilities;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;
import android.widget.Toast;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.net.HttpURLConnection;
import java.net.InetAddress;
import java.net.ServerSocket;
import java.net.Socket;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentLinkedQueue;
import java.util.concurrent.CopyOnWriteArrayList;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.concurrent.atomic.AtomicLong;
import org.json.JSONArray;
import org.json.JSONObject;

public class NMDownloadManager {
    private static volatile Context sContext;
    private static volatile File sRootDir;
    private static volatile ServerSocket sServer;
    private static volatile int sPort = 0;
    private static volatile boolean sInitialized = false;
    private static volatile boolean sNetCallbackRegistered = false;

    private static volatile boolean sAllowWifi = true;
    private static volatile boolean sAllowCellular = true;

    private static final String PREFS_NAME = "nm_dl_network_prefs";
    private static final String KEY_WIFI = "allow_wifi";
    private static final String KEY_CELLULAR = "allow_cellular";

    private static final int IO_BUFFER_SIZE = 131072;
    private static final int HLS_MAX_WORKERS = 8;
    private static final int MP4_MAX_CHUNKS = 8;

    private static final Object INDEX_LOCK = new Object();
    private static final ConcurrentHashMap<String, JSONObject> sItems = new ConcurrentHashMap<>();
    private static final ArrayList<String> sOrder = new ArrayList<>();
    private static final ConcurrentHashMap<String, JobControl> sActiveJobs = new ConcurrentHashMap<>();
    private static volatile java.lang.ref.WeakReference<Activity> sCurrentActivityRef = null;
    private static final Handler sMainHandler = new Handler(Looper.getMainLooper());
    private static final Runnable sDelayedOfflineCheck = new Runnable() {
        @Override
        public void run() {
            if (sContext != null && !isNetworkOnline(sContext)) {
                Activity act = sCurrentActivityRef != null ? sCurrentActivityRef.get() : NMDisplayController.getActivity();
                if (act != null && !act.isFinishing()) {
                    showOfflineWebView(act);
                }
            }
        }
    };

    private static final class JobControl {
        final AtomicBoolean paused = new AtomicBoolean(false);
        final AtomicBoolean canceled = new AtomicBoolean(false);
        final CopyOnWriteArrayList<HttpURLConnection> activeConns = new CopyOnWriteArrayList<>();
        volatile Thread workerThread = null;
    }

    static {
        try {
            System.setProperty("http.keepAlive", "true");
            System.setProperty("http.maxConnections", "64");
        } catch (Throwable ignored) {}
    }

    public static synchronized void init(Context ctx) {
        if (ctx == null) return;
        if (ctx instanceof Activity) {
            sCurrentActivityRef = new java.lang.ref.WeakReference<>((Activity) ctx);
        }
        sContext = ctx.getApplicationContext();
        loadNetworkPrefsLocked();
        if (sRootDir == null) {
            sRootDir = new File(sContext.getFilesDir(), "nm_downloads");
            if (!sRootDir.exists()) sRootDir.mkdirs();
        }
        if (!sInitialized) {
            loadIndexLocked();
            sInitialized = true;
        }
        registerNetworkCallbackOnce();
        ensureServer();
    }

    private static void loadNetworkPrefsLocked() {
        try {
            if (sContext == null) return;
            SharedPreferences sp = sContext.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            sAllowWifi = sp.getBoolean(KEY_WIFI, true);
            sAllowCellular = sp.getBoolean(KEY_CELLULAR, true);
        } catch (Throwable ignored) {}
    }

    private static void registerNetworkCallbackOnce() {
        if (sNetCallbackRegistered || sContext == null || Build.VERSION.SDK_INT < 24) return;
        try {
            ConnectivityManager cm = (ConnectivityManager) sContext.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return;
            cm.registerDefaultNetworkCallback(new ConnectivityManager.NetworkCallback() {
                @Override
                public void onAvailable(Network network) {
                    sMainHandler.removeCallbacks(sDelayedOfflineCheck);
                    enforceNetworkPolicyAll();
                }

                @Override
                public void onCapabilitiesChanged(Network network, NetworkCapabilities caps) {
                    if (caps != null && caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) {
                        sMainHandler.removeCallbacks(sDelayedOfflineCheck);
                    }
                    enforceNetworkPolicyAll();
                }

                @Override
                public void onLost(Network network) {
                    enforceNetworkPolicyAll();
                    sMainHandler.removeCallbacks(sDelayedOfflineCheck);
                    sMainHandler.postDelayed(sDelayedOfflineCheck, 700L);
                }
            });
            sNetCallbackRegistered = true;
        } catch (Throwable ignored) {}
    }

    public static String getActiveTransport(Context ctx) {
        if (ctx == null) return "wifi";
        try {
            ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return "offline";
            if (Build.VERSION.SDK_INT >= 23) {
                Network n = cm.getActiveNetwork();
                if (n == null) return "offline";
                NetworkCapabilities nc = cm.getNetworkCapabilities(n);
                if (nc == null || !nc.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)) {
                    return "offline";
                }
                if (nc.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) || nc.hasTransport(NetworkCapabilities.TRANSPORT_ETHERNET)) {
                    return "wifi";
                }
                if (nc.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR)) {
                    return "cellular";
                }
                return "other";
            } else {
                android.net.NetworkInfo ni = cm.getActiveNetworkInfo();
                if (ni == null || !ni.isConnected()) return "offline";
                int t = ni.getType();
                if (t == ConnectivityManager.TYPE_WIFI || t == ConnectivityManager.TYPE_ETHERNET) return "wifi";
                if (t == ConnectivityManager.TYPE_MOBILE) return "cellular";
                return "other";
            }
        } catch (Throwable ignored) {
            return "offline";
        }
    }

    private static String checkNetworkBlockReason(Context ctx) {
        if (!sAllowWifi && !sAllowCellular) {
            return "Enable Wi-Fi or Mobile Data in Download Settings";
        }
        String tr = getActiveTransport(ctx);
        if ("wifi".equals(tr) && !sAllowWifi) {
            return "Waiting for Mobile Data (Wi-Fi downloads off)";
        }
        if ("cellular".equals(tr) && !sAllowCellular) {
            return "Waiting for Wi-Fi (Mobile Data downloads off)";
        }
        if ("offline".equals(tr)) {
            return "Waiting for internet connection";
        }
        return "";
    }

    public static String getDownloadNetworkPrefsJson() {
        if (sContext != null) loadNetworkPrefsLocked();
        try {
            JSONObject obj = new JSONObject();
            obj.put("allowWifi", sAllowWifi);
            obj.put("allowCellular", sAllowCellular);
            obj.put("transport", getActiveTransport(sContext));
            return obj.toString();
        } catch (Throwable t) {
            return "{\"allowWifi\":true,\"allowCellular\":true,\"transport\":\"wifi\"}";
        }
    }

    public static String setDownloadNetworkPrefsJson(String json) {
        try {
            JSONObject in = new JSONObject(json != null ? json : "{}");
            sAllowWifi = in.optBoolean("allowWifi", sAllowWifi);
            sAllowCellular = in.optBoolean("allowCellular", sAllowCellular);
            if (sContext != null) {
                SharedPreferences sp = sContext.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
                sp.edit()
                    .putBoolean(KEY_WIFI, sAllowWifi)
                    .putBoolean(KEY_CELLULAR, sAllowCellular)
                    .apply();
            }
            enforceNetworkPolicyAll();
        } catch (Throwable ignored) {}
        return getDownloadNetworkPrefsJson();
    }

    public static void enforceNetworkPolicyAll() {
        String reason = checkNetworkBlockReason(sContext);
        List<String> toPause = new ArrayList<>();
        List<String> toResume = new ArrayList<>();

        synchronized (INDEX_LOCK) {
            for (String id : sOrder) {
                JSONObject meta = sItems.get(id);
                if (meta == null) continue;
                String st = meta.optString("status", "");
                if ("completed".equals(st)) continue;

                if (!reason.isEmpty()) {
                    if ("downloading".equals(st)) {
                        toPause.add(id);
                    } else if ("paused".equals(st) && meta.optBoolean("waitingNetwork", false)) {
                        try {
                            meta.put("errorMsg", reason);
                        } catch (Throwable ignored) {}
                    }
                } else {
                    if ("paused".equals(st) && meta.optBoolean("waitingNetwork", false)) {
                        toResume.add(id);
                    }
                }
            }
            if (!toPause.isEmpty() || !toResume.isEmpty()) {
                saveIndexLocked();
            }
        }

        for (String id : toPause) {
            pauseForNetworkPolicy(id, reason);
        }
        for (String id : toResume) {
            resumeDownload(id);
        }
    }

    private static void pauseForNetworkPolicy(String id, String reason) {
        JobControl ctrl = sActiveJobs.get(id);
        if (ctrl != null) {
            ctrl.paused.set(true);
            abortConn(ctrl);
        }
        synchronized (INDEX_LOCK) {
            JSONObject meta = sItems.get(id);
            if (meta != null && !"completed".equals(meta.optString("status"))) {
                try {
                    meta.put("status", "paused");
                    meta.put("waitingNetwork", true);
                    meta.put("errorMsg", reason);
                    meta.put("speedBps", 0L);
                    meta.put("etaSec", 0L);
                    meta.put("updatedAt", System.currentTimeMillis());
                    saveIndexLocked();
                } catch (Throwable ignored) {}
            }
        }
    }

    public static String getServerUrl() {
        ensureServer();
        return sPort > 0 ? ("http://127.0.0.1:" + sPort) : "";
    }

    private static synchronized void ensureServer() {
        if (sServer != null && !sServer.isClosed() && sPort > 0) return;
        try {
            sServer = new ServerSocket(0, 64, InetAddress.getByName("127.0.0.1"));
            sPort = sServer.getLocalPort();
            Thread t = new Thread(new Runnable() {
                @Override
                public void run() {
                    while (sServer != null && !sServer.isClosed()) {
                        try {
                            final Socket sock = sServer.accept();
                            Thread worker = new Thread(new Runnable() {
                                @Override
                                public void run() {
                                    handleHttpClient(sock);
                                }
                            }, "NMHttpWorker");
                            worker.setDaemon(true);
                            worker.start();
                        } catch (Throwable ignored) {
                            break;
                        }
                    }
                }
            }, "NMHttpServer");
            t.setDaemon(true);
            t.start();
        } catch (Throwable ignored) {}
    }

    private static void handleHttpClient(Socket sock) {
        try {
            sock.setSoTimeout(15000);
            BufferedReader br = new BufferedReader(new InputStreamReader(sock.getInputStream(), StandardCharsets.UTF_8));
            String reqLine = br.readLine();
            if (reqLine == null || reqLine.isEmpty()) return;
            String[] parts = reqLine.split(" ");
            if (parts.length < 2) return;
            String method = parts[0].toUpperCase(Locale.US);
            String rawPath = parts[1];
            int qIdx = rawPath.indexOf('?');
            if (qIdx >= 0) rawPath = rawPath.substring(0, qIdx);

            String rangeHeader = null;
            String line;
            while ((line = br.readLine()) != null && !line.isEmpty()) {
                int c = line.indexOf(':');
                if (c > 0) {
                    String k = line.substring(0, c).trim().toLowerCase(Locale.US);
                    if ("range".equals(k)) {
                        rangeHeader = line.substring(c + 1).trim();
                    }
                }
            }

            OutputStream out = sock.getOutputStream();
            if ("OPTIONS".equals(method)) {
                String hdr = "HTTP/1.1 204 No Content\r\n" +
                    "Access-Control-Allow-Origin: *\r\n" +
                    "Access-Control-Allow-Methods: GET, HEAD, OPTIONS\r\n" +
                    "Access-Control-Allow-Headers: Range, Content-Type, Origin, Accept\r\n" +
                    "Access-Control-Max-Age: 86400\r\n" +
                    "Connection: close\r\n\r\n";
                out.write(hdr.getBytes(StandardCharsets.UTF_8));
                out.flush();
                return;
            }

            if ("/offline.html".equals(rawPath)) {
                serveAsset(out, "offline.html", "text/html; charset=utf-8", "HEAD".equals(method));
                return;
            }
            if ("/assets/hls.min.js".equals(rawPath)) {
                serveAsset(out, "hls.min.js", "application/javascript; charset=utf-8", "HEAD".equals(method));
                return;
            }
            if (rawPath.startsWith("/dl/")) {
                String sub = rawPath.substring(4);
                int slash = sub.indexOf('/');
                if (slash <= 0 || slash >= sub.length() - 1) {
                    sendSimple(out, "404 Not Found", "Not found");
                    return;
                }
                String safeId = sanitizeName(sub.substring(0, slash));
                String safeFile = sanitizeName(sub.substring(slash + 1));
                if (safeId.isEmpty() || safeFile.isEmpty() || sRootDir == null) {
                    sendSimple(out, "404 Not Found", "Not found");
                    return;
                }
                File itemDir = new File(sRootDir, safeId);
                File target = new File(itemDir, safeFile);
                if (!target.exists() || !target.isFile()) {
                    sendSimple(out, "404 Not Found", "Missing file");
                    return;
                }
                if (!target.getCanonicalPath().startsWith(itemDir.getCanonicalPath())) {
                    sendSimple(out, "403 Forbidden", "Forbidden");
                    return;
                }
                serveFile(out, target, guessMime(safeFile), rangeHeader, "HEAD".equals(method));
                return;
            }

            sendSimple(out, "404 Not Found", "Not found");
        } catch (Throwable ignored) {
        } finally {
            try { sock.close(); } catch (Throwable ignored) {}
        }
    }

    private static void serveAsset(OutputStream out, String assetName, String mime, boolean headOnly) throws Exception {
        if (sContext == null) {
            sendSimple(out, "404 Not Found", "No context");
            return;
        }
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        try (InputStream is = sContext.getAssets().open(assetName)) {
            byte[] buf = new byte[16384];
            int r;
            while ((r = is.read(buf)) != -1) baos.write(buf, 0, r);
        }
        byte[] data = baos.toByteArray();
        String hdr = "HTTP/1.1 200 OK\r\n" +
            "Content-Type: " + mime + "\r\n" +
            "Content-Length: " + data.length + "\r\n" +
            "Access-Control-Allow-Origin: *\r\n" +
            "Cache-Control: no-cache\r\n" +
            "Connection: close\r\n\r\n";
        out.write(hdr.getBytes(StandardCharsets.UTF_8));
        if (!headOnly) out.write(data);
        out.flush();
    }

    private static void serveFile(OutputStream out, File f, String mime, String rangeHdr, boolean headOnly) throws Exception {
        long len = f.length();
        long start = 0;
        long end = len - 1;
        boolean partial = false;
        if (rangeHdr != null && rangeHdr.startsWith("bytes=") && len > 0) {
            String spec = rangeHdr.substring(6).trim();
            int dash = spec.indexOf('-');
            if (dash >= 0) {
                try {
                    String s0 = spec.substring(0, dash).trim();
                    String s1 = spec.substring(dash + 1).trim();
                    if (!s0.isEmpty()) {
                        start = Math.max(0, Long.parseLong(s0));
                        end = s1.isEmpty() ? (len - 1) : Math.min(len - 1, Long.parseLong(s1));
                    } else if (!s1.isEmpty()) {
                        long suffix = Long.parseLong(s1);
                        start = Math.max(0, len - suffix);
                        end = len - 1;
                    }
                    if (start <= end && start < len) partial = true;
                } catch (Throwable ignored) {
                    start = 0;
                    end = len - 1;
                    partial = false;
                }
            }
        }
        long sendLen = (end >= start && len > 0) ? (end - start + 1) : 0;
        StringBuilder sb = new StringBuilder();
        sb.append(partial ? "HTTP/1.1 206 Partial Content\r\n" : "HTTP/1.1 200 OK\r\n");
        sb.append("Content-Type: ").append(mime).append("\r\n");
        sb.append("Accept-Ranges: bytes\r\n");
        sb.append("Access-Control-Allow-Origin: *\r\n");
        sb.append("Access-Control-Expose-Headers: Content-Length, Content-Range, Accept-Ranges\r\n");
        sb.append("Content-Length: ").append(sendLen).append("\r\n");
        if (partial) {
            sb.append("Content-Range: bytes ").append(start).append("-").append(end).append("/").append(len).append("\r\n");
        }
        sb.append("Connection: close\r\n\r\n");
        out.write(sb.toString().getBytes(StandardCharsets.UTF_8));
        if (!headOnly && sendLen > 0) {
            try (RandomAccessFile raf = new RandomAccessFile(f, "r")) {
                raf.seek(start);
                byte[] buf = new byte[32768];
                long left = sendLen;
                while (left > 0) {
                    int n = raf.read(buf, 0, (int) Math.min(buf.length, left));
                    if (n <= 0) break;
                    out.write(buf, 0, n);
                    left -= n;
                }
            }
        }
        out.flush();
    }

    private static void sendSimple(OutputStream out, String status, String body) throws Exception {
        byte[] b = body.getBytes(StandardCharsets.UTF_8);
        String hdr = "HTTP/1.1 " + status + "\r\nContent-Type: text/plain\r\nContent-Length: " + b.length + "\r\nAccess-Control-Allow-Origin: *\r\nConnection: close\r\n\r\n";
        out.write(hdr.getBytes(StandardCharsets.UTF_8));
        out.write(b);
        out.flush();
    }

    private static String guessMime(String file) {
        String f = file.toLowerCase(Locale.US);
        if (f.endsWith(".m3u8")) return "application/vnd.apple.mpegurl";
        if (f.endsWith(".ts")) return "video/mp2t";
        if (f.endsWith(".m4s")) return "video/iso.segment";
        if (f.endsWith(".vtt")) return "text/vtt; charset=utf-8";
        if (f.endsWith(".mp4")) return "video/mp4";
        if (f.endsWith(".jpg") || f.endsWith(".jpeg")) return "image/jpeg";
        if (f.endsWith(".webp")) return "image/webp";
        return "application/octet-stream";
    }

    private static String sanitizeName(String s) {
        if (s == null) return "";
        String cleaned = s.replaceAll("[^A-Za-z0-9_.-]", "_");
        if (cleaned.contains("..")) return "";
        return cleaned;
    }

    public static String startDownload(String jsonSpec) {
        try {
            if (sRootDir == null && sContext != null) init(sContext);
            JSONObject spec = new JSONObject(jsonSpec);
            String id = sanitizeName(spec.optString("id", ""));
            if (id.isEmpty()) return "ERR:missing_id";

            File itemDir = new File(sRootDir, id);
            if (!itemDir.exists()) itemDir.mkdirs();

            writeUtf8(new File(itemDir, "job.json"), spec.toString());

            JSONArray subTracks = spec.optJSONArray("subTracks");
            JSONArray subTracksMeta = new JSONArray();
            String vttText = spec.optString("vttText", "");
            boolean hasSub = false;
            if (subTracks != null && subTracks.length() > 0) {
                for (int si = 0; si < subTracks.length(); si++) {
                    JSONObject stObj = subTracks.optJSONObject(si);
                    if (stObj == null) continue;
                    String svtt = stObj.optString("vttText", "");
                    if (svtt == null || svtt.trim().isEmpty()) continue;
                    String fname = "sub_" + si + ".vtt";
                    writeUtf8(new File(itemDir, fname), svtt);
                    if (!hasSub) {
                        writeUtf8(new File(itemDir, "sub.vtt"), svtt);
                        hasSub = true;
                    }
                    JSONObject sm = new JSONObject();
                    sm.put("file", fname);
                    sm.put("label", stObj.optString("label", "Subtitle " + (si + 1)));
                    sm.put("lang", stObj.optString("lang", ""));
                    subTracksMeta.put(sm);
                }
            } else if (vttText != null && !vttText.trim().isEmpty()) {
                writeUtf8(new File(itemDir, "sub.vtt"), vttText);
                hasSub = true;
                JSONObject sm = new JSONObject();
                sm.put("file", "sub.vtt");
                sm.put("label", spec.optString("subLabel", "Subtitle"));
                sm.put("lang", "");
                subTracksMeta.put(sm);
            }

            JSONArray vSegs = spec.optJSONArray("videoSegUrls");
            JSONArray aSegs = spec.optJSONArray("audioSegUrls");
            JSONArray aTracks = spec.optJSONArray("audioTracks");
            int aTotalSegs = 0;
            boolean hasAnyAudio = false;
            if (aTracks != null && aTracks.length() > 0) {
                for (int ai = 0; ai < aTracks.length(); ai++) {
                    JSONObject at = aTracks.optJSONObject(ai);
                    JSONArray as = at != null ? at.optJSONArray("segUrls") : null;
                    if (as != null && as.length() > 0) {
                        aTotalSegs += as.length();
                        hasAnyAudio = true;
                    }
                }
            } else if (aSegs != null && aSegs.length() > 0) {
                aTotalSegs = aSegs.length();
                hasAnyAudio = true;
            }
            int totalSegs = (vSegs != null ? vSegs.length() : 0) + aTotalSegs;
            if (spec.optBoolean("isMp4", false) && totalSegs == 0) totalSegs = 1;

            String netBlockReason = checkNetworkBlockReason(sContext);
            boolean waitNet = !netBlockReason.isEmpty();

            JSONObject meta = new JSONObject();
            meta.put("id", id);
            meta.put("postId", spec.optString("postId", id));
            meta.put("epId", spec.optString("epId", ""));
            meta.put("type", spec.optString("type", "movie"));
            meta.put("title", spec.optString("title", "Video"));
            meta.put("seriesTitle", spec.optString("seriesTitle", ""));
            meta.put("season", spec.optString("season", ""));
            meta.put("epNum", spec.optString("epNum", ""));
            meta.put("epTitle", spec.optString("epTitle", ""));
            meta.put("year", spec.optString("year", ""));
            meta.put("runtime", spec.optString("runtime", ""));
            meta.put("match", spec.optString("match", ""));
            meta.put("ua", spec.optString("ua", ""));
            meta.put("desc", spec.optString("desc", ""));
            meta.put("cast", spec.optString("cast", ""));
            meta.put("poster", spec.optString("poster", ""));
            meta.put("vPoster", spec.optString("vPoster", ""));
            meta.put("ott", spec.optString("ott", "nf"));
            meta.put("qualityLabel", spec.optString("qualityLabel", "HD"));
            meta.put("audioLabel", spec.optString("audioLabel", "Original"));
            meta.put("subLabel", spec.optString("subLabel", ""));
            meta.put("subTracks", subTracksMeta);
            meta.put("hasAudioTrack", hasAnyAudio);
            meta.put("hasSubtitle", hasSub);
            meta.put("isMp4", spec.optBoolean("isMp4", false));
            meta.put("status", waitNet ? "paused" : "downloading");
            meta.put("waitingNetwork", waitNet);
            meta.put("downloadedBytes", 0L);
            meta.put("estTotalBytes", Math.max(0L, spec.optLong("estBytes", 0L)));
            meta.put("completedSegs", 0);
            meta.put("totalSegs", totalSegs);
            meta.put("speedBps", 0L);
            meta.put("etaSec", 0L);
            meta.put("errorMsg", netBlockReason);
            long now = System.currentTimeMillis();
            meta.put("createdAt", now);
            meta.put("updatedAt", now);

            JobControl prev = sActiveJobs.get(id);
            if (prev != null) {
                prev.canceled.set(true);
                prev.paused.set(true);
                abortConn(prev);
            }

            synchronized (INDEX_LOCK) {
                sItems.put(id, meta);
                sOrder.remove(id);
                sOrder.add(0, id);
                saveIndexLocked();
            }

            if (waitNet) {
                return "WAIT:" + netBlockReason;
            }

            launchWorker(id, prev);
            return id;
        } catch (Throwable t) {
            return "ERR:" + t.getMessage();
        }
    }

    public static void pauseDownload(String id) {
        String safeId = sanitizeName(id);
        JobControl ctrl = sActiveJobs.get(safeId);
        if (ctrl != null) {
            ctrl.paused.set(true);
            abortConn(ctrl);
        }
        synchronized (INDEX_LOCK) {
            JSONObject meta = sItems.get(safeId);
            if (meta != null && !"completed".equals(meta.optString("status"))) {
                try {
                    meta.put("status", "paused");
                    meta.put("waitingNetwork", false);
                    meta.put("errorMsg", "");
                    meta.put("speedBps", 0L);
                    meta.put("etaSec", 0L);
                    meta.put("updatedAt", System.currentTimeMillis());
                    saveIndexLocked();
                } catch (Throwable ignored) {}
            }
        }
    }

    public static void resumeDownload(String id) {
        String safeId = sanitizeName(id);
        JSONObject meta = sItems.get(safeId);
        if (meta == null) return;
        if ("completed".equals(meta.optString("status"))) return;

        String netBlockReason = checkNetworkBlockReason(sContext);
        if (!netBlockReason.isEmpty()) {
            synchronized (INDEX_LOCK) {
                try {
                    meta.put("status", "paused");
                    meta.put("waitingNetwork", true);
                    meta.put("errorMsg", netBlockReason);
                    meta.put("speedBps", 0L);
                    meta.put("etaSec", 0L);
                    meta.put("updatedAt", System.currentTimeMillis());
                    saveIndexLocked();
                } catch (Throwable ignored) {}
            }
            if (sContext != null) {
                final String msg = netBlockReason;
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        Toast.makeText(sContext, msg, Toast.LENGTH_SHORT).show();
                    }
                });
            }
            return;
        }

        JobControl existing = sActiveJobs.get(safeId);
        if (existing != null && !existing.paused.get() && !existing.canceled.get()) return;

        synchronized (INDEX_LOCK) {
            try {
                meta.put("status", "downloading");
                meta.put("waitingNetwork", false);
                meta.put("errorMsg", "");
                meta.put("speedBps", 0L);
                meta.put("etaSec", 0L);
                meta.put("updatedAt", System.currentTimeMillis());
                saveIndexLocked();
            } catch (Throwable ignored) {}
        }
        launchWorker(safeId, existing);
    }

    public static void deleteDownloads(String idsJson) {
        try {
            List<String> targets = new ArrayList<>();
            if ("ALL".equals(idsJson)) {
                synchronized (INDEX_LOCK) {
                    targets.addAll(sOrder);
                }
            } else {
                JSONArray arr = new JSONArray(idsJson);
                for (int i = 0; i < arr.length(); i++) {
                    String sid = sanitizeName(arr.optString(i, ""));
                    if (!sid.isEmpty()) targets.add(sid);
                }
            }
            for (String id : targets) {
                JobControl ctrl = sActiveJobs.remove(id);
                if (ctrl != null) {
                    ctrl.canceled.set(true);
                    ctrl.paused.set(true);
                    abortConn(ctrl);
                }
                synchronized (INDEX_LOCK) {
                    sItems.remove(id);
                    sOrder.remove(id);
                }
                if (sRootDir != null) {
                    deleteRecursive(new File(sRootDir, id));
                }
            }
            synchronized (INDEX_LOCK) {
                saveIndexLocked();
            }
        } catch (Throwable ignored) {}
    }

    public static String getDownloadsJson() {
        ensureServer();
        try {
            JSONObject root = new JSONObject();
            root.put("serverUrl", getServerUrl());
            JSONArray arr = new JSONArray();
            synchronized (INDEX_LOCK) {
                for (String id : sOrder) {
                    JSONObject item = sItems.get(id);
                    if (item != null) arr.put(new JSONObject(item.toString()));
                }
            }
            root.put("items", arr);
            return root.toString();
        } catch (Throwable t) {
            return "{\"serverUrl\":\"\",\"items\":[]}";
        }
    }

    public static String getSubtitleVtt(String id) {
        try {
            String safeId = sanitizeName(id);
            if (safeId.isEmpty() || sRootDir == null) return "";
            File sub = new File(new File(sRootDir, safeId), "sub.vtt");
            if (!sub.exists()) return "";
            return readUtf8(sub);
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static void launchWorker(final String id, final JobControl waitForPrev) {
        final JobControl ctrl = new JobControl();
        sActiveJobs.put(id, ctrl);
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                if (waitForPrev != null && waitForPrev.workerThread != null && waitForPrev.workerThread != Thread.currentThread()) {
                    try {
                        waitForPrev.paused.set(true);
                        abortConn(waitForPrev);
                        waitForPrev.workerThread.join(1500);
                    } catch (Throwable ignored) {}
                }
                if (ctrl.paused.get() || ctrl.canceled.get()) {
                    sActiveJobs.remove(id, ctrl);
                    return;
                }
                runJob(id, ctrl);
            }
        }, "NMDownload-" + id);
        ctrl.workerThread = t;
        t.setDaemon(true);
        t.start();
    }

    private static void runJob(String id, JobControl ctrl) {
        try {
            File itemDir = new File(sRootDir, id);
            File jobFile = new File(itemDir, "job.json");
            if (!jobFile.exists()) {
                markError(id, "Missing job configuration");
                return;
            }
            JSONObject spec = new JSONObject(readUtf8(jobFile));
            String ua = spec.optString("userAgent", "Mozilla/5.0");
            String cookies = spec.optString("cookies", "");
            String referer = spec.optString("referer", "https://net52.cc/");

            String posterUrl = spec.optString("poster", "");
            File posterFile = new File(itemDir, "poster.jpg");
            if (!posterUrl.isEmpty() && (!posterFile.exists() || posterFile.length() == 0)) {
                downloadSimpleFile(posterUrl, posterFile, ua, "", referer, ctrl);
            }

            if (ctrl.paused.get() || ctrl.canceled.get()) return;

            boolean isMp4 = spec.optBoolean("isMp4", false);
            JSONObject meta = sItems.get(id);
            if (meta == null) return;

            long[] lastDiskFlush = new long[]{System.currentTimeMillis()};

            if (isMp4) {
                String mp4Url = spec.optString("mp4Url", "");
                if (mp4Url.isEmpty()) {
                    markError(id, "Empty media URL");
                    return;
                }
                File outFile = new File(itemDir, "media.mp4");
                if (!outFile.exists()) {
                    boolean ok = downloadMp4MultiRange(mp4Url, itemDir, outFile, meta, ua, cookies, referer, ctrl, lastDiskFlush);
                    if (ctrl.paused.get() || ctrl.canceled.get()) return;
                    if (!ok) {
                        markError(id, "MP4 download failed");
                        return;
                    }
                }
                finalizeMetaSuccess(id, outFile.length());
                return;
            }

            // HLS high-throughput parallel segment download (supports multi-audio tracks)
            JSONArray vSegs = spec.optJSONArray("videoSegUrls");
            JSONArray vDurs = spec.optJSONArray("videoDurations");
            String vKeyUrl = spec.optString("videoKeyUrl", "");

            if (vSegs == null || vSegs.length() == 0) {
                markError(id, "No stream segments found");
                return;
            }

            if (!vKeyUrl.isEmpty()) {
                File vk = new File(itemDir, "v_key.bin");
                if (!vk.exists() || vk.length() == 0) {
                    downloadSimpleFile(vKeyUrl, vk, ua, cookies, referer, ctrl);
                }
            }

            JSONArray aTracks = spec.optJSONArray("audioTracks");
            if (aTracks == null || aTracks.length() == 0) {
                JSONArray legacyASegs = spec.optJSONArray("audioSegUrls");
                if (legacyASegs != null && legacyASegs.length() > 0) {
                    aTracks = new JSONArray();
                    JSONObject t0 = new JSONObject();
                    t0.put("label", spec.optString("audioLabel", "Audio"));
                    t0.put("lang", spec.optString("audioLang", "und"));
                    t0.put("segUrls", legacyASegs);
                    t0.put("durs", spec.optJSONArray("audioDurations"));
                    t0.put("keyUrl", spec.optString("audioKeyUrl", ""));
                    t0.put("keyMethod", spec.optString("audioKeyMethod", ""));
                    t0.put("keyIv", spec.optString("audioKeyIv", ""));
                    aTracks.put(t0);
                }
            }

            final int aTrackCount = aTracks != null ? aTracks.length() : 0;
            for (int ti = 0; ti < aTrackCount; ti++) {
                JSONObject at = aTracks.optJSONObject(ti);
                if (at == null) continue;
                String aKeyUrl = at.optString("keyUrl", "");
                if (!aKeyUrl.isEmpty()) {
                    File ak = new File(itemDir, "a" + ti + "_key.bin");
                    if (!ak.exists() || ak.length() == 0) {
                        downloadSimpleFile(aKeyUrl, ak, ua, cookies, referer, ctrl);
                    }
                }
            }

            if (ctrl.paused.get() || ctrl.canceled.get()) return;

            final int vLen = vSegs.length();
            int aTotalLen = 0;
            for (int ti = 0; ti < aTrackCount; ti++) {
                JSONObject at = aTracks.optJSONObject(ti);
                JSONArray as = at != null ? at.optJSONArray("segUrls") : null;
                if (as != null) aTotalLen += as.length();
            }
            final int totalSegs = vLen + aTotalLen;

            long totalBytesSoFar = 0L;
            long videoBytesSoFar = 0L;
            int doneSegs = 0;
            int doneVideoSegs = 0;
            final ConcurrentLinkedQueue<SegTask> queue = new ConcurrentLinkedQueue<>();

            for (int i = 0; i < vLen; i++) {
                File sf = new File(itemDir, String.format(Locale.US, "v_%05d.ts", i));
                if (sf.exists() && sf.length() > 0) {
                    long l = sf.length();
                    totalBytesSoFar += l;
                    videoBytesSoFar += l;
                    doneSegs++;
                    doneVideoSegs++;
                } else {
                    queue.add(new SegTask(vSegs.getString(i), new File(itemDir, String.format(Locale.US, "v_%05d.part", i)), sf, true));
                }
            }
            for (int ti = 0; ti < aTrackCount; ti++) {
                JSONObject at = aTracks.optJSONObject(ti);
                JSONArray as = at != null ? at.optJSONArray("segUrls") : null;
                if (as == null) continue;
                String pref = (aTrackCount == 1) ? "a_" : ("a" + ti + "_");
                for (int i = 0; i < as.length(); i++) {
                    File af = new File(itemDir, String.format(Locale.US, "%s%05d.ts", pref, i));
                    if (af.exists() && af.length() > 0) {
                        totalBytesSoFar += af.length();
                        doneSegs++;
                    } else {
                        queue.add(new SegTask(as.getString(i), new File(itemDir, String.format(Locale.US, "%s%05d.part", pref, i)), af, false));
                    }
                }
            }
            updateProgress(meta, totalBytesSoFar, doneSegs, totalSegs, 0L, 0L, lastDiskFlush, true);

            final int remainingCount = queue.size();
            if (remainingCount > 0) {
                final AtomicLong atomicTotalBytes = new AtomicLong(totalBytesSoFar);
                final AtomicLong atomicVideoDoneBytes = new AtomicLong(videoBytesSoFar);
                final AtomicInteger atomicDoneSegs = new AtomicInteger(doneSegs);
                final AtomicInteger atomicDoneVideoSegs = new AtomicInteger(doneVideoSegs);
                final AtomicLong atomicWinBytes = new AtomicLong(0L);
                final AtomicLong atomicWinStart = new AtomicLong(System.currentTimeMillis());
                final AtomicLong lastUiUpdateMs = new AtomicLong(0L);
                final AtomicBoolean anyFailed = new AtomicBoolean(false);
                final String[] failReason = new String[]{""};

                final int maxWorkers = NMSettingsWidgets.sIsLiteMode ? 2 : HLS_MAX_WORKERS;
                final int workerCount = Math.min(maxWorkers, remainingCount);
                final CountDownLatch latch = new CountDownLatch(workerCount);
                final ExecutorService pool = Executors.newFixedThreadPool(workerCount);
                for (int w = 0; w < workerCount; w++) {
                    pool.execute(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                while (!ctrl.paused.get() && !ctrl.canceled.get() && !anyFailed.get()) {
                                    SegTask t = queue.poll();
                                    if (t == null) break;
                                    int rem = totalSegs - atomicDoneSegs.get();
                                    boolean fastTail = rem <= 18;
                                    boolean ok = downloadSingleSegmentParallel(
                                        t.url, t.partFile, t.finalFile, t.isVideo, meta,
                                        atomicTotalBytes, atomicVideoDoneBytes,
                                        atomicDoneSegs, atomicDoneVideoSegs, vLen, totalSegs,
                                        ua, cookies, referer, ctrl,
                                        atomicWinBytes, atomicWinStart, lastUiUpdateMs, lastDiskFlush, fastTail
                                    );
                                    if (ctrl.paused.get() || ctrl.canceled.get()) {
                                        if (t.partFile.exists()) t.partFile.delete();
                                        break;
                                    }
                                    if (!ok) {
                                        if (t.partFile.exists()) t.partFile.delete();
                                        if (anyFailed.compareAndSet(false, true)) {
                                            failReason[0] = "Network interrupted while streaming";
                                        }
                                        break;
                                    }
                                }
                            } finally {
                                latch.countDown();
                            }
                        }
                    });
                }
                latch.await();
                pool.shutdownNow();

                if (ctrl.paused.get() || ctrl.canceled.get()) return;
                if (anyFailed.get()) {
                    markError(id, failReason[0].isEmpty() ? "Download interrupted" : failReason[0]);
                    return;
                }
                totalBytesSoFar = atomicTotalBytes.get();
            }

            if (ctrl.paused.get() || ctrl.canceled.get()) return;

            writePlaylistM3u8(new File(itemDir, "video.m3u8"), "v_", vLen, vDurs, !vKeyUrl.isEmpty() ? "v_key.bin" : "", spec.optString("videoKeyMethod", ""), spec.optString("videoKeyIv", ""));
            StringBuilder master = new StringBuilder();
            master.append("#EXTM3U\n#EXT-X-VERSION:3\n");
            boolean wroteAudioGroup = false;
            for (int ti = 0; ti < aTrackCount; ti++) {
                JSONObject at = aTracks.optJSONObject(ti);
                if (at == null) continue;
                JSONArray as = at.optJSONArray("segUrls");
                int al = as != null ? as.length() : 0;
                if (al <= 0) continue;
                String pref = (aTrackCount == 1) ? "a_" : ("a" + ti + "_");
                String m3Name = (aTrackCount == 1) ? "audio.m3u8" : ("audio_" + ti + ".m3u8");
                String keyF = !at.optString("keyUrl", "").isEmpty() ? ("a" + ti + "_key.bin") : "";
                writePlaylistM3u8(new File(itemDir, m3Name), pref, al, at.optJSONArray("durs"), keyF, at.optString("keyMethod", ""), at.optString("keyIv", ""));
                String aLang = at.optString("lang", "und");
                String aName = at.optString("label", "Audio " + (ti + 1));
                String isDef = (ti == 0) ? "YES" : "NO";
                master.append("#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"aac\",LANGUAGE=\"").append(aLang)
                      .append("\",NAME=\"").append(aName)
                      .append("\",AUTOSELECT=YES,DEFAULT=").append(isDef)
                      .append(",URI=\"").append(m3Name).append("\"\n");
                wroteAudioGroup = true;
            }
            if (wroteAudioGroup) {
                master.append("#EXT-X-STREAM-INF:BANDWIDTH=1200000,AUDIO=\"aac\"\n");
            } else {
                master.append("#EXT-X-STREAM-INF:BANDWIDTH=1200000\n");
            }
            master.append("video.m3u8\n");
            writeUtf8(new File(itemDir, "master.m3u8"), master.toString());

            finalizeMetaSuccess(id, totalBytesSoFar);
        } catch (Throwable t) {
            if (!ctrl.paused.get() && !ctrl.canceled.get()) {
                markError(id, t.getMessage() != null ? t.getMessage() : "Download failed");
            }
        } finally {
            sActiveJobs.remove(id, ctrl);
        }
    }

    private static final class SegTask {
        final String url;
        final File partFile;
        final File finalFile;
        final boolean isVideo;
        SegTask(String url, File partFile, File finalFile, boolean isVideo) {
            this.url = url;
            this.partFile = partFile;
            this.finalFile = finalFile;
            this.isVideo = isVideo;
        }
    }

    private static void writePlaylistM3u8(File outFile, String prefix, int count, JSONArray durs, String keyFile, String keyMethod, String keyIv) throws Exception {
        StringBuilder sb = new StringBuilder();
        sb.append("#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-PLAYLIST-TYPE:VOD\n");
        double maxDur = 10.0;
        if (durs != null) {
            for (int i = 0; i < count && i < durs.length(); i++) {
                double d = durs.optDouble(i, 6.0);
                if (d > maxDur) maxDur = d;
            }
        }
        sb.append("#EXT-X-TARGETDURATION:").append((int) Math.ceil(maxDur)).append("\n#EXT-X-MEDIA-SEQUENCE:0\n");
        if (!keyFile.isEmpty()) {
            sb.append("#EXT-X-KEY:METHOD=").append(keyMethod.isEmpty() ? "AES-128" : keyMethod).append(",URI=\"").append(keyFile).append("\"");
            if (!keyIv.isEmpty()) sb.append(",IV=").append(keyIv);
            sb.append("\n");
        }
        for (int i = 0; i < count; i++) {
            double d = (durs != null && i < durs.length()) ? durs.optDouble(i, 6.0) : 6.0;
            sb.append("#EXTINF:").append(String.format(Locale.US, "%.6f", d)).append(",\n");
            sb.append(String.format(Locale.US, "%s%05d.ts\n", prefix, i));
        }
        sb.append("#EXT-X-ENDLIST\n");
        writeUtf8(outFile, sb.toString());
    }

    private static boolean downloadSingleSegmentParallel(
        String url, File partFile, File finalFile, boolean isVideo, JSONObject meta,
        AtomicLong atomicTotalBytes, AtomicLong atomicVideoDoneBytes,
        AtomicInteger atomicDoneSegs, AtomicInteger atomicDoneVideoSegs, int totalVideoSegs, int totalSegs,
        String ua, String cookies, String referer, JobControl ctrl,
        AtomicLong atomicWinBytes, AtomicLong atomicWinStart, AtomicLong lastUiUpdateMs, long[] lastFlush, boolean fastTail
    ) {
        for (int attempt = 0; attempt < 4; attempt++) {
            if (ctrl.paused.get() || ctrl.canceled.get()) return false;
            HttpURLConnection conn = null;
            boolean okClean = false;
            long segBytes = 0L;
            try {
                conn = openConn(url, ua, cookies, referer, 0L);
                conn.setConnectTimeout(fastTail ? 4500 : 7500);
                conn.setReadTimeout(fastTail ? 6500 : 12000);
                ctrl.activeConns.add(conn);
                int code = conn.getResponseCode();
                if (code < 200 || code >= 300) {
                    try { conn.disconnect(); } catch (Throwable ignored) {}
                    continue;
                }
                try (InputStream is = conn.getInputStream();
                     BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream(partFile, false), IO_BUFFER_SIZE)) {
                    byte[] buf = new byte[IO_BUFFER_SIZE];
                    int r;
                    while ((r = is.read(buf)) != -1) {
                        if (ctrl.paused.get() || ctrl.canceled.get()) {
                            if (segBytes > 0) atomicTotalBytes.addAndGet(-segBytes);
                            return false;
                        }
                        bos.write(buf, 0, r);
                        segBytes += r;
                        long curTotal = atomicTotalBytes.addAndGet(r);
                        atomicWinBytes.addAndGet(r);

                        long now = System.currentTimeMillis();
                        long lastUi = lastUiUpdateMs.get();
                        if (now - lastUi >= 300L && lastUiUpdateMs.compareAndSet(lastUi, now)) {
                            long winStart = atomicWinStart.get();
                            long dt = now - winStart;
                            long speed = meta.optLong("speedBps", 0L);
                            if (dt >= 550 && atomicWinStart.compareAndSet(winStart, now)) {
                                long deltaB = atomicWinBytes.getAndSet(0L);
                                long inst = (deltaB * 1000L) / Math.max(1L, dt);
                                speed = speed > 0L ? (long) (speed * 0.45d + inst * 0.55d) : inst;
                            }
                            int doneNow = atomicDoneSegs.get();
                            int doneVid = atomicDoneVideoSegs.get();
                            long est = computeCalibratedEstimate(meta, curTotal, atomicVideoDoneBytes.get(), doneVid, totalVideoSegs, doneNow, totalSegs);
                            long eta = speed > 0 ? Math.max(0L, (est - curTotal) / speed) : 0L;
                            synchronized (meta) {
                                meta.put("estTotalBytes", est);
                                updateProgress(meta, curTotal, doneNow, totalSegs, speed, eta, lastFlush, false);
                            }
                        }
                    }
                    bos.flush();
                }
                okClean = true;
                if (ctrl.paused.get() || ctrl.canceled.get()) {
                    if (segBytes > 0) atomicTotalBytes.addAndGet(-segBytes);
                    return false;
                }
                if (finalFile.exists()) finalFile.delete();
                if (partFile.renameTo(finalFile)) {
                    int doneNow = atomicDoneSegs.incrementAndGet();
                    int doneVid = isVideo ? atomicDoneVideoSegs.incrementAndGet() : atomicDoneVideoSegs.get();
                    long vidDoneBytes = isVideo ? atomicVideoDoneBytes.addAndGet(segBytes) : atomicVideoDoneBytes.get();
                    long curTotal = atomicTotalBytes.get();
                    long est = computeCalibratedEstimate(meta, curTotal, vidDoneBytes, doneVid, totalVideoSegs, doneNow, totalSegs);
                    synchronized (meta) {
                        meta.put("estTotalBytes", est);
                        long spd = meta.optLong("speedBps", 0L);
                        long eta = spd > 0 ? Math.max(0L, (est - curTotal) / spd) : 0L;
                        updateProgress(meta, curTotal, doneNow, totalSegs, spd, eta, lastFlush, false);
                    }
                    return true;
                }
                atomicTotalBytes.addAndGet(-segBytes);
            } catch (Throwable ignored) {
                if (segBytes > 0) atomicTotalBytes.addAndGet(-segBytes);
                if (ctrl.paused.get() || ctrl.canceled.get()) return false;
                try { Thread.sleep(120); } catch (Throwable ignored2) {}
            } finally {
                if (conn != null) {
                    ctrl.activeConns.remove(conn);
                    if (!okClean) try { conn.disconnect(); } catch (Throwable ignored) {}
                }
            }
        }
        return false;
    }

    private static long computeCalibratedEstimate(JSONObject meta, long curTotal, long vidDoneBytes, int doneVid, int totalVidSegs, int doneAll, int totalAll) {
        long initEst = meta.optLong("estTotalBytes", 0L);
        if (doneVid >= 6 && totalVidSegs > 0 && vidDoneBytes > 0) {
            long proj = (vidDoneBytes / doneVid) * totalAll;
            if (totalAll > totalVidSegs && doneAll > doneVid) {
                proj = (vidDoneBytes * totalVidSegs / doneVid) + ((curTotal - vidDoneBytes) * (totalAll - totalVidSegs) / Math.max(1, doneAll - doneVid));
            }
            if (initEst > 0L) {
                // Blend initial estimate with observed throughput so Total & Remaining converge smoothly
                float w = Math.min(0.85f, doneVid / 24.0f);
                long blended = Math.round(initEst * (1f - w) + proj * w);
                return Math.max(curTotal, blended);
            }
            return Math.max(curTotal, proj);
        }
        return Math.max(curTotal, initEst);
    }

    /** CORS-free parallel stream size prober for Download Modal quality chips. */
    public static String probeStreamSizesNative(String reqJson) {
        JSONObject out = new JSONObject();
        try {
            JSONObject req = new JSONObject(reqJson);
            JSONArray tracks = req.optJSONArray("tracks");
            if (tracks == null || tracks.length() == 0) return "{}";
            final int probePoolMax = NMSettingsWidgets.sIsLiteMode ? 2 : 8;
            ExecutorService pool = Executors.newFixedThreadPool(Math.min(probePoolMax, tracks.length() * 2));
            final ConcurrentHashMap<String, Long> results = new ConcurrentHashMap<>();
            final CountDownLatch latch = new CountDownLatch(tracks.length());

            for (int i = 0; i < tracks.length(); i++) {
                final JSONObject tr = tracks.optJSONObject(i);
                if (tr == null) { latch.countDown(); continue; }
                final String key = tr.optString("key", "q_" + i);
                pool.execute(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            if (tr.optBoolean("isMp4", false)) {
                                long sz = probeUrlByteLength(tr.optString("mp4Url", ""));
                                results.put(key, Math.max(0L, sz));
                                return;
                            }
                            JSONArray segs = tr.optJSONArray("segs");
                            JSONArray durs = tr.optJSONArray("durs");
                            double totalDur = tr.optDouble("totalDur", 0.0);
                            if (segs == null || segs.length() == 0) {
                                results.put(key, 0L);
                                return;
                            }
                            int n = segs.length();
                            int[] idxs = n <= 4 ? new int[]{0, Math.min(n - 1, 1)} : new int[]{1, n / 4, n / 2, (3 * n) / 4, n - 2};
                            long sumBytes = 0L;
                            double sumDur = 0.0;
                            int hits = 0;
                            for (int idx : idxs) {
                                if (idx < 0 || idx >= n) continue;
                                long sb = probeUrlByteLength(segs.optString(idx, ""));
                                if (sb > 0) {
                                    sumBytes += sb;
                                    double sd = (durs != null && idx < durs.length()) ? durs.optDouble(idx, 6.0) : 6.0;
                                    if (sd <= 0.1) sd = 6.0;
                                    sumDur += sd;
                                    hits++;
                                }
                            }
                            if (hits > 0 && sumDur > 0 && totalDur > 0) {
                                long est = Math.round((sumBytes / sumDur) * totalDur);
                                results.put(key, Math.max(0L, est));
                            } else if (hits > 0) {
                                results.put(key, (sumBytes / hits) * n);
                            } else {
                                results.put(key, 0L);
                            }
                        } catch (Throwable ignored) {
                            results.put(key, 0L);
                        } finally {
                            latch.countDown();
                        }
                    }
                });
            }
            latch.await();
            pool.shutdownNow();
            for (String k : results.keySet()) {
                out.put(k, results.get(k));
            }
        } catch (Throwable ignored) {}
        return out.toString();
    }

    private static long probeUrlByteLength(String urlStr) {
        if (urlStr == null || urlStr.isEmpty()) return -1L;
        HttpURLConnection conn = null;
        try {
            conn = (HttpURLConnection) new URL(urlStr).openConnection();
            conn.setRequestMethod("HEAD");
            conn.setInstanceFollowRedirects(true);
            conn.setConnectTimeout(4500);
            conn.setReadTimeout(4500);
            conn.setRequestProperty("Accept-Encoding", "identity");
            int code = conn.getResponseCode();
            if (code >= 200 && code < 300) {
                long cl = conn.getContentLengthLong();
                if (cl > 0) return cl;
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
        HttpURLConnection rng = null;
        try {
            rng = (HttpURLConnection) new URL(urlStr).openConnection();
            rng.setRequestProperty("Range", "bytes=0-0");
            rng.setInstanceFollowRedirects(true);
            rng.setConnectTimeout(4500);
            rng.setReadTimeout(4500);
            rng.setRequestProperty("Accept-Encoding", "identity");
            int code = rng.getResponseCode();
            String cr = rng.getHeaderField("Content-Range");
            if (code == 206 && cr != null && cr.contains("/")) {
                String tot = cr.substring(cr.lastIndexOf('/') + 1).trim();
                if (!"*".equals(tot)) return Long.parseLong(tot);
            }
            if (code >= 200 && code < 300) {
                long cl = rng.getContentLengthLong();
                if (cl > 0) return cl;
            }
        } catch (Throwable ignored) {
        } finally {
            if (rng != null) try { rng.disconnect(); } catch (Throwable ignored) {}
        }
        return -1L;
    }

    private static boolean downloadMp4MultiRange(
        String url, File itemDir, File outFile, JSONObject meta,
        String ua, String cookies, String referer, JobControl ctrl, long[] lastFlush
    ) {
        long totalLen = -1L;
        boolean supportsRanges = false;
        HttpURLConnection probe = null;
        try {
            probe = openConn(url, ua, cookies, referer, 0L);
            probe.setRequestProperty("Range", "bytes=0-0");
            ctrl.activeConns.add(probe);
            int code = probe.getResponseCode();
            String cr = probe.getHeaderField("Content-Range");
            if (code == 206 && cr != null && cr.contains("/")) {
                supportsRanges = true;
                try {
                    String totStr = cr.substring(cr.lastIndexOf('/') + 1).trim();
                    if (!"*".equals(totStr)) totalLen = Long.parseLong(totStr);
                } catch (Throwable ignored) {}
            } else if (code >= 200 && code < 300) {
                totalLen = probe.getContentLengthLong();
                String ar = probe.getHeaderField("Accept-Ranges");
                supportsRanges = ar != null && "bytes".equalsIgnoreCase(ar.trim());
            }
        } catch (Throwable ignored) {
        } finally {
            if (probe != null) {
                ctrl.activeConns.remove(probe);
                try { probe.disconnect(); } catch (Throwable ignored) {}
            }
        }

        if (ctrl.paused.get() || ctrl.canceled.get()) return false;

        if (supportsRanges && totalLen >= 2L * 1024L * 1024L) {
            try {
                meta.put("estTotalBytes", totalLen);
                File chunkMetaFile = new File(itemDir, "chunks.meta");
                if (chunkMetaFile.exists()) {
                    try {
                        long prevLen = Long.parseLong(readUtf8(chunkMetaFile).trim());
                        if (prevLen != totalLen) {
                            for (int k = 0; k < MP4_MAX_CHUNKS; k++) new File(itemDir, "media.p" + k).delete();
                        }
                    } catch (Throwable ignored) {}
                }
                writeUtf8(chunkMetaFile, String.valueOf(totalLen));

                final int numChunks = NMSettingsWidgets.sIsLiteMode ? Math.min(2, MP4_MAX_CHUNKS) : MP4_MAX_CHUNKS;
                final long chunkSpan = totalLen / numChunks;
                long existingTotal = 0L;
                final File[] chunkFiles = new File[numChunks];
                final long[] starts = new long[numChunks];
                final long[] ends = new long[numChunks];
                for (int k = 0; k < numChunks; k++) {
                    starts[k] = k * chunkSpan;
                    ends[k] = (k == numChunks - 1) ? (totalLen - 1) : ((k + 1) * chunkSpan - 1);
                    chunkFiles[k] = new File(itemDir, "media.p" + k);
                    if (chunkFiles[k].exists()) {
                        long cfLen = Math.min(chunkFiles[k].length(), ends[k] - starts[k] + 1);
                        existingTotal += cfLen;
                    }
                }

                final AtomicLong atomicBytes = new AtomicLong(existingTotal);
                final AtomicLong atomicWinBytes = new AtomicLong(0L);
                final AtomicLong atomicWinStart = new AtomicLong(System.currentTimeMillis());
                final AtomicLong lastUiUpdateMs = new AtomicLong(0L);
                final AtomicBoolean failed = new AtomicBoolean(false);
                final long fTotalLen = totalLen;

                final CountDownLatch latch = new CountDownLatch(numChunks);
                final ExecutorService pool = Executors.newFixedThreadPool(numChunks);
                for (int k = 0; k < numChunks; k++) {
                    final int ck = k;
                    pool.execute(new Runnable() {
                        @Override
                        public void run() {
                            try {
                                boolean ok = downloadRangeSlice(
                                    url, chunkFiles[ck], starts[ck], ends[ck], fTotalLen,
                                    meta, atomicBytes, atomicWinBytes, atomicWinStart, lastUiUpdateMs,
                                    ua, cookies, referer, ctrl, lastFlush
                                );
                                if (!ok && !ctrl.paused.get() && !ctrl.canceled.get()) {
                                    failed.set(true);
                                }
                            } finally {
                                latch.countDown();
                            }
                        }
                    });
                }
                latch.await();
                pool.shutdownNow();

                if (ctrl.paused.get() || ctrl.canceled.get()) return false;
                if (failed.get()) return false;

                File assembling = new File(itemDir, "media.mp4.assembling");
                try (BufferedOutputStream out = new BufferedOutputStream(new FileOutputStream(assembling, false), IO_BUFFER_SIZE)) {
                    byte[] buf = new byte[IO_BUFFER_SIZE];
                    for (int k = 0; k < numChunks; k++) {
                        try (InputStream is = new BufferedInputStream(new FileInputStream(chunkFiles[k]), IO_BUFFER_SIZE)) {
                            int r;
                            while ((r = is.read(buf)) != -1) {
                                out.write(buf, 0, r);
                            }
                        }
                    }
                    out.flush();
                }
                if (outFile.exists()) outFile.delete();
                if (!assembling.renameTo(outFile)) return false;
                for (int k = 0; k < numChunks; k++) chunkFiles[k].delete();
                chunkMetaFile.delete();
                return true;
            } catch (Throwable ignored) {}
        }

        // Single-stream resumable fallback
        File partFile = new File(itemDir, "media.mp4.part");
        long[] winB = new long[]{0L};
        long[] winS = new long[]{System.currentTimeMillis()};
        boolean ok = downloadResumableFile(url, partFile, meta, ua, cookies, referer, ctrl, winB, winS, lastFlush);
        if (!ok || ctrl.paused.get() || ctrl.canceled.get()) return false;
        if (outFile.exists()) outFile.delete();
        return partFile.renameTo(outFile);
    }

    private static boolean downloadRangeSlice(
        String url, File partFile, long rangeStart, long rangeEnd, long totalLen,
        JSONObject meta, AtomicLong atomicBytes, AtomicLong atomicWinBytes, AtomicLong atomicWinStart,
        AtomicLong lastUiUpdateMs, String ua, String cookies, String referer, JobControl ctrl, long[] lastFlush
    ) {
        long targetLen = rangeEnd - rangeStart + 1;
        for (int attempt = 0; attempt < 4; attempt++) {
            if (ctrl.paused.get() || ctrl.canceled.get()) return false;
            long have = partFile.exists() ? partFile.length() : 0L;
            if (have >= targetLen) return true;
            HttpURLConnection conn = null;
            try {
                conn = openConn(url, ua, cookies, referer, 0L);
                conn.setRequestProperty("Range", "bytes=" + (rangeStart + have) + "-" + rangeEnd);
                conn.setConnectTimeout(10000);
                conn.setReadTimeout(20000);
                ctrl.activeConns.add(conn);
                int code = conn.getResponseCode();
                if (code == 416) return true;
                if (code != 206 && code != 200) {
                    try { conn.disconnect(); } catch (Throwable ignored) {}
                    continue;
                }
                try (InputStream is = conn.getInputStream();
                     BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream(partFile, code == 206 && have > 0), IO_BUFFER_SIZE)) {
                    byte[] buf = new byte[IO_BUFFER_SIZE];
                    int r;
                    while ((r = is.read(buf)) != -1) {
                        if (ctrl.paused.get() || ctrl.canceled.get()) return false;
                        bos.write(buf, 0, r);
                        long curTotal = atomicBytes.addAndGet(r);
                        atomicWinBytes.addAndGet(r);
                        long now = System.currentTimeMillis();
                        long lastUi = lastUiUpdateMs.get();
                        if (now - lastUi >= 300L && lastUiUpdateMs.compareAndSet(lastUi, now)) {
                            long winStart = atomicWinStart.get();
                            long dt = now - winStart;
                            long speed = meta.optLong("speedBps", 0L);
                            if (dt >= 550 && atomicWinStart.compareAndSet(winStart, now)) {
                                long deltaB = atomicWinBytes.getAndSet(0L);
                                long inst = (deltaB * 1000L) / Math.max(1L, dt);
                                speed = speed > 0L ? (long) (speed * 0.45d + inst * 0.55d) : inst;
                            }
                            long eta = (speed > 0 && totalLen > curTotal) ? ((totalLen - curTotal) / speed) : 0L;
                            synchronized (meta) {
                                updateProgress(meta, curTotal, 0, 1, speed, eta, lastFlush, false);
                            }
                        }
                    }
                    bos.flush();
                }
                if (partFile.length() >= targetLen) return true;
            } catch (Throwable ignored) {
                if (ctrl.paused.get() || ctrl.canceled.get()) return false;
                try { Thread.sleep(200); } catch (Throwable ignored2) {}
            } finally {
                if (conn != null) {
                    ctrl.activeConns.remove(conn);
                    try { conn.disconnect(); } catch (Throwable ignored) {}
                }
            }
        }
        return false;
    }

    private static boolean downloadResumableFile(String url, File partFile, JSONObject meta, String ua, String cookies, String referer, JobControl ctrl, long[] windowBytes, long[] windowStart, long[] lastFlush) {
        long existing = partFile.exists() ? partFile.length() : 0L;
        HttpURLConnection conn = null;
        try {
            conn = openConn(url, ua, cookies, referer, existing);
            ctrl.activeConns.add(conn);
            int code = conn.getResponseCode();
            if (code == 416) return true;
            if (code < 200 || code >= 300) return false;
            boolean append = (code == 206 && existing > 0);
            if (!append) existing = 0L;
            long cl = conn.getContentLengthLong();
            long totalEst = cl > 0 ? (existing + cl) : meta.optLong("estTotalBytes", 0L);
            if (totalEst > 0) meta.put("estTotalBytes", totalEst);
            long curBytes = existing;
            try (InputStream is = new BufferedInputStream(conn.getInputStream(), IO_BUFFER_SIZE);
                 BufferedOutputStream bos = new BufferedOutputStream(new FileOutputStream(partFile, append), IO_BUFFER_SIZE)) {
                byte[] buf = new byte[IO_BUFFER_SIZE];
                int r;
                while ((r = is.read(buf)) != -1) {
                    if (ctrl.paused.get() || ctrl.canceled.get()) return false;
                    bos.write(buf, 0, r);
                    curBytes += r;
                    windowBytes[0] += r;
                    long now = System.currentTimeMillis();
                    long dt = now - windowStart[0];
                    long speed = meta.optLong("speedBps", 0L);
                    if (dt >= 550) {
                        long inst = (windowBytes[0] * 1000L) / Math.max(1L, dt);
                        speed = speed > 0L ? (long) (speed * 0.50d + inst * 0.50d) : inst;
                        windowBytes[0] = 0L;
                        windowStart[0] = now;
                    }
                    long eta = (speed > 0 && totalEst > curBytes) ? ((totalEst - curBytes) / speed) : 0L;
                    updateProgress(meta, curBytes, 0, 1, speed, eta, lastFlush, false);
                }
                bos.flush();
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        } finally {
            if (conn != null) {
                ctrl.activeConns.remove(conn);
                try { conn.disconnect(); } catch (Throwable ignored) {}
            }
        }
    }

    private static void downloadSimpleFile(String url, File dest, String ua, String cookies, String referer, JobControl ctrl) {
        HttpURLConnection conn = null;
        try {
            conn = openConn(url, ua, cookies, referer, 0L);
            if (ctrl != null) ctrl.activeConns.add(conn);
            int code = conn.getResponseCode();
            if (code >= 200 && code < 300) {
                try (InputStream is = conn.getInputStream(); FileOutputStream fos = new FileOutputStream(dest, false)) {
                    byte[] buf = new byte[16384];
                    int r;
                    while ((r = is.read(buf)) != -1) fos.write(buf, 0, r);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) {
                if (ctrl != null) ctrl.activeConns.remove(conn);
                try { conn.disconnect(); } catch (Throwable ignored) {}
            }
        }
    }

    private static HttpURLConnection openConn(String urlStr, String ua, String cookies, String referer, long rangeStart) throws Exception {
        URL u = new URL(urlStr);
        HttpURLConnection conn = (HttpURLConnection) u.openConnection();
        conn.setInstanceFollowRedirects(true);
        conn.setUseCaches(false);
        conn.setConnectTimeout(10000);
        conn.setReadTimeout(20000);
        conn.setRequestProperty("Accept-Encoding", "identity");
        conn.setRequestProperty("Connection", "keep-alive");
        if (ua != null && !ua.isEmpty()) conn.setRequestProperty("User-Agent", ua);
        if (referer != null && !referer.isEmpty()) conn.setRequestProperty("Referer", referer);
        if (cookies != null && !cookies.isEmpty()) conn.setRequestProperty("Cookie", cookies);
        if (rangeStart > 0L) conn.setRequestProperty("Range", "bytes=" + rangeStart + "-");
        return conn;
    }

    private static void abortConn(final JobControl ctrl) {
        if (ctrl == null) return;
        final List<HttpURLConnection> snapshot = new ArrayList<>(ctrl.activeConns);
        if (!snapshot.isEmpty()) {
            Thread killer = new Thread(new Runnable() {
                @Override
                public void run() {
                    for (HttpURLConnection c : snapshot) {
                        try { c.disconnect(); } catch (Throwable ignored) {}
                    }
                }
            }, "NMAbortConns");
            killer.setDaemon(true);
            killer.start();
        }
    }

    private static void updateProgress(JSONObject meta, long bytes, int doneSegs, int totalSegs, long speed, long eta, long[] lastFlush, boolean forceFlush) {
        try {
            meta.put("downloadedBytes", bytes);
            meta.put("completedSegs", doneSegs);
            meta.put("totalSegs", totalSegs);
            meta.put("speedBps", speed);
            meta.put("etaSec", eta);
            if (meta.optLong("estTotalBytes", 0L) < bytes) {
                meta.put("estTotalBytes", bytes);
            }
            meta.put("updatedAt", System.currentTimeMillis());
            long now = System.currentTimeMillis();
            if (forceFlush || now - lastFlush[0] >= 1500L) {
                lastFlush[0] = now;
                synchronized (INDEX_LOCK) {
                    saveIndexLocked();
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void finalizeMetaSuccess(String id, long finalBytes) {
        synchronized (INDEX_LOCK) {
            JSONObject meta = sItems.get(id);
            if (meta == null) return;
            try {
                meta.put("status", "completed");
                meta.put("waitingNetwork", false);
                meta.put("downloadedBytes", finalBytes);
                meta.put("estTotalBytes", finalBytes);
                meta.put("completedSegs", meta.optInt("totalSegs", 1));
                meta.put("speedBps", 0L);
                meta.put("etaSec", 0L);
                meta.put("errorMsg", "");
                meta.put("updatedAt", System.currentTimeMillis());
                saveIndexLocked();
            } catch (Throwable ignored) {}
        }
    }

    private static void markError(String id, String msg) {
        synchronized (INDEX_LOCK) {
            JSONObject meta = sItems.get(id);
            if (meta == null) return;
            try {
                meta.put("status", "error");
                meta.put("waitingNetwork", false);
                meta.put("speedBps", 0L);
                meta.put("etaSec", 0L);
                meta.put("errorMsg", msg != null ? msg : "Download failed");
                meta.put("updatedAt", System.currentTimeMillis());
                saveIndexLocked();
            } catch (Throwable ignored) {}
        }
    }

    private static void loadIndexLocked() {
        if (sRootDir == null) return;
        File idx = new File(sRootDir, "index.json");
        if (!idx.exists()) return;
        try {
            JSONArray arr = new JSONArray(readUtf8(idx));
            boolean changed = false;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject obj = arr.optJSONObject(i);
                if (obj == null) continue;
                String id = sanitizeName(obj.optString("id", ""));
                if (id.isEmpty()) continue;
                if ("downloading".equals(obj.optString("status"))) {
                    obj.put("status", "paused");
                    obj.put("speedBps", 0L);
                    obj.put("etaSec", 0L);
                    changed = true;
                }
                sItems.put(id, obj);
                sOrder.add(id);
            }
            if (changed) saveIndexLocked();
        } catch (Throwable ignored) {}
    }

    private static void saveIndexLocked() {
        if (sRootDir == null) return;
        try {
            JSONArray arr = new JSONArray();
            for (String id : sOrder) {
                JSONObject o = sItems.get(id);
                if (o != null) arr.put(o);
            }
            File tmp = new File(sRootDir, "index.json.tmp");
            File dst = new File(sRootDir, "index.json");
            writeUtf8(tmp, arr.toString());
            if (dst.exists()) dst.delete();
            tmp.renameTo(dst);
        } catch (Throwable ignored) {}
    }

    private static void deleteRecursive(File f) {
        if (f == null || !f.exists()) return;
        File[] children = f.listFiles();
        if (children != null) {
            for (File c : children) deleteRecursive(c);
        }
        f.delete();
    }

    private static void writeUtf8(File f, String content) throws Exception {
        try (FileOutputStream fos = new FileOutputStream(f, false)) {
            fos.write(content.getBytes(StandardCharsets.UTF_8));
        }
    }

    private static String readUtf8(File f) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        try (FileInputStream fis = new FileInputStream(f)) {
            byte[] buf = new byte[16384];
            int r;
            while ((r = fis.read(buf)) != -1) baos.write(buf, 0, r);
        }
        return new String(baos.toByteArray(), StandardCharsets.UTF_8);
    }

    public static boolean handleOfflineError(final WebView webView, final int errorCode, final String failingUrl) {
        if (webView == null || failingUrl == null) return false;
        if (failingUrl.startsWith("http://127.0.0.1:") || failingUrl.startsWith("file://")) return false;
        if (!failingUrl.startsWith("http://") && !failingUrl.startsWith("https://")) return false;
        if (failingUrl.contains("userver.") || failingUrl.contains("doubleclick")) return false;
        if (errorCode >= 0) return false;
        if (sContext == null) init(webView.getContext());
        final String base = getServerUrl();
        if (base == null || base.isEmpty()) return false;
        webView.post(new Runnable() {
            @Override
            public void run() {
                try {
                    String cur = webView.getUrl();
                    if (cur != null && cur.startsWith(base + "/offline.html")) return;
                    webView.loadUrl(base + "/offline.html");
                } catch (Throwable ignored) {}
            }
        });
        return true;
    }

    private static volatile WebView sOfflineWv = null;

    public static boolean isNetworkOnline(Context ctx) {
        if (ctx == null) return true;
        try {
            ConnectivityManager cm = (ConnectivityManager) ctx.getSystemService(Context.CONNECTIVITY_SERVICE);
            if (cm == null) return true;
            if (Build.VERSION.SDK_INT >= 23) {
                Network n = cm.getActiveNetwork();
                if (n == null) return false;
                NetworkCapabilities nc = cm.getNetworkCapabilities(n);
                return nc != null && nc.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET);
            } else {
                android.net.NetworkInfo ni = cm.getActiveNetworkInfo();
                return ni != null && ni.isConnected();
            }
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static void checkLaunchOffline(final Activity act) {
        if (act == null) return;
        sCurrentActivityRef = new java.lang.ref.WeakReference<>(act);
        init(act);
        if (!isNetworkOnline(act)) {
            new Handler(Looper.getMainLooper()).postDelayed(new Runnable() {
                @Override
                public void run() {
                    if (!act.isFinishing() && !isNetworkOnline(act)) {
                        showOfflineWebView(act);
                    }
                }
            }, 350);
        }
    }

    public static void showOfflineWebView(final Activity act) {
        if (act == null || act.isFinishing()) return;
        init(act);
        final String base = getServerUrl();
        if (base == null || base.isEmpty()) return;
        act.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (sOfflineWv != null) {
                        if (sOfflineWv.getParent() != null) {
                            sOfflineWv.bringToFront();
                            return;
                        }
                        sOfflineWv = null;
                    }
                    final WebView wv = new WebView(act);
                    wv.setBackgroundColor(Color.parseColor("#121214"));
                    WebSettings ws = wv.getSettings();
                    ws.setJavaScriptEnabled(true);
                    ws.setDomStorageEnabled(true);
                    ws.setMediaPlaybackRequiresUserGesture(false);
                    try {
                        Object bridge = Class.forName("com.reactnativecommunity.webview.NetMirrorBridge")
                            .getConstructor(Activity.class).newInstance(act);
                        wv.addJavascriptInterface(bridge, "NetMirrorNative");
                    } catch (Throwable ignored) {}

                    wv.setWebViewClient(new WebViewClient() {
                        @Override
                        public boolean shouldOverrideUrlLoading(WebView view, String url) {
                            if (url != null && url.startsWith("http://127.0.0.1:")) return false;
                            if (url != null && url.startsWith("https://")) {
                                tryGoOnline(act);
                                return true;
                            }
                            return false;
                        }

                        @Override
                        public void onPageFinished(WebView view, String url) {
                            super.onPageFinished(view, url);
                            try {
                                Class.forName("com.reactnativecommunity.webview.UIEnhancer")
                                    .getMethod("inject", WebView.class, String.class)
                                    .invoke(null, view, url);
                            } catch (Throwable ignored) {}
                        }
                    });

                    wv.setFocusableInTouchMode(true);
                    wv.requestFocus();
                    wv.setOnKeyListener(new View.OnKeyListener() {
                        @Override
                        public boolean onKey(View v, int keyCode, KeyEvent event) {
                            if (keyCode == KeyEvent.KEYCODE_BACK && event.getAction() == KeyEvent.ACTION_UP) {
                                wv.evaluateJavascript("window.pressfromAPP && window.pressfromAPP()", null);
                                return true;
                            }
                            return false;
                        }
                    });

                    FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT
                    );
                    act.addContentView(wv, lp);
                    sOfflineWv = wv;
                    wv.loadUrl(base + "/offline.html");
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void tryGoOnline(final Activity act) {
        if (act == null) return;
        if (!isNetworkOnline(act)) {
            act.runOnUiThread(new Runnable() {
                @Override
                public void run() {
                    Toast.makeText(act, "No internet connection. Connect to Wi-Fi or mobile data.", Toast.LENGTH_SHORT).show();
                }
            });
            return;
        }
        act.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (sOfflineWv != null) {
                        ViewGroup p = (ViewGroup) sOfflineWv.getParent();
                        if (p != null) p.removeView(sOfflineWv);
                        sOfflineWv.destroy();
                        sOfflineWv = null;
                    }
                    Intent i = act.getIntent();
                    act.finish();
                    act.startActivity(i);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static String httpGetText(String urlStr, int timeoutMs) throws Exception {
        HttpURLConnection conn = null;
        try {
            URL u = new URL(urlStr);
            conn = (HttpURLConnection) u.openConnection();
            conn.setInstanceFollowRedirects(true);
            conn.setUseCaches(false);
            conn.setConnectTimeout(timeoutMs);
            conn.setReadTimeout(timeoutMs);
            conn.setRequestProperty("User-Agent", "Mozilla/5.0 (Linux; Android 15) AppleWebKit/537.36 Chrome/131.0 Mobile Safari/537.36");
            conn.setRequestProperty("Accept", "application/atom+xml,text/html,application/xhtml+xml,*/*");
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) {
                throw new Exception("HTTP " + code);
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            try (InputStream is = new BufferedInputStream(conn.getInputStream(), 16384)) {
                byte[] buf = new byte[16384];
                int r;
                while ((r = is.read(buf)) != -1) baos.write(buf, 0, r);
            }
            return new String(baos.toByteArray(), StandardCharsets.UTF_8);
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static String unescapeBasicHtml(String s) {
        if (s == null) return "";
        return s.replace("&lt;", "<")
            .replace("&gt;", ">")
            .replace("&amp;", "&")
            .replace("&quot;", "\"")
            .replace("&#39;", "'")
            .replace("&apos;", "'");
    }

    public static String checkGithubReleasesNative() {
        try {
            String repoUrl = "https://github.com/smartworldarafath/Netmirror";
            String tag = "";
            String title = "";
            String bodyText = "";

            try {
                String atom = httpGetText(repoUrl + "/releases.atom", 10000);
                java.util.regex.Matcher em = java.util.regex.Pattern.compile("<entry>([\\s\\S]*?)</entry>").matcher(atom);
                if (em.find()) {
                    String entry = em.group(1);
                    java.util.regex.Matcher lm = java.util.regex.Pattern.compile("/releases/tag/([^\"<\\s]+)").matcher(entry);
                    if (lm.find()) tag = lm.group(1).trim();
                    java.util.regex.Matcher tm = java.util.regex.Pattern.compile("<title[^>]*>([\\s\\S]*?)</title>").matcher(entry);
                    if (tm.find()) title = unescapeBasicHtml(tm.group(1)).trim();
                    java.util.regex.Matcher cm = java.util.regex.Pattern.compile("<content[^>]*>([\\s\\S]*?)</content>").matcher(entry);
                    if (cm.find()) {
                        String html = unescapeBasicHtml(cm.group(1));
                        html = html.replaceAll("(?i)<li[^>]*>", "\n- ")
                            .replaceAll("(?i)</?(h[1-6]|p|div|ul|ol|tr|br\\s*/?)>", "\n")
                            .replaceAll("<[^>]+>", "");
                        html = unescapeBasicHtml(html).replaceAll("\n{3,}", "\n\n").trim();
                        bodyText = html;
                    }
                }
            } catch (Throwable ignored) {}

            if (tag.isEmpty()) {
                HttpURLConnection conn = null;
                try {
                    URL u = new URL(repoUrl + "/releases/latest");
                    conn = (HttpURLConnection) u.openConnection();
                    conn.setInstanceFollowRedirects(false);
                    conn.setConnectTimeout(10000);
                    conn.setReadTimeout(10000);
                    conn.setRequestProperty("User-Agent", "Mozilla/5.0");
                    int code = conn.getResponseCode();
                    String loc = conn.getHeaderField("Location");
                    if (loc != null && loc.contains("/releases/tag/")) {
                        tag = loc.substring(loc.lastIndexOf("/releases/tag/") + 14).trim();
                        int q = tag.indexOf('?');
                        if (q >= 0) tag = tag.substring(0, q);
                    } else if (code >= 200 && code < 300) {
                        String eff = conn.getURL().toString();
                        if (eff.contains("/releases/tag/")) {
                            tag = eff.substring(eff.lastIndexOf("/releases/tag/") + 14).trim();
                        }
                    }
                } finally {
                    if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
                }
            }

            if (tag.isEmpty()) {
                JSONObject err = new JSONObject();
                err.put("ok", false);
                err.put("error", "No published releases found on GitHub.");
                return err.toString();
            }

            String apkUrl = repoUrl + "/releases/download/" + tag + "/NetMirror_" + tag + ".apk";
            String apkName = "NetMirror_" + tag + ".apk";
            try {
                String exp = httpGetText(repoUrl + "/releases/expanded_assets/" + tag, 10000);
                java.util.regex.Matcher am = java.util.regex.Pattern.compile("href=\"(/smartworldarafath/Netmirror/releases/download/[^\"]+\\.apk)\"").matcher(exp);
                if (am.find()) {
                    String path = am.group(1);
                    apkUrl = "https://github.com" + path;
                    int sl = path.lastIndexOf('/');
                    if (sl >= 0 && sl < path.length() - 1) apkName = path.substring(sl + 1);
                }
            } catch (Throwable ignored) {}

            JSONObject asset = new JSONObject();
            asset.put("name", apkName);
            asset.put("browser_download_url", apkUrl);
            asset.put("size", 0L);

            JSONArray assets = new JSONArray();
            assets.put(asset);

            JSONObject out = new JSONObject();
            out.put("ok", true);
            out.put("tag_name", tag);
            out.put("name", title.isEmpty() ? ("NetMirror " + tag) : title);
            out.put("body", bodyText.isEmpty() ? ("Release " + tag + " available on GitHub.") : bodyText);
            out.put("html_url", repoUrl + "/releases/tag/" + tag);
            out.put("assets", assets);
            return out.toString();
        } catch (Throwable t) {
            try {
                JSONObject err = new JSONObject();
                err.put("ok", false);
                err.put("error", t.getMessage() != null ? t.getMessage() : "Network error");
                return err.toString();
            } catch (Throwable ignored) {
                return "{\"ok\":false,\"error\":\"Network error\"}";
            }
        }
    }
}
