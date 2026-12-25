package com.reactnativecommunity.webview;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.PathInterpolator;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.ref.WeakReference;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Pure native Android Settings controller rendered directly inside MainActivity's
 * window hierarchy with hardware-layered vsync transitions (60/90/120Hz) matching all
 * 19 NetMirror UI design screens.
 */
public final class NMSettingsController implements NMSettingsMediaPages.Host {
    private static final int RIGHT_NONE = 0;
    private static final int RIGHT_SEARCH_MENU = 1;
    private static final int RIGHT_MENU_ONLY = 2;
    private static final int RIGHT_DOTS_H = 3;
    private static final int RIGHT_INFO_MENU = 4;
    public static volatile boolean sIsTvMode = false;

    private static final long NAV_DUR_MS = 320L;
    private static final Interpolator NAV_EASE = Build.VERSION.SDK_INT >= 21
        ? new PathInterpolator(0.22f, 1.0f, 0.36f, 1.0f)
        : new DecelerateInterpolator(2.2f);

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static NMSettingsController sInstance;

    private final WeakReference<Activity> activityRef;
    private FrameLayout rootOverlay;
    private FrameLayout pageContainer;
    private FrameLayout dropdownOverlay;
    private LinearLayout activeDropdownBox;

    private final List<String> pageIds = new ArrayList<>();
    private final List<View> pageViews = new ArrayList<>();
    private final List<Runnable> onPageResumeHooks = new ArrayList<>();

    private NMSettingsStore.UiState uiState;
    private NMSettingsWidgets.ThemePalette pal;
    private int topInsetPx = 0;
    private boolean isShowing = false;
    private boolean isAnimatingClose = false;

    private NMSettingsController(Activity act) {
        this.activityRef = new WeakReference<>(act);
        this.uiState = NMSettingsStore.load(act);
        this.pal = resolvePalette(act, uiState);
        this.topInsetPx = resolveTopInset(act);
    }

    public static synchronized void open(final Activity act) {
        open(act, null);
    }

