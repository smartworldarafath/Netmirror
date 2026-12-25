package com.reactnativecommunity.webview;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Handler;
import android.os.Looper;
import android.util.LruCache;
import android.webkit.CookieManager;
import android.webkit.WebView;
import android.widget.ImageView;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Shared state bridge between the native Settings UI and NetMirror WebView preferences.
 * Guarantees new v3.7.5 defaults (including Depth = 0.00, Zoom = 0.88, Frost = 2.8)
 * and persists updates immediately so UI and WebView stay in sync without blocking main thread.
 */
public final class NMSettingsStore {
    public static final String PREFS_NAME = "NetMirrorSettings";
    public static final String KEY_UI_PREFS = "nm_ui_prefs";
    public static final String KEY_HISTORY = "nm_history_v1";
    public static final String KEY_LIKES = "nm_likes_v1";
    public static final String KEY_SAVED = "nm_saved_v1";
    public static final String KEY_DEFAULTS_V375 = "nm_v375_lg_migrated";

    public static final String APP_VERSION = "3.8.6";
    public static final int APP_BUILD = 386;
    public static final String APP_CHANNEL = "Beta 2";

    // v3.7.5 requested Liquid Glass defaults
    public static final int DEF_LG_SIZE = 160;
    public static final float DEF_LG_DEPTH = 0.00f;
    public static final float DEF_LG_BEND = 3.00f;
    public static final float DEF_LG_DISP = 0.00f;
    public static final float DEF_LG_ZOOM = 0.88f;
    public static final float DEF_LG_FROST = 2.8f;

    public static final int DEF_BLUR_PX = 12;
    public static final int DEF_TRANS_PCT = 64;
    public static final int DEF_DOCK_BLUR_PX = 12;
    public static final int DEF_DOCK_TRANS_PCT = 64;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IMG_POOL = Executors.newFixedThreadPool(4);
    private static final LruCache<String, Bitmap> IMG_CACHE = new LruCache<String, Bitmap>(8 * 1024 * 1024) {
        @Override
        protected int sizeOf(String key, Bitmap value) {
            return value != null ? value.getByteCount() : 0;
        }
    };

    private NMSettingsStore() {}

    public static final class UiState {
        public String theme = "dark"; // dark | light
        public boolean followSystem = false;
        public boolean amoled = false;
        public String quality = "high"; // low | medium | high
        public boolean hd1080 = true;
        public int blurPx = DEF_BLUR_PX;
        public int transPct = DEF_TRANS_PCT;
        public int dockBlurPx = DEF_DOCK_BLUR_PX;
        public int dockTransPct = DEF_DOCK_TRANS_PCT;
        public boolean betaEnabled = false;
        public String appUiStyle = "default"; // default | nothing

        public boolean lgEnabled = true;
        public String lgScope = "selected"; // selected | all
        public int lgSize = DEF_LG_SIZE;
        public float lgDepth = DEF_LG_DEPTH;
        public float lgBend = DEF_LG_BEND;
        public float lgDisp = DEF_LG_DISP;
        public float lgZoom = DEF_LG_ZOOM;
        public float lgFrost = DEF_LG_FROST;
    }

