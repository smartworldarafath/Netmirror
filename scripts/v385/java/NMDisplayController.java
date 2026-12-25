package com.reactnativecommunity.webview;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.util.DisplayMetrics;
import android.view.Display;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.WindowManager;
import android.webkit.CookieManager;
import android.webkit.JavascriptInterface;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.FrameLayout;

import java.lang.ref.WeakReference;
import java.lang.reflect.Method;

public class NMDisplayController {
    private static final String PREFS_NAME = "NetMirrorSettings";
    private static final String KEY_REFRESH_RATE = "display_refresh_rate";
    private static final String KEY_ASSISTIVE_SBUTTON = "assistive_s_button";
    private static final int DEFAULT_REFRESH_RATE = 90;
    private static final long IDLE_DROP_DELAY_MS = 1500L;

    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private static volatile int sPreferredRate = DEFAULT_REFRESH_RATE;
    private static volatile int sMaxHz = 60;
    private static volatile int sMaxModeId = 0;
    private static volatile int sMinHz = 60;
    private static volatile int sMinModeId = 0;
    private static volatile int sCurrentAppliedHz = -1;
    private static volatile boolean sVideoPlaybackActive = false;
    private static Runnable sIdleRunnable = null;
    private static WeakReference<Activity> sActivityRef = null;
    private static WeakReference<WebView> sWebViewRef = null;
    private static WeakReference<View> sFloatingBtnRef = null;
    private static WeakReference<WebView> sIntroWebViewRef = null;
    private static volatile boolean sIntroShownThisProcess = false;
    private static Runnable sIntroTimeoutRunnable = null;
    private static volatile boolean sAssistiveListenerAttached = false;
    private static ViewTreeObserver.OnGlobalLayoutListener sAssistiveLayoutListener = null;
    private static volatile long sLastAssistiveSyncMs = 0L;

    public static void probeDisplayModes(Activity activity) {
        if (activity == null) return;
        try {
            WindowManager wm = activity.getWindowManager();
            if (wm == null) return;
            Display display = wm.getDefaultDisplay();
            if (display == null) return;

            int maxHz = 60;
            int maxModeId = 0;
            int minHz = 60;
            int minModeId = 0;

            if (Build.VERSION.SDK_INT >= 23) {
                Display.Mode active = display.getMode();
                Display.Mode[] modes = display.getSupportedModes();
                if (modes != null && modes.length > 0) {
                    int activeW = active != null ? active.getPhysicalWidth() : 0;
                    int activeH = active != null ? active.getPhysicalHeight() : 0;

                    boolean foundMatchingRes = false;
                    for (Display.Mode m : modes) {
                        if (activeW > 0 && activeH > 0 &&
                                (m.getPhysicalWidth() != activeW || m.getPhysicalHeight() != activeH)) {
                            continue;
                        }
                        foundMatchingRes = true;
                        break;
                    }

                    int bestMax = 0;
                    int bestMaxId = 0;
                    int bestMin = Integer.MAX_VALUE;
                    int bestMinId = 0;

                    for (Display.Mode m : modes) {
                        if (foundMatchingRes && activeW > 0 && activeH > 0 &&
                                (m.getPhysicalWidth() != activeW || m.getPhysicalHeight() != activeH)) {
                            continue;
                        }
                        int hz = Math.round(m.getRefreshRate());
                        if (hz <= 0) continue;
                        if (hz > bestMax) {
                            bestMax = hz;
                            bestMaxId = m.getModeId();
                        }
                        if (hz < bestMin) {
                            bestMin = hz;
                            bestMinId = m.getModeId();
                        }
                    }

                    // Detect lower LTPO / alternative refresh rates (e.g. 48, 30, 24, 10, 1) on API 31+
                    int altMinHz = bestMin;
                    try {
                        Method altMethod = Display.Mode.class.getMethod("getAlternativeRefreshRates");
                        for (Display.Mode m : modes) {
                            if (foundMatchingRes && activeW > 0 && activeH > 0 &&
                                    (m.getPhysicalWidth() != activeW || m.getPhysicalHeight() != activeH)) {
                                continue;
                            }
                            Object res = altMethod.invoke(m);
                            if (res instanceof float[]) {
                                float[] alts = (float[]) res;
                                for (float f : alts) {
                                    int ahz = Math.round(f);
                                    if (ahz >= 1 && ahz < altMinHz) {
                                        altMinHz = ahz;
                                    }
                                }
                            }
                        }
                    } catch (Throwable ignored) {}

                    if (bestMax > 0) {
                        maxHz = bestMax;
                        maxModeId = bestMaxId;
                    }
                    if (altMinHz < Integer.MAX_VALUE && altMinHz >= 1) {
                        if (altMinHz < bestMin) {
                            // Lower rate via alternativeRefreshRates: use preferredRefreshRate with modeId=0
                            minHz = altMinHz;
                            minModeId = 0;
                        } else {
                            minHz = bestMin;
                            minModeId = bestMinId;
                        }
                    }
                }
            }

            sMaxHz = maxHz;
            sMaxModeId = maxModeId;
            sMinHz = minHz;
            sMinModeId = minModeId;
        } catch (Throwable ignored) {}
    }

