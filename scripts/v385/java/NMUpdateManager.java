package com.reactnativecommunity.webview;

import android.app.Activity;
import android.app.Dialog;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Base64;
import android.util.DisplayMetrics;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.webkit.CookieManager;
import android.webkit.WebSettings;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.core.content.b;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.ref.WeakReference;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class NMUpdateManager {
    private static final String REPO_BASE = "https://github.com/smartworldarafath/Netmirror";
    private static final String API_RELEASES = "https://api.github.com/repos/smartworldarafath/Netmirror/releases?per_page=10";
    private static final String PREFS_NAME = "nm_update_prefs";
    private static final String KEY_LAST_JSON = "last_release_json";
    private static final String KEY_LAST_TS = "last_check_ms";
    private static final String CHANNEL_ID = "nm_updates";
    private static final int NOTIF_ID = 93680;
    private static final int REQ_NOTIF_PERM = 9368;

    private static volatile boolean sPromptedThisSession = false;
    private static WeakReference<Dialog> sActiveDialog = null;

    public static void onAppCreate(final Activity activity, final Intent intent) {
        if (activity == null) return;
        try {
            ensureNotificationChannel(activity);
            requestNotificationPermissionIfNeeded(activity);
        } catch (Throwable ignored) {}

        sPromptedThisSession = false;
        prewarmSessionAsync(activity.getApplicationContext());
        final boolean fromNotif = intent != null && intent.getBooleanExtra("nm_open_update_dialog", false);
        if (fromNotif) {
            checkNowAndPrompt(activity, false);
            return;
        }

        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    String json = fetchLatestReleaseJsonInternal(activity.getApplicationContext());
                    if (json == null || json.isEmpty()) return;
                    JSONObject rel = new JSONObject(json);
                    if (!rel.optBoolean("ok", false)) return;
                    String latestTag = rel.optString("tag_name", "");
                    String installedVer = getInstalledVersion(activity);
                    if (latestTag.isEmpty() || compareSemver(latestTag, installedVer) <= 0) return;

                    String relName = rel.optString("name", "NetMirror " + latestTag);
                    String body = rel.optString("body", "");
                    String dlUrl = extractApkDownloadUrl(rel, latestTag);
                    long sizeBytes = extractApkSize(rel);

                    postUpdateNotification(activity.getApplicationContext(), installedVer, latestTag, relName, body);
                    maybeShowMiniPopup(activity, installedVer, latestTag, relName, body, dlUrl, sizeBytes, false, false);
                } catch (Throwable ignored) {}
            }
        }, "nm-update-boot");
        t.setDaemon(true);
        t.start();
    }

    private static volatile boolean sPrewarmRunning = false;

    private static void prewarmSessionAsync(final Context ctx) {
        if (ctx == null || sPrewarmRunning) return;
        sPrewarmRunning = true;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                HttpURLConnection homeConn = null;
                HttpURLConnection verifyConn = null;
                try {
                    String checkResp = httpGetString("https://mobiledetects.com/check.php", 6000);
                    if (checkResp == null || checkResp.isEmpty()) return;
                    JSONObject obj = new JSONObject(checkResp);
                    String tokenHash = obj.optString("token_hash", "").trim();
                    if (tokenHash.isEmpty()) return;
                    String homeUrl = new String(Base64.decode(tokenHash, Base64.DEFAULT), "UTF-8").trim();
                    if (!homeUrl.startsWith("http")) return;

                    CookieManager cm = CookieManager.getInstance();
                    cm.setAcceptCookie(true);
                    String existingCookie = cm.getCookie(homeUrl);
                    if (existingCookie != null && existingCookie.contains("t_hash_t=")) {
                        return;
                    }

                    String ua = "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36";
                    try {
                        String sysUa = WebSettings.getDefaultUserAgent(ctx);
                        if (sysUa != null && !sysUa.isEmpty()) ua = sysUa;
                    } catch (Throwable ignored) {}
                    if (!ua.contains("/OS.Gatu")) ua = ua + " /OS.Gatu v3.1";

                    URL u = new URL(homeUrl);
                    homeConn = (HttpURLConnection) u.openConnection();
                    homeConn.setInstanceFollowRedirects(true);
                    homeConn.setConnectTimeout(7000);
                    homeConn.setReadTimeout(7000);
                    homeConn.setRequestProperty("User-Agent", ua);
                    if (existingCookie != null && !existingCookie.isEmpty()) {
                        homeConn.setRequestProperty("Cookie", existingCookie);
                    }
                    int code = homeConn.getResponseCode();
                    if (code < 200 || code >= 300) return;

                    // Prevent racing with WebView's own addhash / t_hash_t session cookie
                    String latestCookie = cm.getCookie(homeUrl);
                    if (latestCookie != null && (latestCookie.contains("t_hash_t=") || latestCookie.contains("addhash="))) {
                        return;
                    }

                    StringBuilder verifyCookieHdr = new StringBuilder();
                    List<String> setCookies = homeConn.getHeaderFields().get("Set-Cookie");
                    if (setCookies != null) {
                        for (String sc : setCookies) {
                            if (sc != null && !sc.isEmpty()) {
                                cm.setCookie(homeUrl, sc);
                                String pair = sc.split(";", 2)[0].trim();
                                if (!pair.isEmpty()) {
                                    if (verifyCookieHdr.length() > 0) verifyCookieHdr.append("; ");
                                    verifyCookieHdr.append(pair);
                                }
                            }
                        }
                        cm.flush();
                    }

                    InputStream in = homeConn.getInputStream();
                    ByteArrayOutputStream bos = new ByteArrayOutputStream();
                    byte[] buf = new byte[8192];
                    int n;
                    while ((n = in.read(buf)) != -1) {
                        bos.write(buf, 0, n);
                    }
                    in.close();
                    String html = bos.toString("UTF-8");
                    if (html.contains("tray-container")) return;

                    String addhash = matchFirst(html, "data-addhash=\"([^\"]+)\"").trim();
                    if (addhash.isEmpty()) return;

                    String noComments = html.replaceAll("(?m)^\\s*//.*$", "");
                    String vsite = matchFirst(noComments, "var\\s+Vsite2\\s*=\\s*[\"']([^\"']+)[\"']").trim();
                    if (vsite.isEmpty()) vsite = "userver";
                    String qury = matchFirst(noComments, "var\\s+Qury\\s*=\\s*[\"']([^\"']+)[\"']").trim();
                    if (qury.isEmpty()) qury = "ffr455";

                    String baseDomain = u.getHost().replaceFirst("^(?i)(www|m)\\.", "");
                    String verifyTarget = "https://" + vsite + "." + baseDomain + "/?"
                            + URLEncoder.encode(qury, "UTF-8") + "="
                            + URLEncoder.encode(addhash, "UTF-8") + "&a=y";

                    verifyConn = (HttpURLConnection) new URL(verifyTarget).openConnection();
                    verifyConn.setInstanceFollowRedirects(false);
                    verifyConn.setConnectTimeout(6000);
                    verifyConn.setReadTimeout(6000);
                    verifyConn.setRequestProperty("User-Agent", ua);
                    verifyConn.setRequestProperty("Referer", homeUrl);
                    String vc = verifyCookieHdr.toString();
                    if (!vc.isEmpty()) {
                        verifyConn.setRequestProperty("Cookie", vc);
                    }
                    verifyConn.getResponseCode();
                } catch (Throwable ignored) {
                } finally {
                    sPrewarmRunning = false;
                    try { if (homeConn != null) homeConn.disconnect(); } catch (Throwable ignored) {}
                    try { if (verifyConn != null) verifyConn.disconnect(); } catch (Throwable ignored) {}
                }
            }
        }, "nm-session-prewarm");
        t.setDaemon(true);
        t.start();
    }

    public static void onNewIntent(final Activity activity, final Intent intent) {
        if (activity == null || intent == null) return;
        if (intent.getBooleanExtra("nm_open_update_dialog", false)) {
            sPromptedThisSession = false;
            checkNowAndPrompt(activity, false);
        }
    }

    public static void checkNowAndPrompt(final Activity activity, final boolean showLatestToast) {
        if (activity == null) return;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    String json = fetchLatestReleaseJsonInternal(activity.getApplicationContext());
                    JSONObject rel = (json != null && !json.isEmpty()) ? new JSONObject(json) : null;
                    if (rel == null || !rel.optBoolean("ok", false)) {
                        String cached = activity.getApplicationContext()
                                .getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                                .getString(KEY_LAST_JSON, "");
                        if (!cached.isEmpty()) {
                            rel = new JSONObject(cached);
                        }
                    }
                    if (rel == null || !rel.optBoolean("ok", false)) {
                        if (showLatestToast) {
                            showToastOnUi(activity, "Unable to reach GitHub right now");
                        }
                        return;
                    }
                    String latestTag = rel.optString("tag_name", "");
                    String installedVer = getInstalledVersion(activity);
                    if (latestTag.isEmpty() || compareSemver(latestTag, installedVer) <= 0) {
                        if (showLatestToast) {
                            showToastOnUi(activity, "You're on the latest version (v" + installedVer + ")");
                        }
                        return;
                    }
                    String relName = rel.optString("name", "NetMirror " + latestTag);
                    String body = rel.optString("body", "");
                    String dlUrl = extractApkDownloadUrl(rel, latestTag);
                    long sizeBytes = extractApkSize(rel);

                    postUpdateNotification(activity.getApplicationContext(), installedVer, latestTag, relName, body);
                    maybeShowMiniPopup(activity, installedVer, latestTag, relName, body, dlUrl, sizeBytes, true, false);
                } catch (Throwable ignored) {
                    if (showLatestToast) {
                        showToastOnUi(activity, "Update check failed");
                    }
                }
            }
        }, "nm-update-manual");
        t.setDaemon(true);
        t.start();
    }

    public static String fetchLatestReleaseJson(Context ctx) {
        return fetchLatestReleaseJsonInternal(ctx);
    }

    public static void handleUpdateClick(final Activity activity, final String url) {
        if (activity == null || url == null || url.trim().isEmpty()) return;
        final String cleanUrl = url.trim();
        final String low = cleanUrl.toLowerCase(Locale.US);
        final boolean isApkUrl = low.endsWith(".apk") || low.contains(".apk?") || low.contains("/releases/download/");
        if (!isApkUrl) {
            openExternalUrl(activity, cleanUrl);
            return;
        }
        String installedVer = getInstalledVersion(activity);
        String tag = extractTagFromUrl(cleanUrl);
        if (tag.isEmpty()) tag = "Latest";
        String relName = "NetMirror " + tag;
        String body = "Downloading update package...";
        long sizeBytes = 0L;
        try {
            String cached = activity.getApplicationContext()
                    .getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                    .getString(KEY_LAST_JSON, "");
            if (!cached.isEmpty()) {
                JSONObject rel = new JSONObject(cached);
                if (rel.optBoolean("ok", false)) {
                    String cachedTag = rel.optString("tag_name", "");
                    if (!cachedTag.isEmpty()) tag = cachedTag;
                    relName = rel.optString("name", relName);
                    body = rel.optString("body", body);
                    sizeBytes = extractApkSize(rel);
                }
            }
        } catch (Throwable ignored) {}
        maybeShowMiniPopup(activity, installedVer, tag, relName, body, cleanUrl, sizeBytes, true, true);
    }

    private static void requestNotificationPermissionIfNeeded(Activity activity) {
        if (Build.VERSION.SDK_INT >= 33) {
            if (activity.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != PackageManager.PERMISSION_GRANTED) {
                activity.requestPermissions(new String[]{"android.permission.POST_NOTIFICATIONS"}, REQ_NOTIF_PERM);
            }
        }
    }

    private static void ensureNotificationChannel(Context ctx) {
        if (Build.VERSION.SDK_INT >= 26) {
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return;
            NotificationChannel existing = nm.getNotificationChannel(CHANNEL_ID);
            if (existing == null) {
                NotificationChannel ch = new NotificationChannel(CHANNEL_ID, "App Updates", NotificationManager.IMPORTANCE_HIGH);
                ch.setDescription("Alerts when a new NetMirror update is ready");
                ch.enableVibration(true);
                nm.createNotificationChannel(ch);
            }
        }
    }

    private static void postUpdateNotification(Context ctx, String installedVer, String latestTag, String releaseName, String notes) {
        try {
            if (Build.VERSION.SDK_INT >= 33) {
                if (ctx.checkSelfPermission("android.permission.POST_NOTIFICATIONS") != PackageManager.PERMISSION_GRANTED) {
                    return;
                }
            }
            ensureNotificationChannel(ctx);
            NotificationManager nm = (NotificationManager) ctx.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm == null) return;

            Intent launchIntent = ctx.getPackageManager().getLaunchIntentForPackage(ctx.getPackageName());
            if (launchIntent == null) {
                launchIntent = new Intent(Intent.ACTION_MAIN);
                launchIntent.setPackage(ctx.getPackageName());
            }
            launchIntent.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP | Intent.FLAG_ACTIVITY_CLEAR_TOP);
            launchIntent.putExtra("nm_open_update_dialog", true);

            int piFlags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 23) {
                piFlags |= PendingIntent.FLAG_IMMUTABLE;
            }
            PendingIntent pi = PendingIntent.getActivity(ctx, NOTIF_ID, launchIntent, piFlags);

            String title = "NetMirror Update Available (" + latestTag + ")";
            String shortMsg = "New version " + latestTag + " is out (current: v" + installedVer + "). Tap to update.";
            String longMsg = shortMsg;
            if (notes != null && !notes.trim().isEmpty()) {
                String trimmed = notes.trim();
                if (trimmed.length() > 220) trimmed = trimmed.substring(0, 220) + "...";
                longMsg = shortMsg + "\n" + trimmed;
            }

            Notification.Builder b;
            if (Build.VERSION.SDK_INT >= 26) {
                b = new Notification.Builder(ctx, CHANNEL_ID);
            } else {
                b = new Notification.Builder(ctx);
                b.setPriority(Notification.PRIORITY_HIGH);
            }
            int iconRes = ctx.getApplicationInfo().icon;
            if (iconRes == 0) iconRes = android.R.drawable.stat_sys_download_done;

            b.setSmallIcon(iconRes)
                    .setContentTitle(title)
                    .setContentText(shortMsg)
                    .setStyle(new Notification.BigTextStyle().bigText(longMsg))
                    .setAutoCancel(true)
                    .setContentIntent(pi);

            nm.notify(NOTIF_ID, b.build());
        } catch (Throwable ignored) {}
    }

    private static void maybeShowMiniPopup(
            final Activity activity,
            final String installedVer,
            final String latestTag,
            final String releaseName,
            final String notes,
            final String downloadUrl,
            final long sizeBytes,
            final boolean forceShow,
            final boolean autoStartDownload
    ) {
        if (activity == null) return;
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (activity.isFinishing()) return;
                    if (Build.VERSION.SDK_INT >= 17 && activity.isDestroyed()) return;

                    Dialog prev = sActiveDialog != null ? sActiveDialog.get() : null;
                    if (prev != null && prev.isShowing()) {
                        if (!forceShow) return;
                        try { prev.dismiss(); } catch (Throwable ignored) {}
                    }
                    if (!forceShow && sPromptedThisSession) return;
                    sPromptedThisSession = true;

                    showMiniDialogInternal(activity, installedVer, latestTag, releaseName, notes, downloadUrl, sizeBytes, autoStartDownload);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static int dp(Context ctx, int val) {
        return Math.round(TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, val, ctx.getResources().getDisplayMetrics()));
    }

    private static void showMiniDialogInternal(
            final Activity activity,
            final String installedVer,
            final String latestTag,
            final String releaseName,
            final String notes,
            final String downloadUrl,
            final long sizeBytes,
            final boolean autoStartDownload
    ) {
        final Dialog dialog = new Dialog(activity);
        dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        dialog.setCancelable(true);
        dialog.setCanceledOnTouchOutside(true);

        LinearLayout card = new LinearLayout(activity);
        card.setOrientation(LinearLayout.VERTICAL);
        int pad = dp(activity, 18);
        card.setPadding(pad, pad, pad, pad);

        GradientDrawable cardBg = new GradientDrawable();
        cardBg.setColor(Color.parseColor("#18181F"));
        cardBg.setCornerRadius(dp(activity, 20));
        cardBg.setStroke(dp(activity, 1), Color.parseColor("#30FFFFFF"));
        card.setBackground(cardBg);

        // Header row: App Icon + Title + Version pill
        LinearLayout header = new LinearLayout(activity);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);

        ImageView iconView = new ImageView(activity);
        try {
            Drawable appIcon = activity.getApplicationInfo().loadIcon(activity.getPackageManager());
            if (appIcon != null) iconView.setImageDrawable(appIcon);
        } catch (Throwable ignored) {}
        LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(dp(activity, 42), dp(activity, 42));
        iconLp.rightMargin = dp(activity, 12);
        header.addView(iconView, iconLp);

        LinearLayout titleCol = new LinearLayout(activity);
        titleCol.setOrientation(LinearLayout.VERTICAL);

        TextView titleTv = new TextView(activity);
        titleTv.setText("Update Available");
        titleTv.setTextColor(Color.WHITE);
        titleTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 16.5f);
        titleTv.setTypeface(Typeface.DEFAULT_BOLD);
        titleCol.addView(titleTv);

        TextView badgeTv = new TextView(activity);
        String sizeStr = sizeBytes > 0 ? String.format(Locale.US, " • %.1f MB", sizeBytes / (1024.0 * 1024.0)) : "";
        badgeTv.setText("v" + installedVer + " -> " + latestTag + sizeStr);
        badgeTv.setTextColor(Color.parseColor("#34D399"));
        badgeTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
        badgeTv.setTypeface(Typeface.DEFAULT_BOLD);
        LinearLayout.LayoutParams badgeLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        badgeLp.topMargin = dp(activity, 2);
        titleCol.addView(badgeTv, badgeLp);

        header.addView(titleCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        card.addView(header);

        // Subtitle / Release Name
        if (releaseName != null && !releaseName.trim().isEmpty()) {
            TextView subTv = new TextView(activity);
            subTv.setText(releaseName.trim());
            subTv.setTextColor(Color.parseColor("#F4F4F6"));
            subTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
            subTv.setTypeface(Typeface.DEFAULT_BOLD);
            subTv.setSingleLine(true);
            subTv.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            subLp.topMargin = dp(activity, 12);
            card.addView(subTv, subLp);
        }

        // Scrollable compact changelog
        ScrollView notesScroll = new ScrollView(activity);
        TextView notesTv = new TextView(activity);
        String cleanNotes = (notes != null && !notes.trim().isEmpty()) ? notes.trim() : "Bug fixes, improvements, and latest NetMirror updates.";
        notesTv.setText(cleanNotes);
        notesTv.setTextColor(Color.parseColor("#B4B4C2"));
        notesTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        notesTv.setLineSpacing(0f, 1.25f);
        notesScroll.addView(notesTv);
        LinearLayout.LayoutParams scrollLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, dp(activity, 88));
        scrollLp.topMargin = dp(activity, 6);
        card.addView(notesScroll, scrollLp);

        // Progress bar + status text (shown when downloading)
        final LinearLayout progWrap = new LinearLayout(activity);
        progWrap.setOrientation(LinearLayout.VERTICAL);
        progWrap.setVisibility(View.GONE);
        LinearLayout.LayoutParams progWrapLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        progWrapLp.topMargin = dp(activity, 12);

        final ProgressBar progBar = new ProgressBar(activity, null, android.R.attr.progressBarStyleHorizontal);
        progBar.setMax(100);
        progBar.setProgress(0);
        if (Build.VERSION.SDK_INT >= 21) {
            progBar.setProgressTintList(ColorStateList.valueOf(Color.parseColor("#E50914")));
            progBar.setProgressBackgroundTintList(ColorStateList.valueOf(Color.parseColor("#33FFFFFF")));
        }
        progWrap.addView(progBar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final TextView progText = new TextView(activity);
        progText.setText("Preparing download...");
        progText.setTextColor(Color.parseColor("#D6D6E0"));
        progText.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
        LinearLayout.LayoutParams ptLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        ptLp.topMargin = dp(activity, 4);
        progWrap.addView(progText, ptLp);

        card.addView(progWrap, progWrapLp);

        // Bottom button row: Later + Update
        LinearLayout btnRow = new LinearLayout(activity);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams btnRowLp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        btnRowLp.topMargin = dp(activity, 14);

        final Button laterBtn = new Button(activity);
        laterBtn.setText("Later");
        laterBtn.setAllCaps(false);
        laterBtn.setPadding(0, 0, 0, 0);
        laterBtn.setTextColor(Color.parseColor("#E2E2EC"));
        laterBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        GradientDrawable laterBg = new GradientDrawable();
        laterBg.setColor(Color.parseColor("#2A2A34"));
        laterBg.setCornerRadius(dp(activity, 999));
        laterBtn.setBackground(laterBg);
        if (Build.VERSION.SDK_INT >= 21) laterBtn.setStateListAnimator(null);
        LinearLayout.LayoutParams laterLp = new LinearLayout.LayoutParams(0, dp(activity, 40), 1f);
        laterLp.rightMargin = dp(activity, 8);
        btnRow.addView(laterBtn, laterLp);

        final Button updateBtn = new Button(activity);
        updateBtn.setText("Update");
        updateBtn.setAllCaps(false);
        updateBtn.setPadding(0, 0, 0, 0);
        updateBtn.setTextColor(Color.WHITE);
        updateBtn.setTypeface(Typeface.DEFAULT_BOLD);
        updateBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f);
        GradientDrawable updBg = new GradientDrawable();
        updBg.setColor(Color.parseColor("#E50914"));
        updBg.setCornerRadius(dp(activity, 999));
        updateBtn.setBackground(updBg);
        if (Build.VERSION.SDK_INT >= 21) updateBtn.setStateListAnimator(null);
        LinearLayout.LayoutParams updLp = new LinearLayout.LayoutParams(0, dp(activity, 40), 1.3f);
        btnRow.addView(updateBtn, updLp);

        card.addView(btnRow, btnRowLp);

        dialog.setContentView(card);
        Window win = dialog.getWindow();
        if (win != null) {
            win.setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
            win.setGravity(Gravity.CENTER);
            win.addFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND);
            WindowManager.LayoutParams lp = win.getAttributes();
            DisplayMetrics dm = activity.getResources().getDisplayMetrics();
            int maxW = Math.min(dp(activity, 336), dm.widthPixels - dp(activity, 36));
            lp.width = Math.max(dp(activity, 272), maxW);
            lp.height = WindowManager.LayoutParams.WRAP_CONTENT;
            lp.dimAmount = 0.60f;
            win.setAttributes(lp);
        }

        final File[] downloadedApkHolder = new File[1];
        final boolean[] downloading = new boolean[]{false};

        laterBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try { dialog.dismiss(); } catch (Throwable ignored) {}
            }
        });

        updateBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (downloading[0]) return;
                if (downloadedApkHolder[0] != null && downloadedApkHolder[0].exists()) {
                    installApkFile(activity, downloadedApkHolder[0], downloadUrl);
                    return;
                }
                String target = downloadUrl;
                if (target == null || target.isEmpty()) target = REPO_BASE + "/releases/tag/" + latestTag;
                String low = target.toLowerCase(Locale.US);
                if (!low.endsWith(".apk") && !low.contains(".apk?") && !low.contains("/releases/download/")) {
                    openExternalUrl(activity, target);
                    try { dialog.dismiss(); } catch (Throwable ignored) {}
                    return;
                }
                downloading[0] = true;
                updateBtn.setEnabled(false);
                updateBtn.setText("Downloading...");
                progWrap.setVisibility(View.VISIBLE);
                progBar.setIndeterminate(true);
                progText.setText("Connecting to GitHub...");
                startApkDownload(activity, target, latestTag, progBar, progText, updateBtn, downloading, downloadedApkHolder);
            }
        });

        sActiveDialog = new WeakReference<Dialog>(dialog);
        dialog.show();

        if (autoStartDownload) {
            updateBtn.performClick();
        }
    }

    private static void startApkDownload(
            final Activity activity,
            final String apkUrl,
            final String latestTag,
            final ProgressBar progBar,
            final TextView progText,
            final Button updateBtn,
            final boolean[] downloading,
            final File[] downloadedApkHolder
    ) {
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                HttpURLConnection conn = null;
                InputStream in = null;
                FileOutputStream out = null;
                try {
                    String currentUrl = apkUrl;
                    for (int hop = 0; hop < 6; hop++) {
                        URL u = new URL(currentUrl);
                        conn = (HttpURLConnection) u.openConnection();
                        conn.setInstanceFollowRedirects(false);
                        conn.setConnectTimeout(15000);
                        conn.setReadTimeout(30000);
                        conn.setRequestProperty("User-Agent", "NetMirror-Android");
                        int code = conn.getResponseCode();
                        if (code == 301 || code == 302 || code == 303 || code == 307 || code == 308) {
                            String loc = conn.getHeaderField("Location");
                            conn.disconnect();
                            conn = null;
                            if (loc == null || loc.isEmpty()) break;
                            currentUrl = new URL(u, loc).toString();
                            continue;
                        }
                        break;
                    }
                    if (conn == null || conn.getResponseCode() < 200 || conn.getResponseCode() >= 300) {
                        throw new RuntimeException("HTTP error");
                    }
                    final long total = conn.getContentLengthLong();
                    File baseDir = activity.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS);
                    if (baseDir == null) baseDir = activity.getCacheDir();
                    if (!baseDir.exists()) baseDir.mkdirs();

                    String safeTag = latestTag.replaceAll("[^A-Za-z0-9._-]", "_");
                    File tmpFile = new File(baseDir, "NetMirror_" + safeTag + ".apk.part");
                    final File finalFile = new File(baseDir, "NetMirror_" + safeTag + ".apk");
                    if (finalFile.exists()) finalFile.delete();

                    in = conn.getInputStream();
                    out = new FileOutputStream(tmpFile);
                    byte[] buf = new byte[16384];
                    long readSum = 0L;
                    long lastUiMs = 0L;
                    int n;
                    while ((n = in.read(buf)) != -1) {
                        out.write(buf, 0, n);
                        readSum += n;
                        long now = System.currentTimeMillis();
                        if (now - lastUiMs >= 150) {
                            lastUiMs = now;
                            final long cur = readSum;
                            activity.runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    if (total > 0) {
                                        int pct = (int) Math.min(100L, (cur * 100L) / total);
                                        progBar.setIndeterminate(false);
                                        progBar.setProgress(pct);
                                        progText.setText(String.format(Locale.US, "Downloading... %d%% (%.1f / %.1f MB)", pct, cur / 1048576.0, total / 1048576.0));
                                    } else {
                                        progBar.setIndeterminate(true);
                                        progText.setText(String.format(Locale.US, "Downloading... %.1f MB", cur / 1048576.0));
                                    }
                                }
                            });
                        }
                    }
                    out.flush();
                    out.close();
                    out = null;
                    if (!tmpFile.renameTo(finalFile)) {
                        throw new RuntimeException("Rename failed");
                    }
                    downloadedApkHolder[0] = finalFile;
                    activity.runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            downloading[0] = false;
                            progBar.setIndeterminate(false);
                            progBar.setProgress(100);
                            progText.setText("Download complete. Opening installer...");
                            updateBtn.setEnabled(true);
                            updateBtn.setText("Install");
                            installApkFile(activity, finalFile, apkUrl);
                        }
                    });
                } catch (Throwable err) {
                    activity.runOnUiThread(new Runnable() {
                        @Override
                        public void run() {
                            downloading[0] = false;
                            progBar.setIndeterminate(false);
                            progText.setText("In-app download failed. Opening in browser...");
                            updateBtn.setEnabled(true);
                            updateBtn.setText("Update");
                            openExternalUrl(activity, apkUrl);
                        }
                    });
                } finally {
                    try { if (in != null) in.close(); } catch (Throwable ignored) {}
                    try { if (out != null) out.close(); } catch (Throwable ignored) {}
                    try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
                }
            }
        }, "nm-apk-download");
        t.setDaemon(true);
        t.start();
    }

    private static void installApkFile(Activity activity, File apkFile, String fallbackUrl) {
        try {
            if (Build.VERSION.SDK_INT >= 26 && !activity.getPackageManager().canRequestPackageInstalls()) {
                Toast.makeText(activity, "Allow NetMirror to install updates, then tap Install", Toast.LENGTH_LONG).show();
                try {
                    Intent permIntent = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + activity.getPackageName()));
                    permIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    activity.startActivity(permIntent);
                    return;
                } catch (Throwable ignored) {}
            }
            Uri contentUri = b.h(activity, activity.getPackageName() + ".fileprovider", apkFile);
            Intent installIntent = new Intent(Intent.ACTION_VIEW);
            installIntent.setDataAndType(contentUri, "application/vnd.android.package-archive");
            installIntent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION | Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(installIntent);
        } catch (Throwable e) {
            if (fallbackUrl != null && !fallbackUrl.isEmpty()) {
                openExternalUrl(activity, fallbackUrl);
            } else {
                Toast.makeText(activity, "Unable to launch installer", Toast.LENGTH_SHORT).show();
            }
        }
    }

    private static void openExternalUrl(Activity activity, String url) {
        try {
            Intent i = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            activity.startActivity(i);
        } catch (Throwable e) {
            showToastOnUi(activity, "Failed to open update link");
        }
    }

    private static void showToastOnUi(final Activity activity, final String msg) {
        if (activity == null) return;
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    Toast.makeText(activity, msg, Toast.LENGTH_SHORT).show();
                } catch (Throwable ignored) {}
            }
        });
    }

    public static String fetchLatestReleaseJsonInternal(Context ctx) {
        JSONObject best = null;
        try {
            String apiResp = httpGetString(API_RELEASES, 10000);
            if (apiResp != null && apiResp.trim().startsWith("[")) {
                JSONArray arr = new JSONArray(apiResp);
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject item = arr.optJSONObject(i);
                    if (item == null || item.optBoolean("draft", false)) continue;
                    String tag = item.optString("tag_name", item.optString("name", "")).trim();
                    if (tag.isEmpty()) continue;

                    JSONArray assets = item.optJSONArray("assets");
                    JSONObject apkAsset = findApkAsset(assets);
                    if (apkAsset == null) continue;

                    if (best == null || compareSemver(tag, best.optString("tag_name", "")) > 0) {
                        JSONObject norm = new JSONObject();
                        norm.put("ok", true);
                        norm.put("tag_name", tag);
                        String relName = item.optString("name", "").trim();
                        norm.put("name", relName.isEmpty() ? ("NetMirror " + tag) : relName);
                        norm.put("body", item.optString("body", ""));
                        norm.put("html_url", item.optString("html_url", REPO_BASE + "/releases/tag/" + tag));
                        JSONArray outAssets = new JSONArray();
                        outAssets.put(apkAsset);
                        norm.put("assets", outAssets);
                        best = norm;
                    }
                }
            }
        } catch (Throwable ignored) {}

        if (best == null) {
            best = fetchViaAtomFallback();
        }

        if (best != null) {
            String outStr = best.toString();
            if (ctx != null) {
                try {
                    SharedPreferences sp = ctx.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
                    sp.edit()
                            .putString(KEY_LAST_JSON, outStr)
                            .putLong(KEY_LAST_TS, System.currentTimeMillis())
                            .apply();
                } catch (Throwable ignored) {}
            }
            return outStr;
        }
        return "{\"ok\":false,\"error\":\"No published releases found on GitHub.\"}";
    }

    private static JSONObject findApkAsset(JSONArray assets) {
        if (assets == null) return null;
        try {
            for (int i = 0; i < assets.length(); i++) {
                JSONObject a = assets.optJSONObject(i);
                if (a == null) continue;
                String name = a.optString("name", "");
                if (name.toLowerCase(Locale.US).endsWith(".apk")) {
                    JSONObject copy = new JSONObject();
                    copy.put("name", name);
                    copy.put("browser_download_url", a.optString("browser_download_url", ""));
                    copy.put("size", a.optLong("size", 0L));
                    return copy;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static JSONObject fetchViaAtomFallback() {
        try {
            String atom = httpGetString(REPO_BASE + "/releases.atom", 10000);
            if (atom == null) atom = "";
            Pattern entryPat = Pattern.compile("<entry>([\\s\\S]*?)</entry>");
            Matcher entryM = entryPat.matcher(atom);
            JSONObject best = null;
            int checked = 0;
            while (entryM.find() && checked < 8) {
                checked++;
                String entry = entryM.group(1);
                String tag = matchFirst(entry, "/releases/tag/([^\"<\\s]+)").trim();
                if (tag.isEmpty()) continue;
                String title = unescapeHtml(matchFirst(entry, "<title[^>]*>([\\s\\S]*?)</title>")).trim();
                String rawContent = unescapeHtml(matchFirst(entry, "<content[^>]*>([\\s\\S]*?)</content>"));
                String notes = cleanHtmlNotes(rawContent);

                String apkPath = "";
                try {
                    String exp = httpGetString(REPO_BASE + "/releases/expanded_assets/" + tag, 8000);
                    apkPath = matchFirst(exp, "href=\"(/smartworldarafath/Netmirror/releases/download/[^\"]+\\.apk)\"");
                } catch (Throwable ignored) {}
                if (apkPath.isEmpty()) {
                    // Check if expanded assets had only .ipa (skip iOS-only release)
                    try {
                        String exp2 = httpGetString(REPO_BASE + "/releases/expanded_assets/" + tag, 8000);
                        if (exp2 != null && exp2.contains(".ipa") && !exp2.contains(".apk")) {
                            continue;
                        }
                    } catch (Throwable ignored) {}
                }

                String dlUrl = apkPath.isEmpty() ? (REPO_BASE + "/releases/download/" + tag + "/NetMirror_" + tag + ".apk") : ("https://github.com" + apkPath);
                String assetName = "NetMirror_" + tag + ".apk";
                int slash = dlUrl.lastIndexOf('/');
                if (slash >= 0 && slash < dlUrl.length() - 1) assetName = dlUrl.substring(slash + 1);

                if (best == null || compareSemver(tag, best.optString("tag_name", "")) > 0) {
                    JSONObject asset = new JSONObject();
                    asset.put("name", assetName);
                    asset.put("browser_download_url", dlUrl);
                    asset.put("size", 0L);
                    JSONArray arr = new JSONArray();
                    arr.put(asset);
                    JSONObject obj = new JSONObject();
                    obj.put("ok", true);
                    obj.put("tag_name", tag);
                    obj.put("name", title.isEmpty() ? ("NetMirror " + tag) : title);
                    obj.put("body", notes.isEmpty() ? ("Release " + tag + " available on GitHub.") : notes);
                    obj.put("html_url", REPO_BASE + "/releases/tag/" + tag);
                    obj.put("assets", arr);
                    best = obj;
                }
            }
            if (best != null) return best;

            // Final fallback: /releases/latest redirect
            URL latestUrl = new URL(REPO_BASE + "/releases/latest");
            HttpURLConnection conn = (HttpURLConnection) latestUrl.openConnection();
            conn.setInstanceFollowRedirects(false);
            conn.setConnectTimeout(10000);
            conn.setReadTimeout(10000);
            conn.setRequestProperty("User-Agent", "NetMirror-Android");
            conn.getResponseCode();
            String loc = conn.getHeaderField("Location");
            conn.disconnect();
            if (loc != null && loc.contains("/releases/tag/")) {
                String tag = loc.substring(loc.lastIndexOf("/releases/tag/") + 14).trim();
                int q = tag.indexOf('?');
                if (q >= 0) tag = tag.substring(0, q);
                if (!tag.isEmpty()) {
                    String dlUrl = REPO_BASE + "/releases/download/" + tag + "/NetMirror_" + tag + ".apk";
                    JSONObject asset = new JSONObject();
                    asset.put("name", "NetMirror_" + tag + ".apk");
                    asset.put("browser_download_url", dlUrl);
                    asset.put("size", 0L);
                    JSONArray arr = new JSONArray();
                    arr.put(asset);
                    JSONObject obj = new JSONObject();
                    obj.put("ok", true);
                    obj.put("tag_name", tag);
                    obj.put("name", "NetMirror " + tag);
                    obj.put("body", "Release " + tag + " available on GitHub.");
                    obj.put("html_url", REPO_BASE + "/releases/tag/" + tag);
                    obj.put("assets", arr);
                    return obj;
                }
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static String extractApkDownloadUrl(JSONObject rel, String tag) {
        try {
            JSONArray assets = rel.optJSONArray("assets");
            JSONObject a = findApkAsset(assets);
            if (a != null) {
                String u = a.optString("browser_download_url", "");
                if (!u.isEmpty()) return u;
            }
        } catch (Throwable ignored) {}
        String html = rel.optString("html_url", "");
        return html.isEmpty() ? (REPO_BASE + "/releases/tag/" + tag) : html;
    }

    private static long extractApkSize(JSONObject rel) {
        try {
            JSONObject a = findApkAsset(rel.optJSONArray("assets"));
            if (a != null) return a.optLong("size", 0L);
        } catch (Throwable ignored) {}
        return 0L;
    }

    private static String extractTagFromUrl(String url) {
        Matcher m = Pattern.compile("/releases/download/([^/]+)/").matcher(url);
        return m.find() ? m.group(1) : "";
    }

    public static String getInstalledVersion(Context ctx) {
        if (ctx != null) {
            try {
                PackageInfo pi = ctx.getPackageManager().getPackageInfo(ctx.getPackageName(), 0);
                if (pi != null && pi.versionName != null && !pi.versionName.trim().isEmpty()) {
                    return pi.versionName.trim();
                }
            } catch (Throwable ignored) {}
        }
        return "3.6.8";
    }

    public static int compareSemver(String a, String b) {
        int[] pa = parseSemver(a);
        int[] pb = parseSemver(b);
        for (int i = 0; i < pa.length; i++) {
            if (pa[i] > pb[i]) return 1;
            if (pa[i] < pb[i]) return -1;
        }
        return 0;
    }

    private static int[] parseSemver(String raw) {
        // [major, minor, patch, stableFlag(1=stable,0=pre), preRank, preNum]
        int[] res = new int[]{0, 0, 0, 1, 99, 0};
        if (raw == null) return res;
        String s = raw.trim().replaceFirst("^[vV]", "");
        Matcher m = Pattern.compile("(\\d+)\\.(\\d+)(?:\\.(\\d+))?").matcher(s);
        if (!m.find()) return res;
        res[0] = Integer.parseInt(m.group(1));
        res[1] = Integer.parseInt(m.group(2));
        res[2] = m.group(3) != null ? Integer.parseInt(m.group(3)) : 0;
        String rest = s.substring(m.end()).toLowerCase(Locale.US);
        if (rest.contains("alpha") || rest.contains("beta") || rest.contains("rc") || rest.contains("pre")) {
            res[3] = 0;
            if (rest.contains("alpha")) res[4] = 1;
            else if (rest.contains("beta")) res[4] = 2;
            else if (rest.contains("rc")) res[4] = 3;
            else res[4] = 0;
            Matcher pm = Pattern.compile("(?:alpha|beta|rc|pre)[.\\s_-]*(\\d+)").matcher(rest);
            if (pm.find()) res[5] = Integer.parseInt(pm.group(1));
        }
        return res;
    }

    private static String httpGetString(String urlStr, int timeoutMs) {
        HttpURLConnection conn = null;
        InputStream in = null;
        try {
            URL u = new URL(urlStr);
            conn = (HttpURLConnection) u.openConnection();
            conn.setInstanceFollowRedirects(true);
            conn.setConnectTimeout(timeoutMs);
            conn.setReadTimeout(timeoutMs);
            conn.setRequestProperty("User-Agent", "NetMirror-Android/3.6.8");
            conn.setRequestProperty("Accept", "application/vnd.github+json, application/atom+xml, text/html, */*");
            int code = conn.getResponseCode();
            if (code < 200 || code >= 300) return "";
            in = conn.getInputStream();
            ByteArrayOutputStream bos = new ByteArrayOutputStream();
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) != -1) {
                bos.write(buf, 0, n);
            }
            return bos.toString("UTF-8");
        } catch (Throwable ignored) {
            return "";
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
            try { if (conn != null) conn.disconnect(); } catch (Throwable ignored) {}
        }
    }

    private static String matchFirst(String text, String regex) {
        if (text == null) return "";
        Matcher m = Pattern.compile(regex).matcher(text);
        return m.find() ? m.group(1) : "";
    }

    private static String unescapeHtml(String s) {
        if (s == null) return "";
        return s.replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&quot;", "\"")
                .replace("&#39;", "'")
                .replace("&apos;", "'");
    }

    private static String cleanHtmlNotes(String raw) {
        if (raw == null || raw.isEmpty()) return "";
        String s = raw.replaceAll("(?i)<li[^>]*>", "\n- ")
                .replaceAll("(?i)</?(h[1-6]|p|div|ul|ol|tr|br\\s*/?)>", "\n")
                .replaceAll("<[^>]+>", "");
        s = unescapeHtml(s).replaceAll("\n{3,}", "\n\n").trim();
        return s;
    }
}