    public static synchronized void open(final Activity act, final String initialSubpage) {
        if (act == null || act.isFinishing()) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (sInstance == null || sInstance.activityRef.get() != act) {
                    if (sInstance != null) sInstance.detachImmediate();
                    sInstance = new NMSettingsController(act);
                }
                sInstance.showInternal(initialSubpage);
            }
        });
    }

    public static boolean isOpen() {
        return sInstance != null && sInstance.isShowing && !sInstance.isAnimatingClose;
    }

    public static boolean handleBackIfOpen() {
        if (!isOpen()) return false;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (sInstance != null) sInstance.handleBackInternal();
            }
        });
        return true;
    }

    public static void closeIfOpen() {
        if (sInstance == null || !sInstance.isShowing) return;
        MAIN.post(new Runnable() {
            @Override
            public void run() {
                if (sInstance != null) sInstance.closeAll();
            }
        });
    }

    private void showInternal(String initialSubpage) {
        final Activity act = activityRef.get();
        if (act == null || act.isFinishing()) return;
        ViewGroup content = act.findViewById(android.R.id.content);
        if (content == null) return;

        uiState = NMSettingsStore.load(act);
        pal = resolvePalette(act, uiState);
        topInsetPx = resolveTopInset(act);

        if (rootOverlay != null && rootOverlay.getParent() != null) {
            if (isShowing) return;
            content.removeView(rootOverlay);
        }

        rootOverlay = new FrameLayout(act);
        rootOverlay.setClickable(true);
        rootOverlay.setFocusable(true);
        int sw = act.getResources().getDisplayMetrics().widthPixels;
        int sh = act.getResources().getDisplayMetrics().heightPixels;
        rootOverlay.setBackground(NMSettingsWidgets.createBackdropDrawable(act, sw, sh, pal));
        if (Build.VERSION.SDK_INT >= 21) {
            rootOverlay.setElevation(NMSettingsWidgets.dpf(act, 48f));
        }

        pageContainer = new FrameLayout(act);
        rootOverlay.addView(pageContainer, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        dropdownOverlay = new FrameLayout(act);
        dropdownOverlay.setVisibility(View.GONE);
        dropdownOverlay.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { hideDropdown(); }
        });
        rootOverlay.addView(dropdownOverlay, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        pageIds.clear();
        pageViews.clear();
        onPageResumeHooks.clear();

        View rootPage = buildRootSettingsPage(act);
        rootPage.setBackground(NMSettingsWidgets.createBackdropDrawable(act, sw, sh, pal));
        pageIds.add("root");
        pageViews.add(rootPage);
        onPageResumeHooks.add(null);
        pageContainer.addView(rootPage, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        content.addView(rootOverlay, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        isShowing = true;
        isAnimatingClose = false;
        NMSettingsStore.pushJsToWebView("try{window.__NM_SETTINGS_OPEN__=true;}catch(e){}");

        rootOverlay.setTranslationX(sw);
        rootOverlay.setAlpha(0.97f);
        rootOverlay.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        rootOverlay.animate()
            .translationX(0f)
            .alpha(1f)
            .setDuration(NAV_DUR_MS)
            .setInterpolator(NAV_EASE)
            .withEndAction(new Runnable() {
                @Override
                public void run() {
                    if (rootOverlay != null) rootOverlay.setLayerType(View.LAYER_TYPE_NONE, null);
                }
            })
            .start();

        if ("updates".equals(initialSubpage)) {
            pushPage("updates", NMSettingsMediaPages.buildAppUpdatesPage(act, pal, this));
        } else if ("downloads".equals(initialSubpage)) {
            pushPage("downloads", NMSettingsMediaPages.buildDownloadsPage(act, pal, this));
        } else {
            triggerBodyStagger(rootPage, 90);
        }
    }

    private void handleBackInternal() {
        if (!isShowing || isAnimatingClose) return;
        if (dropdownOverlay != null && dropdownOverlay.getVisibility() == View.VISIBLE) {
            hideDropdown();
            return;
        }
        if (pageViews.size() > 1) {
            popPage();
        } else {
            closeAll();
        }
    }

    @Override
    public void pushPage(String pageId, final View page) {
        final Activity act = activityRef.get();
        if (act == null || pageContainer == null || page == null) return;
        hideDropdown();

        final View outgoing = pageViews.isEmpty() ? null : pageViews.get(pageViews.size() - 1);
        pageIds.add(pageId);
        pageViews.add(page);
        onPageResumeHooks.add(null);

        int w = pageContainer.getWidth();
        if (w <= 0) w = act.getResources().getDisplayMetrics().widthPixels;
        int sh = act.getResources().getDisplayMetrics().heightPixels;

        page.setBackground(NMSettingsWidgets.createBackdropDrawable(act, w, sh, pal));
        page.setTranslationX(w);
        page.setVisibility(View.VISIBLE);
        pageContainer.addView(page, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        page.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        page.animate()
            .translationX(0f)
            .setDuration(NAV_DUR_MS)
            .setInterpolator(NAV_EASE)
            .withEndAction(new Runnable() {
                @Override
                public void run() {
                    page.setLayerType(View.LAYER_TYPE_NONE, null);
                }
            })
            .start();
        if (!"si_liquid".equals(pageId)) {
            triggerBodyStagger(page, 60);
        }

        if (outgoing != null) {
            final float shift = -w * 0.24f;
            outgoing.setLayerType(View.LAYER_TYPE_HARDWARE, null);
            outgoing.animate()
                .translationX(shift)
                .alpha(0.68f)
                .setDuration(NAV_DUR_MS)
                .setInterpolator(NAV_EASE)
                .withEndAction(new Runnable() {
                    @Override
                    public void run() {
                        outgoing.setLayerType(View.LAYER_TYPE_NONE, null);
                        outgoing.setVisibility(View.INVISIBLE);
                    }
                })
                .start();
        }
    }

    @Override
    public void popPage() {
        hideDropdown();
        if (pageViews.size() <= 1 || pageContainer == null) {
            closeAll();
            return;
        }
        final int lastIdx = pageViews.size() - 1;
        final View closing = pageViews.remove(lastIdx);
        pageIds.remove(lastIdx);
        onPageResumeHooks.remove(lastIdx);

        final int revealedIdx = pageViews.size() - 1;
        String revealedId = pageIds.get(revealedIdx);
        View revealed = pageViews.get(revealedIdx);
        final Activity act = activityRef.get();
        int w = pageContainer.getWidth();
        if (w <= 0 && act != null) w = act.getResources().getDisplayMetrics().widthPixels;
        int sh = act != null ? act.getResources().getDisplayMetrics().heightPixels : 2400;

        if (act != null && ("advanced".equals(revealedId) || "sys_intensity".equals(revealedId)
                || "app_hub".equals(revealedId) || "library".equals(revealedId) || "downloads".equals(revealedId))) {
            View fresh = rebuildPageById(act, revealedId);
            fresh.setBackground(NMSettingsWidgets.createBackdropDrawable(act, w, sh, pal));
            fresh.setTranslationX(-w * 0.24f);
            fresh.setAlpha(0.68f);
            int idxInParent = pageContainer.indexOfChild(revealed);
            pageContainer.removeView(revealed);
            if (idxInParent >= 0) pageContainer.addView(fresh, idxInParent);
            else pageContainer.addView(fresh, 0);
            pageViews.set(revealedIdx, fresh);
            revealed = fresh;
        }
        final View revealedFinal = revealed;
        revealedFinal.setVisibility(View.VISIBLE);
        final Runnable resumeHook = onPageResumeHooks.get(revealedIdx);
        if (resumeHook != null) resumeHook.run();

        revealedFinal.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        revealedFinal.animate()
            .translationX(0f)
            .alpha(1f)
            .setDuration(NAV_DUR_MS)
            .setInterpolator(NAV_EASE)
            .withEndAction(new Runnable() {
                @Override
                public void run() {
                    revealedFinal.setLayerType(View.LAYER_TYPE_NONE, null);
                }
            })
            .start();

        closing.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        closing.animate()
            .translationX(w)
            .setDuration(NAV_DUR_MS)
            .setInterpolator(NAV_EASE)
            .withEndAction(new Runnable() {
                @Override
                public void run() {
                    closing.setLayerType(View.LAYER_TYPE_NONE, null);
                    if (pageContainer != null) pageContainer.removeView(closing);
                }
            })
            .start();
    }

    @Override
    public void closeAll() {
        if (!isShowing || isAnimatingClose || rootOverlay == null) return;
        isAnimatingClose = true;
        hideDropdown();

        final Activity act = activityRef.get();
        int w = rootOverlay.getWidth();
        if (w <= 0 && act != null) w = act.getResources().getDisplayMetrics().widthPixels;

        NMSettingsStore.pushJsToWebView("try{window.__NM_SETTINGS_OPEN__=false;window.__NM_SETTINGS_SUBPAGE_OPEN__=false;if(window.__NM_SYNC_DOCK__)window.__NM_SYNC_DOCK__(window.__NM_LAST_ROUTE_IDX__||0);}catch(e){}");

        rootOverlay.setLayerType(View.LAYER_TYPE_HARDWARE, null);
        rootOverlay.animate()
            .translationX(w)
            .alpha(0.95f)
            .setDuration(NAV_DUR_MS)
            .setInterpolator(NAV_EASE)
            .withEndAction(new Runnable() {
                @Override
                public void run() {
                    detachImmediate();
                }
            })
            .start();
    }

    private void detachImmediate() {
        isShowing = false;
        isAnimatingClose = false;
        try {
            if (rootOverlay != null && rootOverlay.getParent() instanceof ViewGroup) {
                ((ViewGroup) rootOverlay.getParent()).removeView(rootOverlay);
            }
        } catch (Throwable ignored) {}
        rootOverlay = null;
        pageContainer = null;
        dropdownOverlay = null;
        pageIds.clear();
        pageViews.clear();
        onPageResumeHooks.clear();
    }

    @Override
    public void refreshAllTheme() {
        Activity act = activityRef.get();
        if (act == null || rootOverlay == null) return;
        pal = resolvePalette(act, uiState);
        int sw = act.getResources().getDisplayMetrics().widthPixels;
        int sh = act.getResources().getDisplayMetrics().heightPixels;
        rootOverlay.setBackground(NMSettingsWidgets.createBackdropDrawable(act, sw, sh, pal));

        // Rebuild current stack cleanly preserving page order with the updated palette
        List<String> curIds = new ArrayList<>(pageIds);
        pageContainer.removeAllViews();
        pageIds.clear();
        pageViews.clear();
        onPageResumeHooks.clear();
        for (int i = 0; i < curIds.size(); i++) {
            String pid = curIds.get(i);
            View built = rebuildPageById(act, pid);
            built.setBackground(NMSettingsWidgets.createBackdropDrawable(act, sw, sh, pal));
            pageIds.add(pid);
            pageViews.add(built);
            onPageResumeHooks.add(null);
            pageContainer.addView(built, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
            if (i < curIds.size() - 1) {
                built.setTranslationX(-sw * 0.24f);
                built.setAlpha(0.68f);
                built.setVisibility(View.INVISIBLE);
            }
        }
    }

    private View rebuildPageById(Context ctx, String pid) {
        if ("library".equals(pid)) return NMSettingsMediaPages.buildLibraryHub(ctx, pal, this);
        if ("history".equals(pid)) return NMSettingsMediaPages.buildHistoryPage(ctx, pal, this);
        if ("likes".equals(pid)) return NMSettingsMediaPages.buildMediaGridPage(ctx, pal, this, false);
        if ("saved".equals(pid)) return NMSettingsMediaPages.buildMediaGridPage(ctx, pal, this, true);
        if ("downloads".equals(pid)) return NMSettingsMediaPages.buildDownloadsPage(ctx, pal, this);
        if ("dl_settings".equals(pid)) return NMSettingsMediaPages.buildDownloadSettingsPage(ctx, pal, this);
        if ("app_hub".equals(pid)) return buildAppearanceHub(ctx);
        if ("appearance".equals(pid)) return buildAppearancePage(ctx);
        if ("quality".equals(pid)) return buildQualityPage(ctx);
        if ("info".equals(pid)) return NMSettingsMediaPages.buildAppInfoPage(ctx, pal, this);
        if ("updates".equals(pid)) return NMSettingsMediaPages.buildAppUpdatesPage(ctx, pal, this);
        if ("feedback".equals(pid)) return buildFeedbackReportPage(ctx);
        if ("advanced".equals(pid)) return buildAdvancedPage(ctx);
        if ("refresh_rate".equals(pid)) return buildRefreshRatePage(ctx);
        if ("sys_intensity".equals(pid)) return buildSystemIntensityPage(ctx);
        if ("app_ui".equals(pid)) return buildAppUiPage(ctx);
        if ("si_blur".equals(pid)) return buildBlurIntensityPage(ctx, false);
        if ("si_dock".equals(pid)) return buildBlurIntensityPage(ctx, true);
        if ("si_liquid".equals(pid)) return buildLiquidGlassPage(ctx);
        if ("true_lg".equals(pid)) return buildTrueLiquidGlassPage(ctx);
        if ("group_enjoy".equals(pid)) return buildGroupEnjoyPage(ctx);
        if ("assistive".equals(pid)) return buildAssistivePage(ctx);
        if ("beta".equals(pid)) return buildBetaPage(ctx);
        return buildRootSettingsPage(ctx);
    }

    // =========================================================
    // TOPBAR PILL CAPSULES & SHARED WIDGET BUILDERS
    // =========================================================
    @Override
    public View buildTopBar(String title, final boolean isRoot, int rightMode,
                            View.OnClickListener searchAct,
                            View.OnClickListener menuAct,
                            View.OnClickListener infoAct) {
        Activity act = activityRef.get();
        Context ctx = act != null ? act : rootOverlay.getContext();

        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        bar.setPadding(hp, topInsetPx + NMSettingsWidgets.dp(ctx, 10), hp, NMSettingsWidgets.dp(ctx, 10));

        // Left floating glass capsule: [⚙ Settings] on root or [< PageTitle] on subpages
        LinearLayout leftPill = new LinearLayout(ctx);
        leftPill.setOrientation(LinearLayout.HORIZONTAL);
        leftPill.setGravity(Gravity.CENTER_VERTICAL);
        leftPill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 23f));
        int lPadH = NMSettingsWidgets.dp(ctx, isRoot ? 14 : 12);
        leftPill.setPadding(lPadH, NMSettingsWidgets.dp(ctx, 9), NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 9));

        int iconCode = isRoot ? NMSettingsWidgets.VectorIconView.ICON_GEAR : NMSettingsWidgets.VectorIconView.ICON_CHEV_LEFT;
        NMSettingsWidgets.VectorIconView leftIco = new NMSettingsWidgets.VectorIconView(ctx, iconCode, pal.textPrimary);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 20));
        ilp.rightMargin = NMSettingsWidgets.dp(ctx, isRoot ? 9 : 8);
        leftPill.addView(leftIco, ilp);

        TextView ttl = new TextView(ctx);
        ttl.setText(pal.isNothing ? title.toUpperCase(Locale.US) : title);
        ttl.setTextSize(pal.isNothing ? 17f : (isRoot ? 20f : 19f));
        ttl.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        ttl.setLetterSpacing(pal.isNothing ? 0.08f : 0f);
        ttl.setTextColor(pal.textPrimary);
        ttl.setMaxLines(1);
        ttl.setEllipsize(TextUtils.TruncateAt.END);
        leftPill.addView(ttl);

        if (pal.isNothing) {
            ttl.setLetterSpacing(0.08f);
        }

        NMSettingsWidgets.attachPressAnim(leftPill, 0.94f);
        leftPill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                NMSettingsWidgets.playIconBounce(v);
                if (isRoot) closeAll();
                else popPage();
            }
        });

        LinearLayout.LayoutParams lpLeft = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, NMSettingsWidgets.dp(ctx, 44));
        bar.addView(leftPill, lpLeft);

        View spacer = new View(ctx);
        bar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));

        // Right floating glass capsule(s)
        if (rightMode == RIGHT_SEARCH_MENU || rightMode == RIGHT_INFO_MENU) {
            LinearLayout rightPill = new LinearLayout(ctx);
            rightPill.setOrientation(LinearLayout.HORIZONTAL);
            rightPill.setGravity(Gravity.CENTER_VERTICAL);
            rightPill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 22f));

            int leftBtnIco = rightMode == RIGHT_SEARCH_MENU
                ? NMSettingsWidgets.VectorIconView.ICON_SEARCH
                : NMSettingsWidgets.VectorIconView.ICON_INFO;
            FrameLayout b1 = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(b1, 0.88f);
            b1.addView(new NMSettingsWidgets.VectorIconView(ctx, leftBtnIco, pal.textPrimary),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 20), Gravity.CENTER));
            b1.setOnClickListener(rightMode == RIGHT_SEARCH_MENU ? searchAct : infoAct);
            rightPill.addView(b1, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 46), NMSettingsWidgets.dp(ctx, 44)));

            FrameLayout b2 = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(b2, 0.88f);
            b2.addView(new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_DOTS_V, pal.textPrimary),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 20), Gravity.CENTER));
            b2.setOnClickListener(menuAct);
            rightPill.addView(b2, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 42), NMSettingsWidgets.dp(ctx, 44)));

            bar.addView(rightPill, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, NMSettingsWidgets.dp(ctx, 44)));
        } else if (rightMode == RIGHT_MENU_ONLY || rightMode == RIGHT_DOTS_H) {
            FrameLayout circle = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(circle, 0.88f);
            circle.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 22f));
            int ico = rightMode == RIGHT_DOTS_H
                ? NMSettingsWidgets.VectorIconView.ICON_DOTS_H
                : NMSettingsWidgets.VectorIconView.ICON_DOTS_V;
            circle.addView(new NMSettingsWidgets.VectorIconView(ctx, ico, pal.textPrimary),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 20), Gravity.CENTER));
            circle.setOnClickListener(menuAct);
            bar.addView(circle, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 44), NMSettingsWidgets.dp(ctx, 44)));
        }

        return bar;
    }

    @Override
    public LinearLayout createGroupCard(NMSettingsWidgets.ThemePalette p) {
        Activity act = activityRef.get();
        Context ctx = act != null ? act : rootOverlay.getContext();
        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setBackground(NMSettingsWidgets.makeGlassShape(ctx, p.cardFill, p.cardStroke, 22f));
        return card;
    }

    @Override
    public TextView createSectionHeader(String text, NMSettingsWidgets.ThemePalette p) {
        Activity act = activityRef.get();
        Context ctx = act != null ? act : rootOverlay.getContext();
        TextView tv = new TextView(ctx);
        tv.setText(text.toUpperCase(Locale.US));
        tv.setTextSize(12f);
        tv.setTypeface(p.isNothing ? Typeface.DEFAULT : Typeface.DEFAULT_BOLD);
        tv.setLetterSpacing(p.isNothing ? 0.09f : 0.08f);
        tv.setTextColor(p.textSecondary);
        tv.setPadding(NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 8));
        return tv;
    }

    @Override
    public LinearLayout createIconRow(int iconType, int c1, int c2, String title, String sub,
                                      boolean chevron, NMSettingsWidgets.ThemePalette p,
                                      View.OnClickListener onClick) {
        Activity act = activityRef.get();
        Context ctx = act != null ? act : rootOverlay.getContext();

        LinearLayout row = new LinearLayout(ctx);
        NMSettingsWidgets.attachPressAnim(row, 0.975f);
        row.setFocusable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        int vp = NMSettingsWidgets.dp(ctx, 14);
        row.setPadding(hp, vp, hp, vp);

        FrameLayout badge = new FrameLayout(ctx);
        if (p.isNothing) {
            GradientDrawable ringBg = new GradientDrawable();
            ringBg.setShape(GradientDrawable.OVAL);
            ringBg.setColor((c1 & 0x00FFFFFF) | 0x4D000000);
            ringBg.setStroke(Math.max(2, NMSettingsWidgets.dp(ctx, 1.2f)), c1);
            badge.setBackground(ringBg);
            badge.addView(new NMSettingsWidgets.VectorIconView(ctx, iconType, 0xFFFFFFFF),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), Gravity.CENTER));
        } else {
            GradientDrawable sqBg = new GradientDrawable(
                GradientDrawable.Orientation.TL_BR, new int[]{c1, c2});
            sqBg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 12f));
            sqBg.setStroke(Math.max(1, NMSettingsWidgets.dp(ctx, 0.8f)), 0x33FFFFFF);
            badge.setBackground(sqBg);
            badge.addView(new NMSettingsWidgets.VectorIconView(ctx, iconType, 0xFFFFFFFF),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 19), NMSettingsWidgets.dp(ctx, 19), Gravity.CENTER));
        }
        row.addView(badge, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 40), NMSettingsWidgets.dp(ctx, 40)));

        // Subtle vertical separator between circle icon badge and label matching screenshots
        View vsep = new View(ctx);
        vsep.setBackgroundColor(p.isNothing ? 0x1FFFFFFF : p.dividerColor);
        LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(Math.max(1, NMSettingsWidgets.dp(ctx, 1)), NMSettingsWidgets.dp(ctx, 26));
        vlp.setMargins(NMSettingsWidgets.dp(ctx, 12), 0, NMSettingsWidgets.dp(ctx, 14), 0);
        row.addView(vsep, vlp);

        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);

        TextView t = new TextView(ctx);
        t.setText(p.isNothing ? title.toUpperCase(Locale.US) : title);
        t.setTextSize(p.isNothing ? 15f : 16f);
        t.setTypeface(p.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        t.setLetterSpacing(p.isNothing ? 0.05f : 0f);
        t.setTextColor(p.textPrimary);
        col.addView(t);

        if (sub != null && !sub.isEmpty()) {
            TextView s = new TextView(ctx);
            s.setText(sub);
            s.setTextSize(13f);
            s.setTextColor(p.textSecondary);
            s.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, 0);
            col.addView(s);
        }

        row.addView(col, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (chevron) {
            NMSettingsWidgets.VectorIconView chev = new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_CHEV_RIGHT, p.textMuted);
            row.addView(chev, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18)));
        }

        if (onClick != null) {
            row.setOnClickListener(onClick);
        }
        return row;
    }

    @Override
    public void addDivider(LinearLayout parent, NMSettingsWidgets.ThemePalette p) {
        Context ctx = parent.getContext();
        View div = new View(ctx);
        if (p.isNothing) {
            div = new NMSettingsWidgets.DashedDividerView(ctx, p.isLight ? 0x26000000 : 0x33FFFFFF);
        } else {
            div.setBackgroundColor(p.dividerColor);
        }
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, NMSettingsWidgets.dp(ctx, p.isNothing ? 1f : 0.7f)));
        int m = NMSettingsWidgets.dp(ctx, 16);
        lp.setMargins(m, 0, m, 0);
        parent.addView(div, lp);
    }

    @Override
    public void showDropdown(View anchor, String[] labels, final Runnable[] actions) {
        if (dropdownOverlay == null || labels == null || labels.length == 0) return;
        Context ctx = dropdownOverlay.getContext();
        dropdownOverlay.removeAllViews();

        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.dropdownFill, pal.pillStroke, 18f));
        int p = NMSettingsWidgets.dp(ctx, 6);
        box.setPadding(p, p, p, p);
        if (Build.VERSION.SDK_INT >= 21) box.setElevation(NMSettingsWidgets.dpf(ctx, 14f));

        for (int i = 0; i < labels.length; i++) {
            final int idx = i;
            TextView tv = new TextView(ctx);
            NMSettingsWidgets.attachPressAnim(tv, 0.96f);
            tv.setText(labels[i]);
            tv.setTextColor(pal.textPrimary);
            tv.setTextSize(14.5f);
            tv.setTypeface(Typeface.DEFAULT_BOLD);
            tv.setPadding(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 11), NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 11));
            tv.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hideDropdown();
                    if (actions != null && idx < actions.length && actions[idx] != null) actions[idx].run();
                }
            });
            box.addView(tv);
            if (i < labels.length - 1) addDivider(box, pal);
        }

        FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.END);
        flp.topMargin = topInsetPx + NMSettingsWidgets.dp(ctx, 62);
        flp.rightMargin = NMSettingsWidgets.dp(ctx, 16);
        dropdownOverlay.addView(box, flp);
        dropdownOverlay.setVisibility(View.VISIBLE);
        activeDropdownBox = box;
        box.setPivotX(NMSettingsWidgets.dpf(ctx, 180f));
        box.setPivotY(0f);
        box.setAlpha(0f);
        box.setScaleX(0.88f);
        box.setScaleY(0.88f);
        box.animate().alpha(1f).scaleX(1f).scaleY(1f).setDuration(220L)
            .setInterpolator(new android.view.animation.OvershootInterpolator(1.1f)).start();
    }

    private void hideDropdown() {
        final View box = activeDropdownBox;
        activeDropdownBox = null;
        if (dropdownOverlay == null) return;
        if (box != null && dropdownOverlay.getVisibility() == View.VISIBLE) {
            final FrameLayout ov = dropdownOverlay;
            box.animate().cancel();
            box.animate().alpha(0f).scaleX(0.90f).scaleY(0.90f).setDuration(140L)
                .setInterpolator(new DecelerateInterpolator(2f))
                .withEndAction(new Runnable() {
                    @Override public void run() {
                        if (activeDropdownBox == null) {
                            ov.setVisibility(View.GONE);
                            ov.removeAllViews();
                        }
                    }
                }).start();
        } else {
            dropdownOverlay.setVisibility(View.GONE);
            dropdownOverlay.removeAllViews();
        }
    }

    private static void triggerBodyStagger(View page, int delayMs) {
        if (!(page instanceof ViewGroup)) return;
        ViewGroup vg = (ViewGroup) page;
        for (int i = 0; i < vg.getChildCount(); i++) {
            View c = vg.getChildAt(i);
            if (c instanceof ScrollView && ((ScrollView) c).getChildCount() > 0) {
                View inner = ((ScrollView) c).getChildAt(0);
                if (inner instanceof ViewGroup) {
                    NMSettingsWidgets.playStaggeredEntrance((ViewGroup) inner, delayMs);
                }
                return;
            }
            if (c instanceof ViewGroup && !(c instanceof EditText)) {
                triggerBodyStagger(c, delayMs);
            }
        }
    }

    // =========================================================
    // ROOT SETTINGS PAGE
    // =========================================================
    private View buildRootSettingsPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);

        final EditText searchInput = new EditText(ctx);
        searchInput.setHint("Search settings...");
        searchInput.setHintTextColor(pal.textMuted);
        searchInput.setTextColor(pal.textPrimary);
        searchInput.setTextSize(15f);
        searchInput.setSingleLine(true);
        searchInput.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 23f));
        searchInput.setPadding(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 11), NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 11));
        searchInput.setVisibility(View.GONE);

        final NMSettingsController host = this;
        root.addView(buildTopBar("Settings", true, RIGHT_SEARCH_MENU,
            new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (searchInput.getVisibility() == View.VISIBLE) {
                        searchInput.animate().alpha(0f).translationY(-NMSettingsWidgets.dpf(ctx, 8f)).setDuration(150L)
                            .withEndAction(new Runnable() { @Override public void run() { searchInput.setVisibility(View.GONE); searchInput.setAlpha(1f); searchInput.setTranslationY(0f); } }).start();
                        searchInput.setText("");
                    } else {
                        searchInput.setVisibility(View.VISIBLE);
                        searchInput.setAlpha(0f);
                        searchInput.setTranslationY(-NMSettingsWidgets.dpf(ctx, 8f));
                        searchInput.animate().alpha(1f).translationY(0f).setDuration(200L).setInterpolator(new DecelerateInterpolator(2f)).start();
                        searchInput.requestFocus();
                    }
                }
            },
            new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    showDropdown(v, new String[]{"App Updates", "App Info", "Close Settings"}, new Runnable[]{
                        new Runnable() { @Override public void run() { pushPage("updates", NMSettingsMediaPages.buildAppUpdatesPage(ctx, pal, host)); } },
                        new Runnable() { @Override public void run() { pushPage("info", NMSettingsMediaPages.buildAppInfoPage(ctx, pal, host)); } },
                        new Runnable() { @Override public void run() { closeAll(); } }
                    });
                }
            }, null));

        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        slp.setMargins(hp, NMSettingsWidgets.dp(ctx, 2), hp, NMSettingsWidgets.dp(ctx, 8));
        root.addView(searchInput, slp);

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        final LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 4), hp, NMSettingsWidgets.dp(ctx, 48));

        final TextView hLib = createSectionHeader("LIBRARY & PERSONALIZATION", pal);
        final LinearLayout cLib = createGroupCard(pal);
        final LinearLayout rLib = createIconRow(NMSettingsWidgets.VectorIconView.ICON_LIBRARY, 0xFFFF551F, 0xFFE52E14,
            "History & Library", "History, Likes & Saved", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("library", NMSettingsMediaPages.buildLibraryHub(ctx, pal, host)); }
            });
        rLib.setTag("history likes saved library watch my list");
        cLib.addView(rLib);
        addDivider(cLib, pal);

        final LinearLayout rDl = createIconRow(NMSettingsWidgets.VectorIconView.ICON_DOWNLOAD, 0xFF10B95F, 0xFF059669,
            "Downloads", computeDownloadsSummary(), true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("downloads", NMSettingsMediaPages.buildDownloadsPage(ctx, pal, host)); }
            });
        rDl.setTag("downloads offline movies series saved storage");
        cLib.addView(rDl);
        addDivider(cLib, pal);

        final LinearLayout rAppHub = createIconRow(NMSettingsWidgets.VectorIconView.ICON_APPEARANCE, 0xFF6366F1, 0xFF4F46E5,
            "Appearance & Playback", "Appearance, Themes & Video Quality", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("app_hub", buildAppearanceHub(ctx)); }
            });
        rAppHub.setTag("appearance playback theme dark light amoled video quality 1080p full hd");
        cLib.addView(rAppHub);

        final TextView hGen = createSectionHeader("GENERAL & PREFERENCES", pal);
        final LinearLayout cGen = createGroupCard(pal);
        final LinearLayout rInfo = createIconRow(NMSettingsWidgets.VectorIconView.ICON_INFO, 0xFF2563EB, 0xFF1D4ED8,
            "App Info", "Version v" + NMSettingsStore.APP_VERSION + " (" + NMSettingsStore.APP_CHANNEL + "), architecture & details",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("info", NMSettingsMediaPages.buildAppInfoPage(ctx, pal, host)); }
            });
        rInfo.setTag("app info version build package sdk architecture");
        cGen.addView(rInfo);
        addDivider(cGen, pal);

        final LinearLayout rUpd = createIconRow(NMSettingsWidgets.VectorIconView.ICON_UPDATES, 0xFF22C55E, 0xFF15803D,
            "App Updates", "Check for new releases & auto-update", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("updates", NMSettingsMediaPages.buildAppUpdatesPage(ctx, pal, host)); }
            });
        rUpd.setTag("app updates github release version");
        cGen.addView(rUpd);
        addDivider(cGen, pal);

        final LinearLayout rFeedback = createIconRow(NMSettingsWidgets.VectorIconView.ICON_FEEDBACK, 0xFFF59E0B, 0xFFD97706,
            "Feedback & Bug Report", "Report bugs, send feedback & feature requests", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("feedback", buildFeedbackReportPage(ctx)); }
            });
        rFeedback.setTag("feedback bug report log feature request issue github support");
        cGen.addView(rFeedback);
        addDivider(cGen, pal);

        final LinearLayout rAdv = createIconRow(NMSettingsWidgets.VectorIconView.ICON_BOLT, 0xFF7C3AED, 0xFF5B21B6,
            "Advanced", "Screen Refresh Rate, System Intensity & Assistive", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("advanced", buildAdvancedPage(ctx)); }
            });
        rAdv.setTag("advanced screen refresh rate 60hz 90hz 120hz vrr system intensity liquid glass blur assistive s-button");
        cGen.addView(rAdv);

        final TextView hBeta = createSectionHeader("BETA TESTING", pal);
        final LinearLayout cBeta = createGroupCard(pal);
        final LinearLayout rBeta = createIconRow(NMSettingsWidgets.VectorIconView.ICON_BETA, 0xFF06B6D4, 0xFF0284C7,
            "Beta Testing", "Experimental beta features & early previews", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("beta", buildBetaPage(ctx)); }
            });
        rBeta.setTag("beta testing experimental preview");
        cBeta.addView(rBeta);

        boolean isTvLandscape = sIsTvMode && ctx.getResources().getDisplayMetrics().widthPixels > ctx.getResources().getDisplayMetrics().heightPixels;
        if (isTvLandscape) {
            LinearLayout bentoRow = new LinearLayout(ctx);
            bentoRow.setOrientation(LinearLayout.HORIZONTAL);
            int colGap = NMSettingsWidgets.dp(ctx, 16);

            LinearLayout col1 = new LinearLayout(ctx);
            col1.setOrientation(LinearLayout.VERTICAL);
            col1.addView(hLib);
            col1.addView(cLib);

            LinearLayout col2 = new LinearLayout(ctx);
            col2.setOrientation(LinearLayout.VERTICAL);
            col2.addView(hGen);
            col2.addView(cGen);

            LinearLayout col3 = new LinearLayout(ctx);
            col3.setOrientation(LinearLayout.VERTICAL);
            col3.addView(hBeta);
            col3.addView(cBeta);

            LinearLayout.LayoutParams c1p = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            c1p.setMargins(0, 0, colGap / 2, 0);
            LinearLayout.LayoutParams c2p = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            c2p.setMargins(colGap / 2, 0, colGap / 2, 0);
            LinearLayout.LayoutParams c3p = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
            c3p.setMargins(colGap / 2, 0, 0, 0);

            bentoRow.addView(col1, c1p);
            bentoRow.addView(col2, c2p);
            bentoRow.addView(col3, c3p);
            body.addView(bentoRow);
        } else {
            body.addView(hLib);
            body.addView(cLib);
            body.addView(hGen);
            body.addView(cGen);
            body.addView(hBeta);
            body.addView(cBeta);
        }

        searchInput.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                String q = s != null ? s.toString().trim().toLowerCase(Locale.US) : "";
                filterCard(hLib, cLib, new View[]{rLib, rDl, rAppHub}, q);
                filterCard(hGen, cGen, new View[]{rInfo, rUpd, rFeedback, rAdv}, q);
                filterCard(hBeta, cBeta, new View[]{rBeta}, q);
            }
            @Override public void afterTextChanged(Editable s) {}
        });

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private String computeDownloadsSummary() {
        try {
            String raw = NMDownloadManager.getDownloadsJson();
            org.json.JSONObject root = new org.json.JSONObject(raw != null && !raw.isEmpty() ? raw : "{}");
            org.json.JSONArray arr = root.optJSONArray("items");
            int activeCount = 0;
            int doneCount = 0;
            if (arr != null) {
                for (int i = 0; i < arr.length(); i++) {
                    org.json.JSONObject it = arr.optJSONObject(i);
                    if (it == null) continue;
                    String st = it.optString("status", "");
                    if ("completed".equals(st)) doneCount++;
                    else if ("downloading".equals(st) || "queued".equals(st) || "pending".equals(st)) activeCount++;
                }
            }
            if (activeCount > 0) return activeCount + " downloading \u2022 " + doneCount + " offline";
            if (doneCount > 0) return doneCount + " downloaded for offline play";
        } catch (Throwable ignored) {}
        return "Offline movies & series";
    }

    private void filterCard(View hdr, LinearLayout card, View[] rows, String q) {
        int vis = 0;
        for (View r : rows) {
            String kw = String.valueOf(r.getTag()).toLowerCase(Locale.US);
            boolean match = q.isEmpty() || kw.contains(q);
            r.setVisibility(match ? View.VISIBLE : View.GONE);
            if (match) vis++;
        }
        hdr.setVisibility(vis > 0 ? View.VISIBLE : View.GONE);
        card.setVisibility(vis > 0 ? View.VISIBLE : View.GONE);
    }

    // =========================================================
    // APPEARANCE & PLAYBACK HUB, APPEARANCE, VIDEO QUALITY
    // =========================================================
    private View buildAppearanceHub(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Appearance & Playback", false, RIGHT_SEARCH_MENU,
            new View.OnClickListener() { @Override public void onClick(View v) { popPage(); } },
            new View.OnClickListener() {
                @Override public void onClick(View v) {
                    showDropdown(v, new String[]{"Reset Appearance"}, new Runnable[]{
                        new Runnable() {
                            @Override public void run() {
                                uiState.theme = "dark";
                                uiState.followSystem = false;
                                uiState.amoled = false;
                                uiState.quality = "high";
                                uiState.hd1080 = true;
                                NMSettingsStore.save(ctx, uiState, true);
                                refreshAllTheme();
                            }
                        }
                    });
                }
            }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("DISPLAY & MEDIA", pal));
        LinearLayout card = createGroupCard(pal);

        card.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_PALETTE, 0xFF6366F1, 0xFF4F46E5,
            "Appearance", "Dark Mode, Follow system & AMOLED Dark", true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("appearance", buildAppearancePage(ctx)); }
            }));
        addDivider(card, pal);

        String qText = "low".equals(uiState.quality) ? "Low" : ("medium".equals(uiState.quality) ? "Medium" : "High");
        card.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_QUALITY, 0xFF14B8A6, 0xFF0D9488,
            "Video Quality", "Default playback: " + qText, true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("quality", buildQualityPage(ctx)); }
            }));

        body.addView(card);
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildAppearancePage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Appearance", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("THEME MODE", pal));
        LinearLayout themeCard = createGroupCard(pal);

        final NMSettingsWidgets.GlassSwitch swDark = new NMSettingsWidgets.GlassSwitch(ctx);
        final NMSettingsWidgets.GlassSwitch swFollow = new NMSettingsWidgets.GlassSwitch(ctx);
        final NMSettingsWidgets.GlassSwitch swAmoled = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) {
            swDark.setOnColor(0xFFD71921);
            swFollow.setOnColor(0xFFD71921);
            swAmoled.setOnColor(0xFFD71921);
        }

        boolean sysDark = isSystemDark(ctx);
        boolean effDark = uiState.followSystem ? sysDark : "dark".equals(uiState.theme);
        swDark.setChecked(effDark, false, false);
        swFollow.setChecked(uiState.followSystem, false, false);
        swAmoled.setChecked(uiState.amoled, false, false);

        LinearLayout darkRow = buildTextSwitchRow(ctx, "Dark Mode", effDark ? "Grey dark mode enabled" : "Light mode active", swDark);
        themeCard.addView(darkRow);
        addDivider(themeCard, pal);
        LinearLayout followRow = buildTextSwitchRow(ctx, "Follow system", "Follow your device Dark/Light theme", swFollow);
        themeCard.addView(followRow);
        body.addView(themeCard);

        body.addView(createSectionHeader("OLED DISPLAY", pal));
        LinearLayout oledCard = createGroupCard(pal);
        LinearLayout amoledRow = buildTextSwitchRow(ctx, "Amoled Dark", "Switch on for pure black OLED theme", swAmoled);
        oledCard.addView(amoledRow);
        body.addView(oledCard);

        swDark.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.followSystem = false;
                uiState.theme = c ? "dark" : "light";
                if (!c) uiState.amoled = false;
                NMSettingsStore.save(ctx, uiState, true);
                refreshAllTheme();
            }
        });
        swFollow.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.followSystem = c;
                if (c) uiState.theme = isSystemDark(ctx) ? "dark" : "light";
                NMSettingsStore.save(ctx, uiState, true);
                refreshAllTheme();
            }
        });
        swAmoled.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.amoled = c;
                if (c) {
                    uiState.followSystem = false;
                    uiState.theme = "dark";
                }
                NMSettingsStore.save(ctx, uiState, true);
                refreshAllTheme();
            }
        });

        TextView note = new TextView(ctx);
        note.setText("Turning Dark Mode off switches the entire app interface to optimized Light Mode while keeping the video player dark. Enable Follow system to match your device theme automatically.");
        note.setTextSize(13f);
        note.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        note.setTextColor(pal.textSecondary);
        note.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), 0);
        body.addView(note);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildQualityPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Video Quality", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("PLAYBACK PREFERENCE", pal));
        LinearLayout card = createGroupCard(pal);
        int cp = NMSettingsWidgets.dp(ctx, 16);
        card.setPadding(cp, cp, cp, cp);

        TextView h = new TextView(ctx);
        h.setText("Select Video Quality");
        h.setTextSize(16.5f);
        h.setTypeface(Typeface.DEFAULT_BOLD);
        h.setTextColor(pal.textPrimary);
        card.addView(h);

        TextView s = new TextView(ctx);
        s.setText("Automatically selects preferred stream quality when available");
        s.setTextSize(13f);
        s.setTextColor(pal.textSecondary);
        s.setPadding(0, NMSettingsWidgets.dp(ctx, 3), 0, NMSettingsWidgets.dp(ctx, 14));
        card.addView(s);

        NMSettingsWidgets.GlassSegmentedTabs qTabs = new NMSettingsWidgets.GlassSegmentedTabs(ctx, new String[]{"Low", "Medium", "High"}, pal);
        int initQ = "low".equals(uiState.quality) ? 0 : ("medium".equals(uiState.quality) ? 1 : 2);
        qTabs.setSelectedIndex(initQ, false, false);
        card.addView(qTabs, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 42)));
        qTabs.setOnTabSelectListener(new NMSettingsWidgets.GlassSegmentedTabs.OnTabSelectListener() {
            @Override
            public void onSelect(int index) {
                uiState.quality = index == 0 ? "low" : (index == 1 ? "medium" : "high");
                NMSettingsStore.save(ctx, uiState, true);
            }
        });

        NMSettingsWidgets.QualityCompareView cmp = new NMSettingsWidgets.QualityCompareView(ctx);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.topMargin = NMSettingsWidgets.dp(ctx, 16);
        card.addView(cmp, clp);
        body.addView(card);

        body.addView(createSectionHeader("STREAMING QUALITY", pal));
        LinearLayout hdCard = createGroupCard(pal);
        LinearLayout hdRow = new LinearLayout(ctx);
        hdRow.setOrientation(LinearLayout.HORIZONTAL);
        hdRow.setGravity(Gravity.CENTER_VERTICAL);
        hdRow.setPadding(cp, NMSettingsWidgets.dp(ctx, 14), cp, NMSettingsWidgets.dp(ctx, 14));

        TextView hdBadge = new TextView(ctx);
        hdBadge.setText("HD");
        hdBadge.setTextColor(0xFFFFFFFF);
        hdBadge.setTextSize(12.5f);
        hdBadge.setTypeface(Typeface.DEFAULT_BOLD);
        hdBadge.setGravity(Gravity.CENTER);
        hdBadge.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFFE50914, 0x26FFFFFF, 11f));
        hdRow.addView(hdBadge, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 40), NMSettingsWidgets.dp(ctx, 40)));

        View vsep = new View(ctx);
        vsep.setBackgroundColor(pal.dividerColor);
        LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(Math.max(1, NMSettingsWidgets.dp(ctx, 1)), NMSettingsWidgets.dp(ctx, 26));
        vlp.setMargins(NMSettingsWidgets.dp(ctx, 12), 0, NMSettingsWidgets.dp(ctx, 14), 0);
        hdRow.addView(vsep, vlp);

        LinearLayout hdTxt = new LinearLayout(ctx);
        hdTxt.setOrientation(LinearLayout.VERTICAL);
        TextView hdT = new TextView(ctx);
        hdT.setText("1080p Full HD Streaming");
        hdT.setTextSize(16f);
        hdT.setTypeface(Typeface.DEFAULT_BOLD);
        hdT.setTextColor(pal.textPrimary);
        hdTxt.addView(hdT);
        final TextView hdSub = new TextView(ctx);
        hdSub.setText(uiState.hd1080 ? "Full HD 1080p streaming active" : "Standard definition streaming");
        hdSub.setTextSize(13f);
        hdSub.setTextColor(pal.textSecondary);
        hdTxt.addView(hdSub);
        hdRow.addView(hdTxt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        final NMSettingsWidgets.GlassSwitch swHd = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) swHd.setOnColor(0xFFD71921);
        swHd.setChecked(uiState.hd1080, false, false);
        swHd.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.hd1080 = c;
                hdSub.setText(c ? "Full HD 1080p streaming active" : "Standard definition streaming");
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        hdRow.addView(swHd);
        hdCard.addView(hdRow);
        body.addView(hdCard);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    // =========================================================
    // ADVANCED, REFRESH RATE, SYSTEM INTENSITY, LIQUID GLASS, ASSISTIVE, BETA
    // =========================================================
    private View buildAdvancedPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Advanced", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        Activity act = activityRef.get();
        int hz = act != null ? NMDisplayController.getPreferredRefreshRate(act) : 90;
        boolean sBtn = NMDisplayController.isAssistiveButtonEnabled(ctx);

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 6), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("DISPLAY", pal));
        LinearLayout c1 = createGroupCard(pal);
        c1.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_BOLT, 0xFF7C3AED, 0xFF5B21B6,
            "Screen Refresh Rate", hz == 0 ? "Active: Dynamic / Variable (VRR)" : ("Active: " + hz + "Hz display mode"),
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("refresh_rate", buildRefreshRatePage(ctx)); }
            }));
        body.addView(c1);

        body.addView(createSectionHeader("VISUAL EFFECTS", pal));
        LinearLayout c2 = createGroupCard(pal);
        c2.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_TARGET, 0xFFEC4899, 0xFFC026D3,
            "System Intensity", "Blur intensity, transparency & Liquid Glass",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("sys_intensity", buildSystemIntensityPage(ctx)); }
            }));
        addDivider(c2, pal);
        String curUiLbl = "nothing".equals(uiState.appUiStyle) ? "Nothing UI" : "Default";
        c2.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_PALETTE, 0xFFE50914, 0xFF9E0B14,
            "App UI", "Active: " + curUiLbl,
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("app_ui", buildAppUiPage(ctx)); }
            }));
        body.addView(c2);

        body.addView(createSectionHeader("ASSISTIVE", pal));
        LinearLayout c3 = createGroupCard(pal);
        c3.addView(createIconRow(NMSettingsWidgets.VectorIconView.ICON_GEAR, 0xFF0EA5E9, 0xFF0284C7,
            "Assistive", sBtn ? "Floating S-Button: On" : "Floating S-Button: Off",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("assistive", buildAssistivePage(ctx)); }
            }));
        body.addView(c3);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildRefreshRatePage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Screen Refresh Rate", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        final Activity act = activityRef.get();
        int curHz = act != null ? NMDisplayController.getPreferredRefreshRate(act) : 90;

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("DISPLAY REFRESH RATE", pal));
        LinearLayout card = createGroupCard(pal);

        final int[] vals = new int[]{60, 90, 120, 0};
        String[] titles = new String[]{"60Hz (Standard)", "90Hz (Balanced)", "120Hz (Ultra Smooth 120 FPS)", "Dynamic / Variable (VRR)"};
        String[] subs = new String[]{
            "Standard smooth 60 FPS, maximum battery efficiency",
            "Enhanced fluid scrolling with balanced battery consumption",
            "Peak fluid animations on high refresh rate displays",
            "Boosts to max Hz on touch, drops to lowest supported Hz (60Hz / 48Hz / 30Hz / 1Hz) when idle"
        };
        final NMSettingsWidgets.GlassRadioDot[] dots = new NMSettingsWidgets.GlassRadioDot[4];

        for (int i = 0; i < 4; i++) {
            final int idx = i;
            dots[i] = new NMSettingsWidgets.GlassRadioDot(ctx);
            dots[i].setRadioSelected(curHz == vals[i]);
            LinearLayout row = buildRadioRow(ctx, titles[i], subs[i], dots[i]);
            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    int target = vals[idx];
                    if (act != null) {
                        boolean ok = NMDisplayController.setUserRefreshRate(act, target);
                        if (!ok) {
                            Toast.makeText(ctx, "Your device doesn't support " + target + "Hz", Toast.LENGTH_SHORT).show();
                            return;
                        }
                        for (int j = 0; j < 4; j++) dots[j].setRadioSelected(j == idx);
                        Toast.makeText(ctx, target == 0 ? "Display Refresh Rate Set to Dynamic (VRR)" : ("Display Refresh Rate Set to " + target + "Hz"), Toast.LENGTH_SHORT).show();
                    }
                }
            });
            card.addView(row);
            if (i < 3) addDivider(card, pal);
        }
        body.addView(card);

        TextView note = new TextView(ctx);
        note.setText("Note: Default is 90Hz. If your device does not physically support a selected mode, standard 60Hz mode will be enforced automatically.");
        note.setTextSize(13f);
        note.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        note.setTextColor(pal.textSecondary);
        note.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), 0);
        body.addView(note);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildSystemIntensityPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("System Intensity", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("VISUAL MATERIAL CONTROLS", pal));
        LinearLayout card = createGroupCard(pal);

        boolean lgOn = uiState.lgEnabled;
        String blurSub = lgOn ? "Off \u2022 Disabled while Liquid Glass is On" : ("Blur " + uiState.blurPx + "px \u2022 Opacity " + uiState.transPct + "%");
        String dockSub = lgOn ? "Off \u2022 Disabled while Liquid Glass is On" : ("Blur " + uiState.dockBlurPx + "px \u2022 Opacity " + uiState.dockTransPct + "%");
        String lgSub = lgOn
            ? String.format(Locale.US, "%s \u2022 Size %d \u2022 Depth %.2f",
                "all".equals(uiState.lgScope) ? "Entire system" : "Selected elements", uiState.lgSize, uiState.lgDepth)
            : "Off";

        LinearLayout rBlur = createIconRow(NMSettingsWidgets.VectorIconView.ICON_TARGET, 0xFF0A66C2, 0xFF0284C7,
            "Transparent Blur", blurSub, true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("si_blur", buildBlurIntensityPage(ctx, false)); }
            });
        LinearLayout rDock = createIconRow(NMSettingsWidgets.VectorIconView.ICON_APPEARANCE, 0xFFEC1D4E, 0xFFBE123C,
            "Home Floating Bar", dockSub, true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("si_dock", buildBlurIntensityPage(ctx, true)); }
            });
        if (lgOn) {
            tintSubtitleAmber(rBlur);
            tintSubtitleAmber(rDock);
        }

        LinearLayout rLg = createIconRow(NMSettingsWidgets.VectorIconView.ICON_QUALITY, 0xFF38BDF8, 0xFF6366F1,
            "Liquid Glass", lgSub, true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("si_liquid", buildLiquidGlassPage(ctx)); }
            });

        card.addView(rBlur);
        addDivider(card, pal);
        card.addView(rDock);
        addDivider(card, pal);
        card.addView(rLg);
        body.addView(card);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildBlurIntensityPage(final Context ctx, final boolean isDock) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar(isDock ? "Home Floating Bar" : "Transparent Blur", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        if (uiState.lgEnabled) {
            TextView warn = new TextView(ctx);
            warn.setText("Liquid Glass is currently enabled. Turn off Liquid Glass to customize " + (isDock ? "Home Floating Bar" : "Transparent Blur") + " manually.");
            warn.setTextColor(0xFFFBBF24);
            warn.setTextSize(13f);
            warn.setPadding(NMSettingsWidgets.dp(ctx, 6), 0, NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 12));
            body.addView(warn);
        }

        body.addView(createSectionHeader(isDock ? "FLOATING BAR INTENSITY" : "BLUR & TRANSPARENCY", pal));
        LinearLayout card = createGroupCard(pal);
        int p = NMSettingsWidgets.dp(ctx, 16);
        card.setPadding(p, p, p, p);

        final int curBlur = isDock ? uiState.dockBlurPx : uiState.blurPx;
        final int curTrans = isDock ? uiState.dockTransPct : uiState.transPct;

        final NMSettingsWidgets.BlurPreviewView preview = new NMSettingsWidgets.BlurPreviewView(ctx, isDock);
        preview.setParams(curBlur, curTrans);

        final TextView blurVal = new TextView(ctx);
        blurVal.setText(curBlur + "px");
        blurVal.setTextColor(pal.textSecondary);
        blurVal.setTextSize(13f);
        TextView blurReset = new TextView(ctx);
        NMSettingsWidgets.attachPressAnim(blurReset, 0.88f);
        blurReset.setText(pal.isNothing ? "RESET" : "Reset");
        blurReset.setTextColor(pal.textPrimary);
        blurReset.setTextSize(pal.isNothing ? 11.5f : 12f);
        blurReset.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        blurReset.setLetterSpacing(pal.isNothing ? 0.06f : 0f);
        blurReset.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.isNothing ? 0xCC1C1C1F : pal.pillFill, pal.isNothing ? 0x38FFFFFF : pal.pillStroke, 14f));
        blurReset.setPadding(NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4));
        LinearLayout bHdr = makeSliderLabelRow(ctx, isDock ? "Floating Bar Blur" : "Blur Intensity", blurVal);
        LinearLayout.LayoutParams brlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        brlp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        bHdr.addView(blurReset, brlp);
        card.addView(bHdr);

        final NMSettingsWidgets.GlassIosSlider slBlur = new NMSettingsWidgets.GlassIosSlider(ctx, 0f, 40f, curBlur);
        if (pal.isNothing) slBlur.setActiveTrackColor(0xFFD71921);
        slBlur.setEnabled(!uiState.lgEnabled);
        slBlur.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override
            public void onChanged(float v, boolean fromUser, boolean finished) {
                int iv = Math.round(v);
                blurVal.setText(iv + "px");
                if (isDock) uiState.dockBlurPx = iv;
                else uiState.blurPx = iv;
                preview.setParams(iv, isDock ? uiState.dockTransPct : uiState.transPct);
                if (finished) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        blurReset.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                NMSettingsWidgets.playIconBounce(v);
                if (uiState.lgEnabled) return;
                int defB = isDock ? NMSettingsStore.DEF_DOCK_BLUR_PX : NMSettingsStore.DEF_BLUR_PX;
                slBlur.setValue(defB);
                blurVal.setText(defB + "px");
                if (isDock) uiState.dockBlurPx = defB;
                else uiState.blurPx = defB;
                preview.setParams(defB, isDock ? uiState.dockTransPct : uiState.transPct);
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        card.addView(slBlur);

        final TextView transVal = new TextView(ctx);
        transVal.setText(curTrans + "%");
        transVal.setTextColor(pal.textSecondary);
        transVal.setTextSize(13f);
        TextView transReset = new TextView(ctx);
        NMSettingsWidgets.attachPressAnim(transReset, 0.88f);
        transReset.setText(pal.isNothing ? "RESET" : "Reset");
        transReset.setTextColor(pal.textPrimary);
        transReset.setTextSize(pal.isNothing ? 11.5f : 12f);
        transReset.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        transReset.setLetterSpacing(pal.isNothing ? 0.06f : 0f);
        transReset.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.isNothing ? 0xCC1C1C1F : pal.pillFill, pal.isNothing ? 0x38FFFFFF : pal.pillStroke, 14f));
        transReset.setPadding(NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4));
        LinearLayout trHdr = makeSliderLabelRow(ctx, isDock ? "Floating Bar Transparency" : "Transparency Intensity", transVal);
        LinearLayout.LayoutParams trlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        trlp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        trHdr.addView(transReset, trlp);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = NMSettingsWidgets.dp(ctx, 14);
        card.addView(trHdr, tlp);

        final NMSettingsWidgets.GlassIosSlider slTrans = new NMSettingsWidgets.GlassIosSlider(ctx, 0f, 100f, curTrans);
        if (pal.isNothing) slTrans.setActiveTrackColor(0xFFD71921);
        slTrans.setEnabled(!uiState.lgEnabled);
        slTrans.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override
            public void onChanged(float v, boolean fromUser, boolean finished) {
                int iv = Math.round(v);
                transVal.setText(iv + "%");
                if (isDock) uiState.dockTransPct = iv;
                else uiState.transPct = iv;
                preview.setParams(isDock ? uiState.dockBlurPx : uiState.blurPx, iv);
                if (finished) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        transReset.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                NMSettingsWidgets.playIconBounce(v);
                if (uiState.lgEnabled) return;
                int defT = isDock ? NMSettingsStore.DEF_DOCK_TRANS_PCT : NMSettingsStore.DEF_TRANS_PCT;
                slTrans.setValue(defT);
                transVal.setText(defT + "%");
                if (isDock) uiState.dockTransPct = defT;
                else uiState.transPct = defT;
                preview.setParams(isDock ? uiState.dockBlurPx : uiState.blurPx, defT);
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        card.addView(slTrans);

        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 168));
        plp.topMargin = NMSettingsWidgets.dp(ctx, 14);
        card.addView(preview, plp);
        body.addView(card);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    /** Exact Liquid Glass screen matching screenshots, with Depth min = 0.00 and defaults 160 / 0.00 / 3.00 / 0.00 / 0.88 / 2.8. */
    private View buildLiquidGlassPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Liquid Glass", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 6), hp, NMSettingsWidgets.dp(ctx, 48));

        // 1. MATERIAL card
        body.addView(createSectionHeader("MATERIAL", pal));
        LinearLayout matCard = createGroupCard(pal);
        final NMSettingsWidgets.GlassSwitch swLg = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) swLg.setOnColor(0xFFD71921);
        swLg.setChecked(uiState.lgEnabled, false, false);
        LinearLayout matRow = buildTextSwitchRow(ctx, "Liquid Glass",
            uiState.lgEnabled ? "Enabled - Selected elements refractive glass active" : "Off - Manual Transparent Blur & Floating Bar active",
            swLg);
        final TextView matSub = (TextView) ((LinearLayout) matRow.getChildAt(0)).getChildAt(1);
        matCard.addView(matRow);
        body.addView(matCard);

        // 2. APPLY TO card
        body.addView(createSectionHeader("APPLY TO", pal));
        LinearLayout scopeCard = createGroupCard(pal);
        final NMSettingsWidgets.GlassRadioDot radAll = new NMSettingsWidgets.GlassRadioDot(ctx);
        final NMSettingsWidgets.GlassRadioDot radSel = new NMSettingsWidgets.GlassRadioDot(ctx);
        radAll.setRadioSelected("all".equals(uiState.lgScope));
        radSel.setRadioSelected(!"all".equals(uiState.lgScope));

        LinearLayout rowAll = buildRadioRow(ctx, "Entire System", "Full-app glass shell across all surfaces", radAll);
        TextView underDev = new TextView(ctx);
        underDev.setText("Under Dev");
        underDev.setTextColor(0xFFF59E0B);
        underDev.setTextSize(11.5f);
        underDev.setTypeface(Typeface.DEFAULT_BOLD);
        underDev.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0x33F59E0B, 0x77F59E0B, 14f));
        underDev.setPadding(NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4));
        rowAll.addView(underDev);

        LinearLayout rowSel = buildRadioRow(ctx, "Selected Elements", "Transparent Blur, Home Floating Bar & Glass controls", radSel);

        scopeCard.addView(rowAll);
        addDivider(scopeCard, pal);
        scopeCard.addView(rowSel);
        body.addView(scopeCard);

        // 3. MANUAL CONTROLS header + Reset Defaults red pill
        LinearLayout mcHdr = new LinearLayout(ctx);
        mcHdr.setOrientation(LinearLayout.HORIZONTAL);
        mcHdr.setGravity(Gravity.CENTER_VERTICAL);
        mcHdr.setPadding(NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 2), NMSettingsWidgets.dp(ctx, 8));
        TextView mcTitle = new TextView(ctx);
        mcTitle.setText("MANUAL CONTROLS");
        mcTitle.setTextSize(12f);
        mcTitle.setTypeface(Typeface.DEFAULT_BOLD);
        mcTitle.setLetterSpacing(0.08f);
        mcTitle.setTextColor(pal.textSecondary);
        mcHdr.addView(mcTitle, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView resetPill = new TextView(ctx);
        resetPill.setText("Reset Defaults");
        resetPill.setTextColor(0xFFEF4444);
        resetPill.setTextSize(12.5f);
        resetPill.setTypeface(Typeface.DEFAULT_BOLD);
        resetPill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 16f));
        resetPill.setPadding(NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6));
        mcHdr.addView(resetPill);
        body.addView(mcHdr);

        // 4. 2x3 Slider grid card + Live Preview
        LinearLayout sliderCard = createGroupCard(pal);
        int sp = NMSettingsWidgets.dp(ctx, 16);
        sliderCard.setPadding(sp, sp, sp, sp);

        final NMSettingsWidgets.LiquidGlassPreviewView previewView = new NMSettingsWidgets.LiquidGlassPreviewView(ctx);
        final Runnable pushPreviewOnly = new Runnable() {
            @Override public void run() {
                previewView.setParams(uiState.lgEnabled, uiState.lgSize, uiState.lgDepth,
                    uiState.lgBend, uiState.lgDisp, uiState.lgZoom, uiState.lgFrost);
            }
        };

        GridLayout grid = new GridLayout(ctx);
        grid.setColumnCount(2);

        final TextView vSize = new TextView(ctx), vDepth = new TextView(ctx), vBend = new TextView(ctx),
                       vDisp = new TextView(ctx), vZoom = new TextView(ctx), vFrost = new TextView(ctx);

        final NMSettingsWidgets.GlassIosSlider slSize = new NMSettingsWidgets.GlassIosSlider(ctx, 40f, 320f, uiState.lgSize);
        // Depth minimum MUST be 0.00!
        final NMSettingsWidgets.GlassIosSlider slDepth = new NMSettingsWidgets.GlassIosSlider(ctx, 0.00f, 1.00f, uiState.lgDepth);
        final NMSettingsWidgets.GlassIosSlider slBend = new NMSettingsWidgets.GlassIosSlider(ctx, 0.00f, 4.00f, uiState.lgBend);
        final NMSettingsWidgets.GlassIosSlider slDisp = new NMSettingsWidgets.GlassIosSlider(ctx, 0.00f, 1.00f, uiState.lgDisp);
        final NMSettingsWidgets.GlassIosSlider slZoom = new NMSettingsWidgets.GlassIosSlider(ctx, 0.80f, 2.50f, uiState.lgZoom);
        final NMSettingsWidgets.GlassIosSlider slFrost = new NMSettingsWidgets.GlassIosSlider(ctx, 0.0f, 20.0f, uiState.lgFrost);

        final Runnable updateLabels = new Runnable() {
            @Override public void run() {
                vSize.setText(String.valueOf(uiState.lgSize));
                vDepth.setText(String.format(Locale.US, "%.2f", uiState.lgDepth));
                vBend.setText(String.format(Locale.US, "%.2f", uiState.lgBend));
                vDisp.setText(String.format(Locale.US, "%.2f", uiState.lgDisp));
                vZoom.setText(String.format(Locale.US, "%.2f", uiState.lgZoom));
                vFrost.setText(String.format(Locale.US, "%.1f", uiState.lgFrost));
            }
        };
        updateLabels.run();
        pushPreviewOnly.run();

        addSliderCell(ctx, grid, "Size", vSize, slSize, false);
        addSliderCell(ctx, grid, "Depth", vDepth, slDepth, true);
        addSliderCell(ctx, grid, "Bend", vBend, slBend, false);
        addSliderCell(ctx, grid, "Dispersion", vDisp, slDisp, true);
        addSliderCell(ctx, grid, "Zoom", vZoom, slZoom, false);
        addSliderCell(ctx, grid, "Frost", vFrost, slFrost, true);

        slSize.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgSize = Math.round(v);
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        slDepth.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgDepth = Math.max(0.00f, Math.min(1.00f, Math.round(v * 100f) / 100f));
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        slBend.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgBend = Math.max(0.00f, Math.min(4.00f, Math.round(v * 100f) / 100f));
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        slDisp.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgDisp = Math.max(0.00f, Math.min(1.00f, Math.round(v * 100f) / 100f));
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        slZoom.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgZoom = Math.max(0.80f, Math.min(2.50f, Math.round(v * 100f) / 100f));
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });
        slFrost.setOnSliderChangeListener(new NMSettingsWidgets.GlassIosSlider.OnSliderChangeListener() {
            @Override public void onChanged(float v, boolean u, boolean fin) {
                uiState.lgFrost = Math.max(0.0f, Math.min(20.0f, Math.round(v * 10f) / 10f));
                updateLabels.run(); pushPreviewOnly.run();
                if (fin) NMSettingsStore.save(ctx, uiState, true);
            }
        });

        sliderCard.addView(grid);
        body.addView(sliderCard);

        // 5. LIVE PREVIEW card
        body.addView(createSectionHeader("LIVE PREVIEW", pal));
        LinearLayout prevCard = createGroupCard(pal);
        prevCard.setPadding(sp, NMSettingsWidgets.dp(ctx, 12), sp, sp);

        LinearLayout prevTop = new LinearLayout(ctx);
        prevTop.setOrientation(LinearLayout.HORIZONTAL);
        prevTop.setGravity(Gravity.CENTER_VERTICAL);
        prevTop.setPadding(0, 0, 0, NMSettingsWidgets.dp(ctx, 12));

        TextView prevPill = new TextView(ctx);
        prevPill.setText("Preview");
        prevPill.setTextColor(pal.textPrimary);
        prevPill.setTextSize(13f);
        prevPill.setTypeface(Typeface.DEFAULT_BOLD);
        prevPill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 16f));
        prevPill.setPadding(NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 5), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 5));
        prevTop.addView(prevPill);
        prevTop.addView(new View(ctx), new LinearLayout.LayoutParams(0, 1, 1f));

        int[][] swColors = new int[][]{
            {0xFFEF4444, 0xFFF97316},
            {0xFF10B981, 0xFF0EA5E9},
            {0xFF0F766E, 0xFF082F49},
            {0xFF7DD3FC, 0xFF031926},
            {0xFFF8FAFC, 0xFFCBD5E1}
        };
        final FrameLayout[] swWraps = new FrameLayout[5];
        for (int i = 0; i < 5; i++) {
            final int kind = i;
            FrameLayout wrap = new FrameLayout(ctx);
            int wrapSz = NMSettingsWidgets.dp(ctx, 30);
            int pad = NMSettingsWidgets.dp(ctx, 3);
            wrap.setPadding(pad, pad, pad, pad);
            wrap.setBackground(kind == 3 ? NMSettingsWidgets.makeGlassShape(ctx, 0x00000000, 0xE6FFFFFF, 15f) : null);

            View dot = new View(ctx);
            dot.setBackground(NMSettingsWidgets.makeCircleGradient(swColors[i][0], swColors[i][1]));
            wrap.addView(dot, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(wrapSz, wrapSz);
            dlp.leftMargin = NMSettingsWidgets.dp(ctx, 6);
            wrap.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    previewView.setWallpaperKind(kind);
                    for (int j = 0; j < 5; j++) {
                        swWraps[j].setBackground(j == kind ? NMSettingsWidgets.makeGlassShape(ctx, 0x00000000, 0xE6FFFFFF, 15f) : null);
                        swWraps[j].animate().scaleX(j == kind ? 1.08f : 1f).scaleY(j == kind ? 1.08f : 1f).setDuration(140L).start();
                    }
                }
            });
            swWraps[i] = wrap;
            prevTop.addView(wrap, dlp);
        }
        prevCard.addView(prevTop);
        prevCard.addView(previewView, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 210)));
        body.addView(prevCard);

        swLg.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.lgEnabled = c;
                matSub.setText(c ? "Enabled - Selected elements refractive glass active" : "Off - Manual Transparent Blur & Floating Bar active");
                pushPreviewOnly.run();
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        rowAll.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                uiState.lgScope = "all";
                radAll.setRadioSelected(true);
                radSel.setRadioSelected(false);
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        rowSel.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                uiState.lgScope = "selected";
                radAll.setRadioSelected(false);
                radSel.setRadioSelected(true);
                NMSettingsStore.save(ctx, uiState, true);
            }
        });
        resetPill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                NMSettingsStore.resetLgDefaults(uiState);
                slSize.setValue(uiState.lgSize);
                slDepth.setValue(uiState.lgDepth);
                slBend.setValue(uiState.lgBend);
                slDisp.setValue(uiState.lgDisp);
                slZoom.setValue(uiState.lgZoom);
                slFrost.setValue(uiState.lgFrost);
                updateLabels.run();
                pushPreviewOnly.run();
                NMSettingsStore.save(ctx, uiState, true);
                Toast.makeText(ctx, "Liquid Glass reset to v3.7.5 defaults", Toast.LENGTH_SHORT).show();
            }
        });

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildAssistivePage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Assistive", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        final Activity act = activityRef.get();
        boolean curOn = NMDisplayController.isAssistiveButtonEnabled(ctx);

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("ON-SCREEN CONTROLS", pal));
        LinearLayout card = createGroupCard(pal);

        LinearLayout row = createIconRow(NMSettingsWidgets.VectorIconView.ICON_GEAR, 0xFF0EA5E9, 0xFF0284C7,
            "S-Button", curOn ? "On \u2014 Floating settings icon visible on screen" : "Off \u2014 Floating settings icon is hidden",
            false, pal, null);
        final TextView sub = (TextView) ((LinearLayout) row.getChildAt(2)).getChildAt(1);
        final NMSettingsWidgets.GlassSwitch sw = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) sw.setOnColor(0xFFD71921);
        sw.setChecked(curOn, false, false);
        sw.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                if (act != null) NMDisplayController.setAssistiveButtonEnabled(act, c);
                sub.setText(c ? "On \u2014 Floating settings icon visible on screen" : "Off \u2014 Floating settings icon is hidden");
                Toast.makeText(ctx, c ? "S-Button turned on" : "S-Button turned off", Toast.LENGTH_SHORT).show();
            }
        });
        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { sw.setChecked(!sw.isChecked(), true, true); }
        });
        row.addView(sw);
        card.addView(row);
        body.addView(card);

        TextView note = new TextView(ctx);
        note.setText("Turn on S-Button to show the floating quick-settings icon on the bottom right corner of the screen.");
        note.setTextSize(13f);
        note.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        note.setTextColor(pal.textSecondary);
        note.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), 0);
        body.addView(note);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildFeedbackReportPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Feedback & Bug Report", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 56));

        final String[] categories = new String[]{"Bug Report", "Feedback", "Feature Request"};
        final String[] labels = new String[]{"bug", "feedback", "enhancement"};
        final int[] selectedCat = new int[]{0};

        body.addView(createSectionHeader("REPORT TYPE", pal));
        NMSettingsWidgets.GlassSegmentedTabs catTabs = new NMSettingsWidgets.GlassSegmentedTabs(ctx, categories, pal);
        catTabs.setSelectedIndex(0, false, false);
        body.addView(catTabs, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 44)));

        body.addView(createSectionHeader("DETAILS", pal));
        LinearLayout formCard = createGroupCard(pal);
        int fpad = NMSettingsWidgets.dp(ctx, 16);
        formCard.setPadding(fpad, fpad, fpad, fpad);

        TextView titleLbl = new TextView(ctx);
        titleLbl.setText("Summary / Title");
        titleLbl.setTextSize(13f);
        titleLbl.setTypeface(Typeface.DEFAULT_BOLD);
        titleLbl.setTextColor(pal.textSecondary);
        titleLbl.setPadding(0, 0, 0, NMSettingsWidgets.dp(ctx, 6));
        formCard.addView(titleLbl);

        final EditText titleInput = new EditText(ctx);
        titleInput.setHint("e.g. Prime Video settings menu or feature idea");
        titleInput.setTextColor(pal.textPrimary);
        titleInput.setHintTextColor(pal.textSecondary);
        titleInput.setTextSize(15f);
        titleInput.setSingleLine(true);
        titleInput.setFocusable(true);
        int inpPadH = NMSettingsWidgets.dp(ctx, 14);
        int inpPadV = NMSettingsWidgets.dp(ctx, 11);
        titleInput.setPadding(inpPadH, inpPadV, inpPadH, inpPadV);
        GradientDrawable inpBg1 = new GradientDrawable();
        inpBg1.setColor(pal.isLight ? 0x10000000 : 0x18FFFFFF);
        inpBg1.setCornerRadius(NMSettingsWidgets.dpf(ctx, 14f));
        inpBg1.setStroke(NMSettingsWidgets.dp(ctx, 1), pal.dividerColor);
        titleInput.setBackground(inpBg1);
        formCard.addView(titleInput, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView descLbl = new TextView(ctx);
        descLbl.setText("Description");
        descLbl.setTextSize(13f);
        descLbl.setTypeface(Typeface.DEFAULT_BOLD);
        descLbl.setTextColor(pal.textSecondary);
        descLbl.setPadding(0, NMSettingsWidgets.dp(ctx, 14), 0, NMSettingsWidgets.dp(ctx, 6));
        formCard.addView(descLbl);

        final EditText descInput = new EditText(ctx);
        descInput.setHint("Describe steps to reproduce, expected behavior, or your feature request...");
        descInput.setTextColor(pal.textPrimary);
        descInput.setHintTextColor(pal.textSecondary);
        descInput.setTextSize(14.5f);
        descInput.setGravity(Gravity.TOP | Gravity.START);
        descInput.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_MULTI_LINE | InputType.TYPE_TEXT_FLAG_CAP_SENTENCES);
        descInput.setMinLines(4);
        descInput.setMaxLines(8);
        descInput.setFocusable(true);
        descInput.setPadding(inpPadH, inpPadV, inpPadH, inpPadV);
        GradientDrawable inpBg2 = new GradientDrawable();
        inpBg2.setColor(pal.isLight ? 0x10000000 : 0x18FFFFFF);
        inpBg2.setCornerRadius(NMSettingsWidgets.dpf(ctx, 14f));
        inpBg2.setStroke(NMSettingsWidgets.dp(ctx, 1), pal.dividerColor);
        descInput.setBackground(inpBg2);
        formCard.addView(descInput, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        body.addView(formCard);

        catTabs.setOnTabSelectListener(new NMSettingsWidgets.GlassSegmentedTabs.OnTabSelectListener() {
            @Override
            public void onSelect(int index) {
                selectedCat[0] = index;
                if (index == 0) {
                    titleInput.setHint("e.g. Describe the bug briefly");
                    descInput.setHint("Steps to reproduce, what happened, and what you expected...");
                } else if (index == 1) {
                    titleInput.setHint("e.g. Thoughts on NetMirror UI or playback");
                    descInput.setHint("Share your feedback or suggestions to help improve the app...");
                } else {
                    titleInput.setHint("e.g. Add support for a new feature");
                    descInput.setHint("Explain the feature you would like and why it would be useful...");
                }
            }
        });

        body.addView(createSectionHeader("DIAGNOSTICS", pal));
        LinearLayout logCard = createGroupCard(pal);
        final NMSettingsWidgets.GlassSwitch logSwitch = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) logSwitch.setOnColor(0xFFD71921);
        logSwitch.setChecked(false, false, false);
        LinearLayout logRow = new LinearLayout(ctx);
        NMSettingsWidgets.attachPressAnim(logRow, 0.98f);
        logRow.setFocusable(true);
        logRow.setOrientation(LinearLayout.HORIZONTAL);
        logRow.setGravity(Gravity.CENTER_VERTICAL);
        logRow.setPadding(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 14));

        LinearLayout logTxt = new LinearLayout(ctx);
        logTxt.setOrientation(LinearLayout.VERTICAL);

        LinearLayout titleWithBadge = new LinearLayout(ctx);
        titleWithBadge.setOrientation(LinearLayout.HORIZONTAL);
        titleWithBadge.setGravity(Gravity.CENTER_VERTICAL);
        TextView logTitle = new TextView(ctx);
        logTitle.setText("Diagnostic Log");
        logTitle.setTextSize(16f);
        logTitle.setTypeface(Typeface.DEFAULT_BOLD);
        logTitle.setTextColor(pal.textPrimary);
        titleWithBadge.addView(logTitle);

        TextView betaBadge = new TextView(ctx);
        betaBadge.setText("BETA");
        betaBadge.setTextSize(10f);
        betaBadge.setTypeface(Typeface.DEFAULT_BOLD);
        betaBadge.setTextColor(0xFFFFFFFF);
        betaBadge.setPadding(NMSettingsWidgets.dp(ctx, 7), NMSettingsWidgets.dp(ctx, 2), NMSettingsWidgets.dp(ctx, 7), NMSettingsWidgets.dp(ctx, 2));
        GradientDrawable badgeBg = new GradientDrawable();
        badgeBg.setColor(0xFFD97706);
        badgeBg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 6f));
        betaBadge.setBackground(badgeBg);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        titleWithBadge.addView(betaBadge, blp);
        logTxt.addView(titleWithBadge);

        final TextView logSub = new TextView(ctx);
        logSub.setText("Off \u2022 Currently in Beta mode \u2014 log collection is inactive");
        logSub.setTextSize(12.5f);
        logSub.setTextColor(0xFFF59E0B);
        logSub.setPadding(0, NMSettingsWidgets.dp(ctx, 3), 0, 0);
        logTxt.addView(logSub);

        logRow.addView(logTxt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        logRow.addView(logSwitch);
        logRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { logSwitch.setChecked(!logSwitch.isChecked(), true, true); }
        });
        logSwitch.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                logSub.setText(c
                    ? "Beta mode \u2014 Log attachment is currently inactive"
                    : "Off \u2022 Currently in Beta mode \u2014 log collection is inactive");
                Toast.makeText(ctx, "Diagnostic Log is in Beta mode and is not active yet.", Toast.LENGTH_SHORT).show();
            }
        });
        logCard.addView(logRow);
        body.addView(logCard);

        final String deviceInfo = Build.MANUFACTURER + " " + Build.MODEL + " (Android " + Build.VERSION.RELEASE + ", API " + Build.VERSION.SDK_INT + ")";
        TextView metaNote = new TextView(ctx);
        metaNote.setText("Target Repository: smartworldarafath/Netmirror\nAttached metadata: NetMirror v" + NMSettingsStore.APP_VERSION + " \u2022 " + deviceInfo);
        metaNote.setTextSize(12.5f);
        metaNote.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        metaNote.setTextColor(pal.textSecondary);
        metaNote.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 12), NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 16));
        body.addView(metaNote);

        TextView submitBtn = new TextView(ctx);
        NMSettingsWidgets.attachPressAnim(submitBtn, 0.96f);
        submitBtn.setFocusable(true);
        submitBtn.setText("Submit to GitHub Repo");
        submitBtn.setTextColor(0xFFFFFFFF);
        submitBtn.setTextSize(15.5f);
        submitBtn.setTypeface(Typeface.DEFAULT_BOLD);
        submitBtn.setGravity(Gravity.CENTER);
        submitBtn.setPadding(NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 20), NMSettingsWidgets.dp(ctx, 14));
        GradientDrawable btnBg = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{0xFFE50914, 0xFFB91C1C});
        btnBg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 16f));
        submitBtn.setBackground(btnBg);
        submitBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String t = titleInput.getText() != null ? titleInput.getText().toString().trim() : "";
                String d = descInput.getText() != null ? descInput.getText().toString().trim() : "";
                if (t.isEmpty()) {
                    Toast.makeText(ctx, "Please enter a brief title first.", Toast.LENGTH_SHORT).show();
                    return;
                }
                if (d.isEmpty()) {
                    Toast.makeText(ctx, "Please enter a description.", Toast.LENGTH_SHORT).show();
                    return;
                }
                try {
                    int idx = selectedCat[0];
                    String catName = categories[idx];
                    String label = labels[idx];
                    String fullTitle = "[" + catName + "] " + t;
                    String fullBody = "**Type:** " + catName + "\n"
                        + "**App Version:** v" + NMSettingsStore.APP_VERSION + " (build " + NMSettingsStore.APP_BUILD + ")\n"
                        + "**Device:** " + deviceInfo + "\n"
                        + "**Diagnostic Log:** Inactive (Beta)\n\n"
                        + "### Description\n" + d;
                    String url = "https://github.com/smartworldarafath/Netmirror/issues/new"
                        + "?title=" + URLEncoder.encode(fullTitle, "UTF-8")
                        + "&body=" + URLEncoder.encode(fullBody, "UTF-8")
                        + "&labels=" + URLEncoder.encode(label, "UTF-8");
                    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
                    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    ctx.startActivity(intent);
                } catch (Throwable err) {
                    Toast.makeText(ctx, "Unable to open GitHub link on this device.", Toast.LENGTH_SHORT).show();
                }
            }
        });
        body.addView(submitBtn, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildAppUiPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("App UI", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        final boolean isTv = isTvDevice(ctx);
        final String curStyle = "nothing".equals(uiState.appUiStyle) ? "nothing" : "default";

        body.addView(createSectionHeader("INTERFACE STYLE", pal));
        LinearLayout card = createGroupCard(pal);

        final NMSettingsWidgets.GlassRadioDot dotDefault = new NMSettingsWidgets.GlassRadioDot(ctx);
        dotDefault.setRadioSelected("default".equals(curStyle));
        final NMSettingsWidgets.GlassRadioDot dotNothing = new NMSettingsWidgets.GlassRadioDot(ctx);
        dotNothing.setRadioSelected("nothing".equals(curStyle));

        LinearLayout rDefault = buildRadioRow(ctx, "Default",
            isTv ? "10-foot Netflix-inspired TV layout with frosted glass & red accents"
                 : "Crimson-lit One UI cards with floating Liquid Glass dock",
            dotDefault);
        rDefault.setFocusable(true);
        rDefault.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if ("default".equals(uiState.appUiStyle)) return;
                uiState.appUiStyle = "default";
                dotDefault.setRadioSelected(true);
                dotNothing.setRadioSelected(false);
                NMSettingsStore.save(ctx, uiState, true);
                refreshAllTheme();
            }
        });
        card.addView(rDefault);
        addDivider(card, pal);

        if (!isTv) {
            LinearLayout rMat = new LinearLayout(ctx);
            NMSettingsWidgets.attachPressAnim(rMat, 0.98f);
            rMat.setFocusable(true);
            rMat.setOrientation(LinearLayout.HORIZONTAL);
            rMat.setGravity(Gravity.CENTER_VERTICAL);
            int rhp = NMSettingsWidgets.dp(ctx, 16), rvp = NMSettingsWidgets.dp(ctx, 14);
            rMat.setPadding(rhp, rvp, rhp, rvp);

            View spacerDot = new View(ctx);
            LinearLayout.LayoutParams sdlp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 24), NMSettingsWidgets.dp(ctx, 24));
            sdlp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
            android.graphics.drawable.GradientDrawable ring = new android.graphics.drawable.GradientDrawable();
            ring.setShape(android.graphics.drawable.GradientDrawable.OVAL);
            ring.setStroke(NMSettingsWidgets.dp(ctx, 2), pal.textMuted);
            spacerDot.setBackground(ring);
            rMat.addView(spacerDot, sdlp);

            LinearLayout mTxt = new LinearLayout(ctx);
            mTxt.setOrientation(LinearLayout.VERTICAL);
            LinearLayout mTitleRow = new LinearLayout(ctx);
            mTitleRow.setOrientation(LinearLayout.HORIZONTAL);
            mTitleRow.setGravity(Gravity.CENTER_VERTICAL);
            TextView mTitle = new TextView(ctx);
            mTitle.setText("Material UI");
            mTitle.setTextSize(16f);
            mTitle.setTypeface(pal.isNothing ? Typeface.MONOSPACE : Typeface.DEFAULT_BOLD, Typeface.BOLD);
            mTitle.setTextColor(pal.textMuted);
            mTitleRow.addView(mTitle);

            TextView devBadge = new TextView(ctx);
            devBadge.setText("UNDER DEV");
            devBadge.setTextSize(9.5f);
            devBadge.setTypeface(Typeface.DEFAULT_BOLD);
            devBadge.setTextColor(0xFFFFFFFF);
            devBadge.setPadding(NMSettingsWidgets.dp(ctx, 7), NMSettingsWidgets.dp(ctx, 2), NMSettingsWidgets.dp(ctx, 7), NMSettingsWidgets.dp(ctx, 2));
            GradientDrawable badgeBg = new GradientDrawable();
            badgeBg.setColor(0xFFD97706);
            badgeBg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 6f));
            devBadge.setBackground(badgeBg);
            LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            blp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
            mTitleRow.addView(devBadge, blp);
            mTxt.addView(mTitleRow);

            TextView mSub = new TextView(ctx);
            mSub.setText("Material 3 Expressive look \u2022 Under development");
            mSub.setTextSize(13f);
            mSub.setTextColor(0xFFF59E0B);
            mSub.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, 0);
            mTxt.addView(mSub);
            rMat.addView(mTxt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
            rMat.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    Toast.makeText(ctx, "Material UI is currently under development.", Toast.LENGTH_SHORT).show();
                }
            });
            card.addView(rMat);
            addDivider(card, pal);
        }

        LinearLayout rNothing = buildRadioRow(ctx, "Nothing UI",
            isTv ? "Dot-matrix monochrome TV layout with Nothing Red accents"
                 : "Pitch-black technical grid, monospace headers & Nothing Red accents",
            dotNothing);
        rNothing.setFocusable(true);
        rNothing.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if ("nothing".equals(uiState.appUiStyle)) return;
                uiState.appUiStyle = "nothing";
                dotDefault.setRadioSelected(false);
                dotNothing.setRadioSelected(true);
                NMSettingsStore.save(ctx, uiState, true);
                refreshAllTheme();
            }
        });
        card.addView(rNothing);
        body.addView(card);

        TextView note = new TextView(ctx);
        note.setText("Changes the entire app appearance while keeping all features, playback controls, and downloads identical.");
        note.setTextSize(13f);
        note.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        note.setTextColor(pal.textSecondary);
        note.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), 0);
        body.addView(note);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildTrueLiquidGlassPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("True Liquid Glass", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("BETA MODULE", pal));
        LinearLayout card = createGroupCard(pal);
        int pad = NMSettingsWidgets.dp(ctx, 20);
        card.setPadding(pad, pad, pad, pad);

        LinearLayout hdr = new LinearLayout(ctx);
        hdr.setOrientation(LinearLayout.HORIZONTAL);
        hdr.setGravity(Gravity.CENTER_VERTICAL);
        TextView t = new TextView(ctx);
        t.setText("True Liquid Glass");
        t.setTextSize(18f);
        t.setTypeface(pal.isNothing ? Typeface.MONOSPACE : Typeface.DEFAULT_BOLD, Typeface.BOLD);
        t.setTextColor(pal.textPrimary);
        hdr.addView(t);

        TextView badge = new TextView(ctx);
        badge.setText("BETA");
        badge.setTextSize(10f);
        badge.setTypeface(Typeface.DEFAULT_BOLD);
        badge.setTextColor(0xFFFFFFFF);
        badge.setPadding(NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 3), NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 3));
        GradientDrawable bdg = new GradientDrawable();
        bdg.setColor(0xFF06B6D4);
        bdg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 6f));
        badge.setBackground(bdg);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = NMSettingsWidgets.dp(ctx, 10);
        hdr.addView(badge, blp);
        card.addView(hdr);

        TextView desc = new TextView(ctx);
        desc.setText("This dedicated experimental section is ready for upcoming True Liquid Glass optical refraction controls. Current Liquid Glass settings remain unchanged inside Advanced > System Intensity.");
        desc.setTextSize(14f);
        desc.setLineSpacing(NMSettingsWidgets.dpf(ctx, 4f), 1.0f);
        desc.setTextColor(pal.textSecondary);
        desc.setPadding(0, NMSettingsWidgets.dp(ctx, 12), 0, 0);
        card.addView(desc);

        body.addView(card);
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildGroupEnjoyPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Group Enjoy", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("WATCH PARTY (BETA)", pal));
        LinearLayout card = createGroupCard(pal);
        card.setPadding(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18));

        LinearLayout hdr = new LinearLayout(ctx);
        hdr.setOrientation(LinearLayout.HORIZONTAL);
        hdr.setGravity(Gravity.CENTER_VERTICAL);

        TextView t = new TextView(ctx);
        t.setText("Group Enjoy");
        t.setTextSize(18f);
        t.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD, Typeface.BOLD);
        t.setTextColor(pal.textPrimary);
        hdr.addView(t);

        TextView badge = new TextView(ctx);
        badge.setText("BETA");
        badge.setTextSize(10f);
        badge.setTypeface(Typeface.DEFAULT_BOLD);
        badge.setTextColor(0xFFFFFFFF);
        badge.setPadding(NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 3), NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 3));
        GradientDrawable bdg = new GradientDrawable();
        bdg.setColor(0xFF7C3AED);
        bdg.setCornerRadius(NMSettingsWidgets.dpf(ctx, 6f));
        badge.setBackground(bdg);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = NMSettingsWidgets.dp(ctx, 10);
        hdr.addView(badge, blp);
        card.addView(hdr);

        TextView desc = new TextView(ctx);
        desc.setText("Synchronized watch-party rooms for enjoying movies and series together with friends in real time. Room creation, invite codes, and live playback sync are coming in upcoming beta builds.");
        desc.setTextSize(14f);
        desc.setLineSpacing(NMSettingsWidgets.dpf(ctx, 4f), 1.0f);
        desc.setTextColor(pal.textSecondary);
        desc.setPadding(0, NMSettingsWidgets.dp(ctx, 12), 0, 0);
        card.addView(desc);

        body.addView(card);
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private View buildBetaPage(final Context ctx) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(buildTopBar("Beta Testing", false, RIGHT_MENU_ONLY, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(createSectionHeader("BETA PROGRAM", pal));
        LinearLayout card = createGroupCard(pal);
        final NMSettingsWidgets.GlassSwitch sw = new NMSettingsWidgets.GlassSwitch(ctx);
        if (pal.isNothing) sw.setOnColor(0xFFD71921);
        sw.setChecked(uiState.betaEnabled, false, false);
        LinearLayout row = buildTextSwitchRow(ctx, "Enable Beta Testing",
            uiState.betaEnabled ? "On \u2014 Experimental features unlocked" : "Off \u2014 Enable to access upcoming beta features", sw);
        final TextView sub = (TextView) ((LinearLayout) row.getChildAt(0)).getChildAt(1);
        card.addView(row);
        body.addView(card);

        final TextView hExp = createSectionHeader("EXPERIMENTAL FEATURES", pal);
        hExp.setVisibility(uiState.betaEnabled ? View.VISIBLE : View.GONE);
        final LinearLayout cExp = createGroupCard(pal);
        cExp.setVisibility(uiState.betaEnabled ? View.VISIBLE : View.GONE);
        LinearLayout rTrueLg = createIconRow(NMSettingsWidgets.VectorIconView.ICON_TARGET, 0xFF06B6D4, 0xFF0284C7,
            "True Liquid Glass", "Dedicated full-screen experimental glass engine",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("true_lg", buildTrueLiquidGlassPage(ctx)); }
            });
        cExp.addView(rTrueLg);
        addDivider(cExp, pal);
        LinearLayout rGroupEnjoy = createIconRow(NMSettingsWidgets.VectorIconView.ICON_LIBRARY, 0xFF8B5CF6, 0xFF6D28D9,
            "Group Enjoy", "Watch movies & series together in sync (Beta)",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { pushPage("group_enjoy", buildGroupEnjoyPage(ctx)); }
            });
        cExp.addView(rGroupEnjoy);
        body.addView(hExp);
        body.addView(cExp);

        final TextView betaInfo = new TextView(ctx);
        betaInfo.setText("NetMirror v" + NMSettingsStore.APP_VERSION + " (" + NMSettingsStore.APP_CHANNEL + ") beta modules active.");
        betaInfo.setTextSize(13f);
        betaInfo.setTextColor(pal.textSecondary);
        betaInfo.setPadding(NMSettingsWidgets.dp(ctx, 8), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 8), 0);
        betaInfo.setVisibility(uiState.betaEnabled ? View.VISIBLE : View.GONE);
        body.addView(betaInfo);

        sw.setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override
            public void onToggle(boolean c) {
                uiState.betaEnabled = c;
                sub.setText(c ? "On \u2014 Experimental features unlocked" : "Off \u2014 Enable to access upcoming beta features");
                hExp.setVisibility(c ? View.VISIBLE : View.GONE);
                cExp.setVisibility(c ? View.VISIBLE : View.GONE);
                betaInfo.setVisibility(c ? View.VISIBLE : View.GONE);
                NMSettingsStore.save(ctx, uiState, true);
            }
        });

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    // =========================================================
    // SMALL HELPER ROW & SLIDER CELLS
    // =========================================================
    private LinearLayout buildTextSwitchRow(Context ctx, String title, String sub, final NMSettingsWidgets.GlassSwitch sw) {
        LinearLayout row = new LinearLayout(ctx);
        NMSettingsWidgets.attachPressAnim(row, 0.975f);
        row.setFocusable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16), vp = NMSettingsWidgets.dp(ctx, 14);
        row.setPadding(hp, vp, hp, vp);

        LinearLayout txt = new LinearLayout(ctx);
        txt.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(ctx);
        t.setText(pal.isNothing ? title.toUpperCase(Locale.US) : title);
        t.setTextSize(pal.isNothing ? 15f : 16f);
        t.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        t.setLetterSpacing(pal.isNothing ? 0.05f : 0f);
        t.setTextColor(pal.textPrimary);
        txt.addView(t);

        TextView s = new TextView(ctx);
        s.setText(sub);
        s.setTextSize(13f);
        s.setTextColor(pal.textSecondary);
        s.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, 0);
        txt.addView(s);
        row.addView(txt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        row.addView(sw);
        row.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { sw.setChecked(!sw.isChecked(), true, true); }
        });
        return row;
    }

    private LinearLayout buildRadioRow(Context ctx, String title, String sub, NMSettingsWidgets.GlassRadioDot dot) {
        LinearLayout row = new LinearLayout(ctx);
        NMSettingsWidgets.attachPressAnim(row, 0.975f);
        row.setFocusable(true);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16), vp = NMSettingsWidgets.dp(ctx, 14);
        row.setPadding(hp, vp, hp, vp);

        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 24), NMSettingsWidgets.dp(ctx, 24));
        dlp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
        row.addView(dot, dlp);

        LinearLayout txt = new LinearLayout(ctx);
        txt.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(ctx);
        t.setText(pal.isNothing ? title.toUpperCase(Locale.US) : title);
        t.setTextSize(pal.isNothing ? 15f : 16f);
        t.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        t.setLetterSpacing(pal.isNothing ? 0.05f : 0f);
        t.setTextColor(pal.textPrimary);
        txt.addView(t);

        TextView s = new TextView(ctx);
        s.setText(sub);
        s.setTextSize(13f);
        s.setTextColor(pal.textSecondary);
        s.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, 0);
        txt.addView(s);
        row.addView(txt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        return row;
    }

    private LinearLayout makeSliderLabelRow(Context ctx, String lbl, TextView valTv) {
        LinearLayout top = new LinearLayout(ctx);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);
        TextView l = new TextView(ctx);
        l.setText(pal.isNothing ? lbl.toUpperCase(Locale.US) : lbl);
        l.setTextColor(pal.textPrimary);
        l.setTextSize(14f);
        l.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        l.setLetterSpacing(pal.isNothing ? 0.05f : 0f);
        top.addView(l, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        top.addView(valTv);
        return top;
    }

    private void addSliderCell(Context ctx, GridLayout grid, String label, TextView valView,
                               NMSettingsWidgets.GlassIosSlider slider, boolean rightCol) {
        valView.setTextColor(pal.textSecondary);
        valView.setTextSize(13.5f);

        LinearLayout cell = new LinearLayout(ctx);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.addView(makeSliderLabelRow(ctx, label, valView));
        cell.addView(slider, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 34)));

        GridLayout.LayoutParams glp = new GridLayout.LayoutParams();
        glp.width = 0;
        glp.columnSpec = GridLayout.spec(GridLayout.UNDEFINED, 1f);
        glp.leftMargin = rightCol ? NMSettingsWidgets.dp(ctx, 8) : 0;
        glp.rightMargin = rightCol ? 0 : NMSettingsWidgets.dp(ctx, 8);
        glp.bottomMargin = NMSettingsWidgets.dp(ctx, 10);
        grid.addView(cell, glp);
    }

    private void tintSubtitleAmber(LinearLayout row) {
        for (int i = 0; i < row.getChildCount(); i++) {
            View c = row.getChildAt(i);
            if (c instanceof LinearLayout && ((LinearLayout) c).getChildCount() >= 2) {
                View sub = ((LinearLayout) c).getChildAt(1);
                if (sub instanceof TextView) ((TextView) sub).setTextColor(0xFFF59E0B);
            }
        }
    }

    private static boolean isTvDevice(Context ctx) {
        if (sIsTvMode) return true;
        if (ctx == null) return false;
        try {
            android.app.UiModeManager umm = (android.app.UiModeManager) ctx.getSystemService(Context.UI_MODE_SERVICE);
            return umm != null && umm.getCurrentModeType() == Configuration.UI_MODE_TYPE_TELEVISION;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static NMSettingsWidgets.ThemePalette resolvePalette(Context ctx, NMSettingsStore.UiState st) {
        boolean sysDark = isSystemDark(ctx);
        boolean isLight = st.followSystem ? !sysDark : "light".equals(st.theme);
        boolean isNothing = "nothing".equals(st.appUiStyle);
        return new NMSettingsWidgets.ThemePalette(isLight, !isLight && st.amoled, isNothing);
    }

    private static boolean isSystemDark(Context ctx) {
        if (ctx == null) return true;
        int mode = ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode != Configuration.UI_MODE_NIGHT_NO;
    }

    private static int resolveTopInset(Activity act) {
        if (act != null && Build.VERSION.SDK_INT >= 23 && act.getWindow() != null) {
            try {
                WindowInsets wi = act.getWindow().getDecorView().getRootWindowInsets();
                if (wi != null) {
                    int t = wi.getSystemWindowInsetTop();
                    if (t > 0) return t;
                }
            } catch (Throwable ignored) {}
        }
        int resId = act != null ? act.getResources().getIdentifier("status_bar_height", "dimen", "android") : 0;
        if (resId > 0) return act.getResources().getDimensionPixelSize(resId);
        return NMSettingsWidgets.dp(act, 30);
    }
}