    public static UiState load(Context ctx) {
        UiState st = new UiState();
        if (ctx == null) return st;
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            String raw = sp.getString(KEY_UI_PREFS, "");
            JSONObject obj = (raw != null && !raw.trim().isEmpty()) ? new JSONObject(raw) : new JSONObject();

            st.theme = obj.optString("theme", "dark");
            if (!"light".equals(st.theme)) st.theme = "dark";
            st.followSystem = obj.optBoolean("followSystem", false);
            st.amoled = obj.optBoolean("amoled", false);
            st.quality = obj.optString("quality", "high");
            if (!"low".equals(st.quality) && !"medium".equals(st.quality)) st.quality = "high";

            // Sync HD 1080p preference with cookie if present
            if (obj.has("hd1080")) {
                st.hd1080 = obj.optBoolean("hd1080", true);
            } else {
                st.hd1080 = isHdCookieEnabled();
            }

            st.blurPx = clampInt(obj.optInt("blurPx", DEF_BLUR_PX), 0, 40);
            st.transPct = clampInt(obj.optInt("transPct", DEF_TRANS_PCT), 0, 100);
            st.dockBlurPx = clampInt(obj.optInt("dockBlurPx", DEF_DOCK_BLUR_PX), 0, 40);
            st.dockTransPct = clampInt(obj.optInt("dockTransPct", DEF_DOCK_TRANS_PCT), 0, 100);
            st.betaEnabled = obj.optBoolean("betaEnabled", false);
            String rawUi = obj.optString("appUiStyle", "default");
            st.appUiStyle = "nothing".equals(rawUi) ? "nothing" : "default";

            JSONObject lg = obj.optJSONObject("lg");
            boolean migratedV375 = sp.getBoolean(KEY_DEFAULTS_V375, false);
            if (lg != null && migratedV375) {
                st.lgEnabled = lg.optBoolean("enabled", true);
                st.lgScope = "all".equals(lg.optString("scope")) ? "all" : "selected";
                st.lgSize = clampInt(lg.optInt("size", DEF_LG_SIZE), 40, 320);
                // Read depth without treating 0.00 as missing
                st.lgDepth = lg.has("depth") ? clampFloat((float) lg.optDouble("depth", DEF_LG_DEPTH), 0.00f, 1.00f) : DEF_LG_DEPTH;
                st.lgBend = clampFloat((float) lg.optDouble("bend", DEF_LG_BEND), 0.00f, 4.00f);
                st.lgDisp = clampFloat((float) lg.optDouble("dispersion", DEF_LG_DISP), 0.00f, 1.00f);
                st.lgZoom = clampFloat((float) lg.optDouble("zoom", DEF_LG_ZOOM), 0.80f, 2.50f);
                st.lgFrost = clampFloat((float) lg.optDouble("frost", DEF_LG_FROST), 0.0f, 20.0f);
            } else {
                // One-time v3.7.5 migration applies requested Liquid Glass defaults
                if (lg != null) {
                    st.lgEnabled = lg.optBoolean("enabled", true);
                    st.lgScope = "all".equals(lg.optString("scope")) ? "all" : "selected";
                }
                resetLgDefaults(st);
                sp.edit().putBoolean(KEY_DEFAULTS_V375, true).apply();
                save(ctx, st, false);
            }
        } catch (Throwable ignored) {}
        return st;
    }

    public static void resetLgDefaults(UiState st) {
        st.lgSize = DEF_LG_SIZE;
        st.lgDepth = DEF_LG_DEPTH;
        st.lgBend = DEF_LG_BEND;
        st.lgDisp = DEF_LG_DISP;
        st.lgZoom = DEF_LG_ZOOM;
        st.lgFrost = DEF_LG_FROST;
    }

    public static void save(Context ctx, UiState st, boolean pushWeb) {
        if (ctx == null || st == null) return;
        try {
            JSONObject obj = new JSONObject();
            obj.put("theme", st.theme);
            obj.put("followSystem", st.followSystem);
            obj.put("amoled", st.amoled);
            obj.put("quality", st.quality);
            obj.put("hd1080", st.hd1080);
            obj.put("blurPx", st.blurPx);
            obj.put("transPct", st.transPct);
            obj.put("dockBlurPx", st.dockBlurPx);
            obj.put("dockTransPct", st.dockTransPct);
            obj.put("betaEnabled", st.betaEnabled);
            obj.put("appUiStyle", "nothing".equals(st.appUiStyle) ? "nothing" : "default");

            JSONObject lg = new JSONObject();
            lg.put("v", 375);
            lg.put("enabled", st.lgEnabled);
            lg.put("scope", st.lgScope);
            lg.put("size", st.lgSize);
            lg.put("depth", Math.round(st.lgDepth * 100.0) / 100.0);
            lg.put("bend", Math.round(st.lgBend * 100.0) / 100.0);
            lg.put("dispersion", Math.round(st.lgDisp * 100.0) / 100.0);
            lg.put("zoom", Math.round(st.lgZoom * 100.0) / 100.0);
            lg.put("frost", Math.round(st.lgFrost * 10.0) / 10.0);
            obj.put("lg", lg);

            String json = obj.toString();
            SharedPreferences sp = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            sp.edit().putString(KEY_UI_PREFS, json).putBoolean(KEY_DEFAULTS_V375, true).apply();

            if (pushWeb) {
                syncHdCookie(st.hd1080);
                String escaped = JSONObject.quote(json);
                String uiEsc = JSONObject.quote("nothing".equals(st.appUiStyle) ? "nothing" : "default");
                pushJsToWebView("try{window.__NM_APPLY_NATIVE_PREFS__&&window.__NM_APPLY_NATIVE_PREFS__(" + escaped + ");window.__NM_APPLY_APP_UI__&&window.__NM_APPLY_APP_UI__(" + uiEsc + ");}catch(e){}");
            }
        } catch (Throwable ignored) {}
    }

    public static boolean isHdCookieEnabled() {
        try {
            CookieManager cm = CookieManager.getInstance();
            String c1 = cm.getCookie("https://net89.cc");
            if (c1 != null && c1.contains("hd=on")) return true;
            if (c1 != null && c1.contains("hd=off")) return false;
            WebView wv = NMDisplayController.getWebView();
            if (wv != null && wv.getUrl() != null) {
                String c2 = cm.getCookie(wv.getUrl());
                if (c2 != null && c2.contains("hd=on")) return true;
                if (c2 != null && c2.contains("hd=off")) return false;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static void syncHdCookie(boolean hdOn) {
        try {
            CookieManager cm = CookieManager.getInstance();
            cm.setAcceptCookie(true);
            String val = hdOn ? "hd=on; path=/; max-age=31536000" : "hd=off; path=/; max-age=31536000";
            cm.setCookie("https://net89.cc", val);
            WebView wv = NMDisplayController.getWebView();
            if (wv != null && wv.getUrl() != null && wv.getUrl().startsWith("http")) {
                cm.setCookie(wv.getUrl(), val);
            }
            cm.flush();
        } catch (Throwable ignored) {}
    }

    public static JSONArray readLibraryArray(Context ctx, String key) {
        if (ctx == null) return new JSONArray();
        try {
            String raw = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE).getString(key, "[]");
            return new JSONArray(raw != null && !raw.isEmpty() ? raw : "[]");
        } catch (Throwable ignored) {
            return new JSONArray();
        }
    }

    public static void writeLibraryArray(Context ctx, String key, JSONArray arr, boolean pushWeb) {
        if (ctx == null || arr == null) return;
        try {
            String json = arr.toString();
            ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE).edit().putString(key, json).apply();
            if (pushWeb) {
                pushJsToWebView("try{window.__NM_SYNC_LIBRARY_FROM_NATIVE__&&window.__NM_SYNC_LIBRARY_FROM_NATIVE__("
                    + JSONObject.quote(key) + "," + JSONObject.quote(json) + ");}catch(e){}");
            }
        } catch (Throwable ignored) {}
    }

    public static void syncFromJs(Context ctx, String key, String json) {
        if (ctx == null || key == null || json == null) return;
        if (!KEY_HISTORY.equals(key) && !KEY_LIKES.equals(key) && !KEY_SAVED.equals(key)) return;
        try {
            ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE).edit().putString(key, json).apply();
        } catch (Throwable ignored) {}
    }

    public static String readLibraryString(Context ctx, String key) {
        if (ctx == null || key == null) return "[]";
        if (!KEY_HISTORY.equals(key) && !KEY_LIKES.equals(key) && !KEY_SAVED.equals(key)) return "[]";
        try {
            String val = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE).getString(key, "[]");
            return (val != null && !val.isEmpty()) ? val : "[]";
        } catch (Throwable ignored) {
            return "[]";
        }
    }

    public static void pushJsToWebView(final String js) {
        final WebView wv = NMDisplayController.getWebView();
        if (wv == null || js == null) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                try {
                    wv.evaluateJavascript(js, null);
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void loadImageAsync(final String urlStr, final ImageView target) {
        loadImageAsync(target, urlStr);
    }

    public static void loadImageAsync(final String primaryUrl, final String fallbackUrl, final ImageView target) {
        loadImageAsync(target, primaryUrl, fallbackUrl);
    }

    public static void loadImageAsync(final ImageView target, final String... candidateUrls) {
        if (target == null || candidateUrls == null || candidateUrls.length == 0) return;
        final java.util.List<String> urls = new java.util.ArrayList<>();
        for (String raw : candidateUrls) {
            if (raw == null) continue;
            String trimmed = raw.trim();
            if (!trimmed.isEmpty() && !urls.contains(trimmed)) {
                urls.add(trimmed);
            }
        }
        if (urls.isEmpty()) return;
        final String primary = urls.get(0);
        target.setTag(primary);
        for (String u : urls) {
            Bitmap cached = IMG_CACHE.get(u);
            if (cached != null && !cached.isRecycled()) {
                target.setImageBitmap(cached);
                return;
            }
        }
        target.setImageBitmap(null);
        final Context appCtx = target.getContext() != null ? target.getContext().getApplicationContext() : null;
        final WeakReference<ImageView> ref = new WeakReference<>(target);
        IMG_POOL.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap bmp = null;
                String matched = null;
                for (String u : urls) {
                    bmp = decodeBitmapSource(appCtx, u);
                    if (bmp != null) {
                        matched = u;
                        break;
                    }
                }
                if (bmp != null) {
                    IMG_CACHE.put(primary, bmp);
                    if (matched != null && !matched.equals(primary)) {
                        IMG_CACHE.put(matched, bmp);
                    }
                }
                final Bitmap result = bmp;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        ImageView iv = ref.get();
                        if (iv != null && result != null && primary.equals(iv.getTag())) {
                            iv.setAlpha(0f);
                            iv.setImageBitmap(result);
                            iv.animate().alpha(1f).setDuration(180L).start();
                        }
                    }
                });
            }
        });
    }

    private static Bitmap decodeBitmapSource(Context ctx, String src) {
        if (src == null || src.isEmpty()) return null;
        HttpURLConnection conn = null;
        try {
            if (src.startsWith("asset://")) {
                if (ctx == null) return null;
                String path = src.substring(8);
                try (InputStream is = ctx.getAssets().open(path)) {
                    return BitmapFactory.decodeStream(is);
                }
            } else if (src.startsWith("file://")) {
                return BitmapFactory.decodeFile(src.substring(7));
            } else if (src.startsWith("http://") || src.startsWith("https://")) {
                conn = (HttpURLConnection) new URL(src).openConnection();
                conn.setConnectTimeout(6000);
                conn.setReadTimeout(8000);
                conn.setInstanceFollowRedirects(true);
                conn.setRequestProperty("User-Agent",
                    "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Mobile Safari/537.36");
                conn.setRequestProperty("Referer", "https://net89.cc/");
                int code = conn.getResponseCode();
                if (code >= 200 && code < 300) {
                    try (InputStream is = conn.getInputStream()) {
                        return BitmapFactory.decodeStream(is);
                    }
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (conn != null) try { conn.disconnect(); } catch (Throwable ignored) {}
        }
        return null;
    }

    public static Bitmap loadAssetBitmap(Context ctx, String assetName) {
        if (ctx == null) return null;
        String key = "asset://" + assetName;
        Bitmap cached = IMG_CACHE.get(key);
        if (cached != null && !cached.isRecycled()) return cached;
        try (InputStream is = ctx.getAssets().open(assetName)) {
            Bitmap b = BitmapFactory.decodeStream(is);
            if (b != null) IMG_CACHE.put(key, b);
            return b;
        } catch (Throwable ignored) {
            return null;
        }
    }

    public static int clampInt(int v, int min, int max) {
        return Math.max(min, Math.min(max, v));
    }

    public static float clampFloat(float v, float min, float max) {
        if (Float.isNaN(v)) return min;
        return Math.max(min, Math.min(max, v));
    }
}