    public static int findModeIdForRate(Activity activity, int targetHz) {
        if (activity == null || Build.VERSION.SDK_INT < 23 || targetHz <= 0) return 0;
        try {
            WindowManager wm = activity.getWindowManager();
            if (wm == null) return 0;
            Display display = wm.getDefaultDisplay();
            if (display == null) return 0;

            Display.Mode active = display.getMode();
            Display.Mode[] modes = display.getSupportedModes();
            if (modes == null || modes.length == 0) return 0;

            int activeW = active != null ? active.getPhysicalWidth() : 0;
            int activeH = active != null ? active.getPhysicalHeight() : 0;
            boolean foundMatchingRes = false;
            if (activeW > 0 && activeH > 0) {
                for (Display.Mode m : modes) {
                    if (m.getPhysicalWidth() == activeW && m.getPhysicalHeight() == activeH) {
                        foundMatchingRes = true;
                        break;
                    }
                }
            }

            int bestDiff = Integer.MAX_VALUE;
            int bestModeId = 0;
            for (Display.Mode m : modes) {
                if (foundMatchingRes &&
                        (m.getPhysicalWidth() != activeW || m.getPhysicalHeight() != activeH)) {
                    continue;
                }
                int hz = Math.round(m.getRefreshRate());
                int diff = Math.abs(hz - targetHz);
                if (diff <= 2 && diff < bestDiff) {
                    bestDiff = diff;
                    bestModeId = m.getModeId();
                }
            }
            return bestModeId;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    public static void applyRefreshRateNow(final Activity activity, final int targetHz, final int modeId) {
        if (activity == null) return;
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    Window w = activity.getWindow();
                    if (w == null) return;
                    WindowManager.LayoutParams lp = w.getAttributes();
                    if (lp == null) return;
                    if (Build.VERSION.SDK_INT >= 23) {
                        lp.preferredDisplayModeId = modeId;
                    }
                    if (Build.VERSION.SDK_INT >= 26) {
                        lp.preferredRefreshRate = targetHz > 0 ? (float) targetHz : 0f;
                    }
                    w.setAttributes(lp);
                    sCurrentAppliedHz = targetHz;
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void applyInitialRefreshRate(final Activity activity) {
        if (activity == null) return;
        sActivityRef = new WeakReference<>(activity);
        sAssistiveListenerAttached = false;
        probeDisplayModes(activity);
        try { NMSettingsStore.load(activity); } catch (Throwable ignored) {}
        try {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            int saved;
            if (!prefs.getBoolean("nm_v375_hz_migrated", false)) {
                int m90 = findModeIdForRate(activity, DEFAULT_REFRESH_RATE);
                saved = (m90 != 0) ? DEFAULT_REFRESH_RATE : prefs.getInt(KEY_REFRESH_RATE, DEFAULT_REFRESH_RATE);
                prefs.edit().putInt(KEY_REFRESH_RATE, saved).putBoolean("nm_v375_hz_migrated", true).apply();
            } else {
                saved = prefs.getInt(KEY_REFRESH_RATE, DEFAULT_REFRESH_RATE);
            }
            sPreferredRate = saved;
            if (saved == 0) {
                applyRefreshRateNow(activity, sMinHz, sMinModeId);
            } else {
                int modeId = findModeIdForRate(activity, saved);
                if (modeId != 0) {
                    applyRefreshRateNow(activity, saved, modeId);
                } else {
                    applyRefreshRateNow(activity, sMinHz, sMinModeId);
                }
            }
        } catch (Throwable ignored) {}

        try {
            installAssistiveObserver(activity);
            syncAssistiveButton(activity);
            sHandler.postDelayed(new Runnable() {
                @Override
                public void run() { syncAssistiveButton(activity); }
            }, 500L);
            sHandler.postDelayed(new Runnable() {
                @Override
                public void run() { syncAssistiveButton(activity); }
            }, 1500L);
            sHandler.postDelayed(new Runnable() {
                @Override
                public void run() { syncAssistiveButton(activity); }
            }, 3000L);
        } catch (Throwable ignored) {}

        try {
            showIntroOverlay(activity);
        } catch (Throwable ignored) {}
    }

    public static boolean setUserRefreshRate(final Activity activity, final int rate) {
        if (activity == null) return false;
        sActivityRef = new WeakReference<>(activity);
        probeDisplayModes(activity);
        try {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            if (rate == 0) {
                if (sIdleRunnable != null) {
                    sHandler.removeCallbacks(sIdleRunnable);
                }
                prefs.edit().putInt(KEY_REFRESH_RATE, 0).apply();
                sPreferredRate = 0;
                applyRefreshRateNow(activity, sMaxHz, sMaxModeId);
                scheduleIdleDrop(activity);
                return true;
            }

            int modeId = findModeIdForRate(activity, rate);
            if (modeId == 0 && rate > 60) {
                return false;
            }
            if (sIdleRunnable != null) {
                sHandler.removeCallbacks(sIdleRunnable);
            }
            prefs.edit().putInt(KEY_REFRESH_RATE, rate).apply();
            sPreferredRate = rate;
            applyRefreshRateNow(activity, rate, modeId);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static int getPreferredRefreshRate(Activity activity) {
        if (activity == null) return sPreferredRate;
        try {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            int val = prefs.getInt(KEY_REFRESH_RATE, DEFAULT_REFRESH_RATE);
            sPreferredRate = val;
            return val;
        } catch (Throwable ignored) {
            return sPreferredRate;
        }
    }

    private static void scheduleIdleDrop(final Activity activity) {
        if (sIdleRunnable == null) {
            sIdleRunnable = new Runnable() {
                @Override
                public void run() {
                    Activity act = sActivityRef != null ? sActivityRef.get() : activity;
                    if (sPreferredRate == 0 && !sVideoPlaybackActive && act != null && !act.isFinishing()) {
                        applyRefreshRateNow(act, sMinHz, sMinModeId);
                    }
                }
            };
        } else {
            sHandler.removeCallbacks(sIdleRunnable);
        }
        sHandler.postDelayed(sIdleRunnable, IDLE_DROP_DELAY_MS);
    }

    public static void setVideoPlaybackActive(final Activity activity, final boolean active) {
        sVideoPlaybackActive = active;
        final Activity act = activity != null ? activity : (sActivityRef != null ? sActivityRef.get() : null);
        if (act == null || act.isFinishing()) return;
        try {
            if (sIdleRunnable != null) {
                sHandler.removeCallbacks(sIdleRunnable);
            }
            if (active) {
                // Drop to 60Hz during active video playback to reduce display/GPU power & heat
                int mode60 = findModeIdForRate(act, 60);
                if (mode60 != 0) {
                    applyRefreshRateNow(act, 60, mode60);
                } else {
                    applyRefreshRateNow(act, sMinHz, sMinModeId);
                }
            } else {
                // Restore user's preferred refresh rate when leaving player
                if (sPreferredRate == 0) {
                    applyRefreshRateNow(act, sMinHz, sMinModeId);
                } else {
                    int modeId = findModeIdForRate(act, sPreferredRate);
                    if (modeId != 0) {
                        applyRefreshRateNow(act, sPreferredRate, modeId);
                    } else {
                        applyRefreshRateNow(act, sMinHz, sMinModeId);
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    public static void onUserTouch(Activity activity, MotionEvent event) {
        if (activity == null || event == null) return;
        if (sPreferredRate != 0 || sVideoPlaybackActive) return;
        try {
            int action = event.getActionMasked();
            if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                if (sIdleRunnable != null) {
                    sHandler.removeCallbacks(sIdleRunnable);
                }
                if (sCurrentAppliedHz != sMaxHz) {
                    applyRefreshRateNow(activity, sMaxHz, sMaxModeId);
                }
            } else if (action == MotionEvent.ACTION_MOVE) {
                if (sCurrentAppliedHz != sMaxHz) {
                    applyRefreshRateNow(activity, sMaxHz, sMaxModeId);
                }
            } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                scheduleIdleDrop(activity);
            }
        } catch (Throwable ignored) {}
    }

    public static void registerWebView(WebView webView) {
        if (webView != null) {
            sWebViewRef = new WeakReference<>(webView);
            try {
                Context ctx = webView.getContext();
                NMSettingsStore.UiState st = NMSettingsStore.load(ctx);
                boolean isLight = !st.followSystem && "light".equals(st.theme);
                int bgColor = isLight ? 0xFFF4F5F7 : (st.amoled ? 0xFF000000 : 0xFF121214);
                webView.setBackgroundColor(bgColor);
            } catch (Throwable ignored) {}
        }
    }

    public static WebView getWebView() {
        return sWebViewRef != null ? sWebViewRef.get() : null;
    }

    public static Activity getActivity() {
        return sActivityRef != null ? sActivityRef.get() : null;
    }

    public static void onAppPause(Activity activity) {
        try {
            CookieManager cm = CookieManager.getInstance();
            if (cm != null) cm.flush();
        } catch (Throwable ignored) {}
        try {
            if (sIdleRunnable != null) {
                sHandler.removeCallbacks(sIdleRunnable);
            }
        } catch (Throwable ignored) {}
        try {
            WebView wv = sWebViewRef != null ? sWebViewRef.get() : null;
            if (wv != null) {
                try {
                    wv.evaluateJavascript("try{document.querySelectorAll('video,audio').forEach(function(m){m.pause();});}catch(e){}", null);
                } catch (Throwable ignored) {}
                wv.onPause();
                wv.pauseTimers();
            }
        } catch (Throwable ignored) {}
    }

    public static void onAppResume(Activity activity) {
        if (activity != null) {
            sActivityRef = new WeakReference<>(activity);
        }
        try {
            WebView wv = sWebViewRef != null ? sWebViewRef.get() : null;
            if (wv != null) {
                wv.onResume();
                wv.resumeTimers();
            }
        } catch (Throwable ignored) {}
        try {
            if (activity != null) {
                probeDisplayModes(activity);
                if (sPreferredRate == 0) {
                    applyRefreshRateNow(activity, sMinHz, sMinModeId);
                } else {
                    int modeId = findModeIdForRate(activity, sPreferredRate);
                    if (modeId != 0) {
                        applyRefreshRateNow(activity, sPreferredRate, modeId);
                    } else {
                        applyRefreshRateNow(activity, sMinHz, sMinModeId);
                    }
                }
                syncAssistiveButton(activity);
            }
        } catch (Throwable ignored) {}
    }

    public static void onAppStop(Activity activity) {
        try {
            if (sIdleRunnable != null) {
                sHandler.removeCallbacks(sIdleRunnable);
            }
            CookieManager cm = CookieManager.getInstance();
            if (cm != null) cm.flush();
        } catch (Throwable ignored) {}
        try {
            WebView wv = sWebViewRef != null ? sWebViewRef.get() : null;
            if (wv != null) {
                wv.onPause();
                wv.pauseTimers();
            }
        } catch (Throwable ignored) {}
    }

    public static void onAppDestroy(Activity activity) {
        try {
            NMSettingsController.closeIfOpen();
        } catch (Throwable ignored) {}
        try {
            CookieManager cm = CookieManager.getInstance();
            if (cm != null) cm.flush();
        } catch (Throwable ignored) {}
        try {
            sHandler.removeCallbacksAndMessages(null);
            sIdleRunnable = null;
            sIntroTimeoutRunnable = null;
        } catch (Throwable ignored) {}
        try {
            WebView introWv = sIntroWebViewRef != null ? sIntroWebViewRef.get() : null;
            if (introWv != null) {
                try {
                    android.view.ViewParent p = introWv.getParent();
                    if (p instanceof ViewGroup) {
                        ((ViewGroup) p).removeView(introWv);
                    }
                } catch (Throwable ignored) {}
                try { introWv.stopLoading(); } catch (Throwable ignored) {}
                try { introWv.destroy(); } catch (Throwable ignored) {}
            }
            sIntroWebViewRef = null;
        } catch (Throwable ignored) {}
        try {
            boolean finishing = activity == null || activity.isFinishing();
            if (finishing) {
                WebView wv = sWebViewRef != null ? sWebViewRef.get() : null;
                if (wv != null) {
                    try { wv.stopLoading(); } catch (Throwable ignored) {}
                    try { wv.onPause(); } catch (Throwable ignored) {}
                    try { wv.pauseTimers(); } catch (Throwable ignored) {}
                    try { wv.destroy(); } catch (Throwable ignored) {}
                }
                sWebViewRef = null;
                sHandler.postDelayed(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            Process.killProcess(Process.myPid());
                        } catch (Throwable ignored) {}
                    }
                }, 150L);
            }
        } catch (Throwable ignored) {}
    }

    public static boolean isAssistiveButtonEnabled(Context context) {
        if (context == null) return false;
        try {
            SharedPreferences prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            return prefs.getBoolean(KEY_ASSISTIVE_SBUTTON, false);
        } catch (Throwable ignored) {
            return false;
        }
    }

    public static void setAssistiveButtonEnabled(final Activity activity, final boolean enabled) {
        if (activity == null) return;
        try {
            SharedPreferences prefs = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            prefs.edit().putBoolean(KEY_ASSISTIVE_SBUTTON, enabled).apply();
        } catch (Throwable ignored) {}
        syncAssistiveButton(activity);
    }

    private static void applyAssistiveState(View v, boolean enabled) {
        if (v == null) return;
        v.setVisibility(enabled ? View.VISIBLE : View.GONE);
        v.setAlpha(enabled ? 1.0f : 0.0f);
        v.setTranslationX(enabled ? 0.0f : 9999.0f);
        v.setEnabled(enabled);
    }

    public static void syncAssistiveButton(final Activity activity) {
        if (activity == null) return;
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    boolean enabled = isAssistiveButtonEnabled(activity);
                    View cached = sFloatingBtnRef != null ? sFloatingBtnRef.get() : null;
                    if (cached != null) {
                        boolean attached = cached.getParent() != null &&
                                (Build.VERSION.SDK_INT < 19 || cached.isAttachedToWindow());
                        if (attached) {
                            applyAssistiveState(cached, enabled);
                            detachAssistiveObserver(activity);
                            return;
                        } else {
                            sFloatingBtnRef = null;
                        }
                    }

                    Window w = activity.getWindow();
                    if (w == null) return;
                    View decor = w.getDecorView();
                    if (decor == null) return;

                    DisplayMetrics dm = activity.getResources().getDisplayMetrics();
                    float density = dm != null && dm.density > 0 ? dm.density : 2.5f;
                    int screenW = dm != null ? dm.widthPixels : decor.getWidth();
                    int screenH = dm != null ? dm.heightPixels : decor.getHeight();
                    if (screenW <= 0) screenW = decor.getWidth();
                    if (screenH <= 0) screenH = decor.getHeight();

                    int minPx = Math.round(36f * density);
                    int maxPx = Math.round(88f * density);
                    int tolPx = Math.round(14f * density);

                    applyAssistiveRecursive(decor, enabled, minPx, maxPx, tolPx, screenW, screenH);
                } catch (Throwable ignored) {}
            }
        });
    }

    private static void applyAssistiveRecursive(View v, boolean enabled, int minPx, int maxPx, int tolPx, int screenW, int screenH) {
        if (v == null || v instanceof WebView) return;
        if (v instanceof ViewGroup) {
            String clsName = v.getClass().getName();
            ViewGroup vg = (ViewGroup) v;
            if (!clsName.startsWith("android.") &&
                    !clsName.startsWith("androidx.") &&
                    !clsName.contains("webview") &&
                    vg.getChildCount() <= 4) {
                int w = v.getWidth();
                int h = v.getHeight();
                if (w >= minPx && w <= maxPx && h >= minPx && h <= maxPx && Math.abs(w - h) <= tolPx) {
                    int[] loc = new int[2];
                    v.getLocationOnScreen(loc);
                    if (screenW > 0 && screenH > 0 &&
                            loc[0] > (screenW * 0.65f) && loc[1] > (screenH * 0.55f)) {
                        sFloatingBtnRef = new WeakReference<>(v);
                        applyAssistiveState(v, enabled);
                        return;
                    }
                }
            }
            int count = vg.getChildCount();
            for (int i = 0; i < count; i++) {
                applyAssistiveRecursive(vg.getChildAt(i), enabled, minPx, maxPx, tolPx, screenW, screenH);
            }
        }
    }

    private static final class NMIntroBridge {
        private final WeakReference<Activity> activityRef;
        private final WeakReference<WebView> overlayRef;

        NMIntroBridge(Activity activity, WebView overlay) {
            this.activityRef = new WeakReference<>(activity);
            this.overlayRef = new WeakReference<>(overlay);
        }

        @JavascriptInterface
        public void onFinish() {
            dismissIntroOverlay(activityRef.get(), overlayRef.get());
        }
    }

    public static void showIntroOverlay(final Activity activity) {
        if (activity == null || sIntroShownThisProcess) return;
        sIntroShownThisProcess = true;
        activity.runOnUiThread(new Runnable() {
            @Override
            public void run() {
                try {
                    if (activity.isFinishing()) return;
                    ViewGroup container = (ViewGroup) activity.findViewById(android.R.id.content);
                    if (container == null && activity.getWindow() != null) {
                        View decor = activity.getWindow().getDecorView();
                        if (decor instanceof ViewGroup) {
                            container = (ViewGroup) decor;
                        }
                    }
                    if (container == null) return;

                    final WebView wv = new WebView(activity);
                    wv.setBackgroundColor(0xFF000000);
                    wv.setLayoutParams(new FrameLayout.LayoutParams(
                            FrameLayout.LayoutParams.MATCH_PARENT,
                            FrameLayout.LayoutParams.MATCH_PARENT));
                    if (Build.VERSION.SDK_INT >= 21) {
                        wv.setElevation(9999f);
                        wv.setZ(9999f);
                    }

                    WebSettings ws = wv.getSettings();
                    ws.setJavaScriptEnabled(true);
                    ws.setDomStorageEnabled(true);
                    ws.setAllowFileAccess(true);
                    if (Build.VERSION.SDK_INT >= 17) {
                        ws.setMediaPlaybackRequiresUserGesture(false);
                    }

                    wv.setWebViewClient(new WebViewClient());
                    wv.addJavascriptInterface(new NMIntroBridge(activity, wv), "NMIntro");

                    sIntroWebViewRef = new WeakReference<>(wv);
                    container.addView(wv);
                    wv.bringToFront();
                    wv.loadUrl("file:///android_asset/nm_intro.html");

                    sIntroTimeoutRunnable = new Runnable() {
                        @Override
                        public void run() {
                            dismissIntroOverlay(activity, wv);
                        }
                    };
                    sHandler.postDelayed(sIntroTimeoutRunnable, 5800L);
                } catch (Throwable ignored) {}
            }
        });
    }

    public static void dismissIntroOverlay(final Activity activity, final WebView targetOverlay) {
        if (targetOverlay == null) return;
        Runnable action = new Runnable() {
            @Override
            public void run() {
                try {
                    if (sIntroTimeoutRunnable != null) {
                        sHandler.removeCallbacks(sIntroTimeoutRunnable);
                        sIntroTimeoutRunnable = null;
                    }
                } catch (Throwable ignored) {}
                try {
                    if (sIntroWebViewRef != null && sIntroWebViewRef.get() == targetOverlay) {
                        sIntroWebViewRef = null;
                    }
                    if (targetOverlay.getTag() != null) return;
                    targetOverlay.setTag("dismissing");
                    targetOverlay.animate()
                            .alpha(0.0f)
                            .setDuration(300L)
                            .withEndAction(new Runnable() {
                                @Override
                                public void run() {
                                    try {
                                        android.view.ViewParent p = targetOverlay.getParent();
                                        if (p instanceof ViewGroup) {
                                            ((ViewGroup) p).removeView(targetOverlay);
                                        }
                                    } catch (Throwable ignored) {}
                                    try { targetOverlay.stopLoading(); } catch (Throwable ignored) {}
                                    try { targetOverlay.destroy(); } catch (Throwable ignored) {}
                                }
                            })
                            .start();
                } catch (Throwable ignored) {
                    try {
                        android.view.ViewParent p = targetOverlay.getParent();
                        if (p instanceof ViewGroup) {
                            ((ViewGroup) p).removeView(targetOverlay);
                        }
                        targetOverlay.destroy();
                    } catch (Throwable ignored2) {}
                }
            }
        };
        if (activity != null) {
            activity.runOnUiThread(action);
        } else {
            sHandler.post(action);
        }
    }

    public static void detachAssistiveObserver(Activity activity) {
        if (!sAssistiveListenerAttached || sAssistiveLayoutListener == null) return;
        try {
            if (activity != null && activity.getWindow() != null) {
                View decor = activity.getWindow().getDecorView();
                if (decor != null) {
                    ViewTreeObserver vto = decor.getViewTreeObserver();
                    if (vto != null && vto.isAlive()) {
                        vto.removeOnGlobalLayoutListener(sAssistiveLayoutListener);
                    }
                }
            }
        } catch (Throwable ignored) {}
        sAssistiveListenerAttached = false;
        sAssistiveLayoutListener = null;
    }

    public static void installAssistiveObserver(final Activity activity) {
        if (activity == null || sAssistiveListenerAttached) return;
        try {
            Window w = activity.getWindow();
            if (w == null) return;
            final View decor = w.getDecorView();
            if (decor == null) return;
            ViewTreeObserver vto = decor.getViewTreeObserver();
            if (vto != null && vto.isAlive()) {
                sAssistiveListenerAttached = true;
                sAssistiveLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
                    @Override
                    public void onGlobalLayout() {
                        long now = System.currentTimeMillis();
                        if (now - sLastAssistiveSyncMs < 400L) return;
                        sLastAssistiveSyncMs = now;
                        syncAssistiveButton(activity);
                    }
                };
                vto.addOnGlobalLayoutListener(sAssistiveLayoutListener);
            }
        } catch (Throwable ignored) {}
    }
}
