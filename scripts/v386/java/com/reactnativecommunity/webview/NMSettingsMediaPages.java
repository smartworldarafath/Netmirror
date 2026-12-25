package com.reactnativecommunity.webview;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.widget.FrameLayout;
import android.widget.GridLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Native builders for NetMirror Library, Downloads, App Info, and App Updates pages.
 * Runs hardware-accelerated card animations and polls active downloads only while visible.
 */
public final class NMSettingsMediaPages {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private NMSettingsMediaPages() {}

    public interface Host {
        void pushPage(String pageId, View page);
        void popPage();
        void closeAll();
        void refreshAllTheme();
        View buildTopBar(String title, boolean isRoot, int rightMode,
                         View.OnClickListener searchAct,
                         View.OnClickListener menuAct,
                         View.OnClickListener infoAct);
        LinearLayout createGroupCard(NMSettingsWidgets.ThemePalette pal);
        TextView createSectionHeader(String text, NMSettingsWidgets.ThemePalette pal);
        LinearLayout createIconRow(int iconType, int c1, int c2, String title, String sub,
                                   boolean chevron, NMSettingsWidgets.ThemePalette pal,
                                   View.OnClickListener onClick);
        void addDivider(LinearLayout parent, NMSettingsWidgets.ThemePalette pal);
        void showDropdown(View anchor, String[] labels, Runnable[] actions);
    }

    public static View buildLibraryHub(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(host.buildTopBar("History & Library", false, 2, null, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.showDropdown(v, new String[]{"Refresh Library"}, new Runnable[]{
                    new Runnable() { @Override public void run() { NMSettingsStore.pushJsToWebView("window.__NM_SYNC_LIBRARY_FROM_NATIVE__&&window.__NM_SYNC_LIBRARY_TO_NATIVE__&&window.__NM_SYNC_LIBRARY_TO_NATIVE__()"); } }
                });
            }
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(host.createSectionHeader("YOUR ACTIVITY", pal));
        LinearLayout card = host.createGroupCard(pal);

        card.addView(host.createIconRow(NMSettingsWidgets.VectorIconView.ICON_CLOCK,
            0xFFFF551F, 0xFFE52E14, "History", "Watched movies & series (15-day history)",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { host.pushPage("history", buildHistoryPage(ctx, pal, host)); }
            }));
        host.addDivider(card, pal);

        card.addView(host.createIconRow(NMSettingsWidgets.VectorIconView.ICON_HEART,
            0xFFFA1D6B, 0xFFD9114D, "Likes", "Movies & series you've liked",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { host.pushPage("likes", buildMediaGridPage(ctx, pal, host, false)); }
            }));
        host.addDivider(card, pal);

        card.addView(host.createIconRow(NMSettingsWidgets.VectorIconView.ICON_BOOKMARK,
            0xFFFA9805, 0xFFE26D00, "Saved", "Movies & series saved to My List",
            true, pal, new View.OnClickListener() {
                @Override public void onClick(View v) { host.pushPage("saved", buildMediaGridPage(ctx, pal, host, true)); }
            }));

        body.addView(card);
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    public static View buildHistoryPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        final LinearLayout listWrap = new LinearLayout(ctx);
        listWrap.setOrientation(LinearLayout.VERTICAL);

        final Runnable[] renderHolder = new Runnable[1];
        renderHolder[0] = new Runnable() {
            @Override
            public void run() {
                listWrap.removeAllViews();
                JSONArray arr = NMSettingsStore.readLibraryArray(ctx, NMSettingsStore.KEY_HISTORY);
                long now = System.currentTimeMillis();
                long cutoff = 15L * 86400000L;
                List<JSONObject> valid = new ArrayList<>();
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject o = arr.optJSONObject(i);
                    if (o != null && (o.optLong("ts", now) + cutoff >= now)) {
                        valid.add(o);
                    }
                }
                if (valid.isEmpty()) {
                    listWrap.addView(buildEmptyState(ctx, pal, NMSettingsWidgets.VectorIconView.ICON_CLOCK,
                        0xFF60A5FA, "No Watch History Yet",
                        "Movies and series you watch will appear here for up to 15 days."));
                    return;
                }
                for (final JSONObject item : valid) {
                    listWrap.addView(buildHistoryCard(ctx, pal, item, host, renderHolder[0]));
                }
            }
        };

        root.addView(host.buildTopBar("History", false, 3, null, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.showDropdown(v, new String[]{"Clear All History"}, new Runnable[]{
                    new Runnable() {
                        @Override
                        public void run() {
                            NMSettingsStore.writeLibraryArray(ctx, NMSettingsStore.KEY_HISTORY, new JSONArray(), true);
                            renderHolder[0].run();
                            Toast.makeText(ctx, "History cleared", Toast.LENGTH_SHORT).show();
                        }
                    }
                });
            }
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        listWrap.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));
        renderHolder[0].run();
        sv.addView(listWrap);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private static View buildHistoryCard(final Context ctx, NMSettingsWidgets.ThemePalette pal,
                                         final JSONObject item, final Host host, final Runnable refresh) {
        final LinearLayout row = new LinearLayout(ctx);
        NMSettingsWidgets.attachPressAnim(row, 0.975f);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.cardFill, pal.cardStroke, 18f));
        int p = NMSettingsWidgets.dp(ctx, 10);
        row.setPadding(p, p, p, p);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.bottomMargin = NMSettingsWidgets.dp(ctx, 10);
        row.setLayoutParams(rlp);

        ImageView poster = new ImageView(ctx);
        poster.setScaleType(ImageView.ScaleType.CENTER_CROP);
        poster.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFF1F242D, 0x22FFFFFF, 10f));
        if (Build.VERSION.SDK_INT >= 21) poster.setClipToOutline(true);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 84), NMSettingsWidgets.dp(ctx, 50));
        ilp.rightMargin = NMSettingsWidgets.dp(ctx, 12);
        row.addView(poster, ilp);
        String pImg = item.optString("poster", "");
        String vImg = item.optString("vPoster", "");
        NMSettingsStore.loadImageAsync(!pImg.isEmpty() ? pImg : vImg, !vImg.isEmpty() ? vImg : pImg, poster);

        LinearLayout info = new LinearLayout(ctx);
        info.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(ctx);
        t.setText(item.optString("title", "Title"));
        t.setTextSize(15f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setTextColor(pal.textPrimary);
        t.setMaxLines(1);
        t.setEllipsize(TextUtils.TruncateAt.END);
        info.addView(t);

        String extra = item.optString("extra", "");
        String typeLbl = "series".equals(item.optString("type")) ? "Series" : "Movie";
        TextView sub = new TextView(ctx);
        sub.setText(extra.isEmpty() ? typeLbl : (typeLbl + " \u2022 " + extra));
        sub.setTextSize(12.5f);
        sub.setTextColor(pal.textSecondary);
        sub.setMaxLines(1);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        info.addView(sub);
        row.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        FrameLayout delBtn = new FrameLayout(ctx);
        delBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 16f));
        NMSettingsWidgets.VectorIconView delIco = new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_TRASH, 0xFFF87171);
        delBtn.addView(delIco, new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 16), Gravity.CENTER));
        NMSettingsWidgets.attachPressAnim(delBtn, 0.85f);
        delBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                NMSettingsWidgets.playIconBounce(v);
                final String id = item.optString("id", "");
                row.animate().translationX(-NMSettingsWidgets.dpf(ctx, 56f)).alpha(0f).setDuration(190L)
                    .setInterpolator(new DecelerateInterpolator(2f))
                    .withEndAction(new Runnable() {
                        @Override public void run() {
                            JSONArray cur = NMSettingsStore.readLibraryArray(ctx, NMSettingsStore.KEY_HISTORY);
                            JSONArray next = new JSONArray();
                            for (int i = 0; i < cur.length(); i++) {
                                JSONObject o = cur.optJSONObject(i);
                                if (o != null && !id.equals(o.optString("id"))) next.put(o);
                            }
                            NMSettingsStore.writeLibraryArray(ctx, NMSettingsStore.KEY_HISTORY, next, true);
                            refresh.run();
                        }
                    }).start();
            }
        });
        row.addView(delBtn, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 34), NMSettingsWidgets.dp(ctx, 34)));

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String id = item.optString("id", "");
                if (!id.isEmpty()) {
                    host.closeAll();
                    NMSettingsStore.pushJsToWebView("try{window.set_model_post&&window.set_model_post(" + JSONObject.quote(id) + ");}catch(e){}");
                }
            }
        });
        return row;
    }

    public static View buildMediaGridPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal,
                                            final Host host, final boolean isSaved) {
        final String key = isSaved ? NMSettingsStore.KEY_SAVED : NMSettingsStore.KEY_LIKES;
        final String title = isSaved ? "Saved" : "Likes";

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);

        final int[] curTab = new int[]{0}; // 0=series, 1=movies
        final LinearLayout contentArea = new LinearLayout(ctx);
        contentArea.setOrientation(LinearLayout.VERTICAL);

        final Runnable[] renderHolder = new Runnable[1];
        renderHolder[0] = new Runnable() {
            @Override
            public void run() {
                contentArea.removeAllViews();
                JSONArray arr = NMSettingsStore.readLibraryArray(ctx, key);
                String targetType = curTab[0] == 0 ? "series" : "movie";
                List<JSONObject> filtered = new ArrayList<>();
                for (int i = 0; i < arr.length(); i++) {
                    JSONObject o = arr.optJSONObject(i);
                    if (o != null) {
                        String t = o.optString("type", "movie");
                        if ("t".equals(t)) t = "series";
                        if (targetType.equals(t)) filtered.add(o);
                    }
                }
                if (filtered.isEmpty()) {
                    String emptyTitle = isSaved
                        ? (curTab[0] == 0 ? "No Saved Series Yet" : "No Saved Movies Yet")
                        : (curTab[0] == 0 ? "No Liked Series Yet" : "No Liked Movies Yet");
                    String emptyDesc = isSaved
                        ? "Tap \"Save\" inside any movie or series to save it here."
                        : "Tap \"Like\" inside any movie or series to add it here.";
                    contentArea.addView(buildEmptyState(ctx, pal,
                        isSaved ? NMSettingsWidgets.VectorIconView.ICON_BOOKMARK : NMSettingsWidgets.VectorIconView.ICON_HEART,
                        0xFFFF5A6E, emptyTitle, emptyDesc));
                    return;
                }

                GridLayout grid = new GridLayout(ctx);
                grid.setColumnCount(3);
                int colGap = NMSettingsWidgets.dp(ctx, 10);
                int screenW = ctx.getResources().getDisplayMetrics().widthPixels;
                int cardW = Math.max(NMSettingsWidgets.dp(ctx, 88), (screenW - NMSettingsWidgets.dp(ctx, 32) - colGap * 2) / 3);
                int cardH = Math.round(cardW * 1.44f);
                for (int i = 0; i < filtered.size(); i++) {
                    final JSONObject it = filtered.get(i);
                    final FrameLayout card = new FrameLayout(ctx);
                    NMSettingsWidgets.attachPressAnim(card, 0.95f);
                    card.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.cardFill, pal.cardStroke, 14f));
                    if (Build.VERSION.SDK_INT >= 21) card.setClipToOutline(true);

                    ImageView iv = new ImageView(ctx);
                    iv.setScaleType(ImageView.ScaleType.CENTER_CROP);
                    card.addView(iv, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                    String u = it.optString("vPoster", "");
                    String fallbackU = it.optString("poster", "");
                    NMSettingsStore.loadImageAsync(!u.isEmpty() ? u : fallbackU, !fallbackU.isEmpty() ? fallbackU : u, iv);

                    TextView lbl = new TextView(ctx);
                    lbl.setText(it.optString("title", ""));
                    lbl.setTextColor(0xFFFFFFFF);
                    lbl.setTextSize(11.5f);
                    lbl.setTypeface(Typeface.DEFAULT_BOLD);
                    lbl.setMaxLines(2);
                    lbl.setEllipsize(TextUtils.TruncateAt.END);
                    lbl.setBackgroundColor(0x8A000000);
                    int lpPad = NMSettingsWidgets.dp(ctx, 6);
                    lbl.setPadding(lpPad, lpPad, lpPad, lpPad);
                    card.addView(lbl, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));

                    card.setOnClickListener(new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            String id = it.optString("id", "");
                            if (!id.isEmpty()) {
                                host.closeAll();
                                NMSettingsStore.pushJsToWebView("try{window.set_model_post&&window.set_model_post(" + JSONObject.quote(id) + ");}catch(e){}");
                            }
                        }
                    });

                    GridLayout.LayoutParams glp = new GridLayout.LayoutParams();
                    glp.width = cardW;
                    glp.height = cardH;
                    glp.rightMargin = (i % 3 < 2) ? colGap : 0;
                    glp.bottomMargin = colGap;
                    grid.addView(card, glp);
                }
                contentArea.addView(grid);
                NMSettingsWidgets.playStaggeredEntrance(grid, 0);
            }
        };

        root.addView(host.buildTopBar(title, false, 2, null, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.showDropdown(v, new String[]{"Clear All " + title}, new Runnable[]{
                    new Runnable() {
                        @Override
                        public void run() {
                            NMSettingsStore.writeLibraryArray(ctx, key, new JSONArray(), true);
                            renderHolder[0].run();
                            Toast.makeText(ctx, title + " cleared", Toast.LENGTH_SHORT).show();
                        }
                    }
                });
            }
        }, null));

        NMSettingsWidgets.GlassSegmentedTabs tabs = new NMSettingsWidgets.GlassSegmentedTabs(ctx, new String[]{"Series", "Movies"}, pal);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 44));
        int hp = NMSettingsWidgets.dp(ctx, 16);
        tlp.setMargins(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 12));
        root.addView(tabs, tlp);

        tabs.setOnTabSelectListener(new NMSettingsWidgets.GlassSegmentedTabs.OnTabSelectListener() {
            @Override
            public void onSelect(int index) {
                curTab[0] = index;
                renderHolder[0].run();
                NMSettingsWidgets.playStaggeredEntrance(contentArea, 0);
            }
        });

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        contentArea.setPadding(hp, 0, hp, NMSettingsWidgets.dp(ctx, 48));
        renderHolder[0].run();
        sv.addView(contentArea);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    /** Downloads page with Series/Movies tabs, accurate Remaining MB/GB, and animated selection & delete. */
    public static View buildDownloadsPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        final LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);

        final int[] curTab = new int[]{0}; // 0=Movies (matches screenshot!), 1=Series
        final boolean[] selectMode = new boolean[]{false};
        final Set<String> selectedIds = new HashSet<>();
        final Set<String> expandedIds = new HashSet<>();
        final String[] lastSig = new String[]{""};
        final String[] searchQuery = new String[]{""};
        final LinearLayout contentArea = new LinearLayout(ctx);
        contentArea.setOrientation(LinearLayout.VERTICAL);

        final LinearLayout actionBar = new LinearLayout(ctx);
        actionBar.setOrientation(LinearLayout.HORIZONTAL);
        actionBar.setGravity(Gravity.CENTER_VERTICAL);
        actionBar.setVisibility(View.GONE);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        actionBar.setPadding(hp, NMSettingsWidgets.dp(ctx, 6), hp, NMSettingsWidgets.dp(ctx, 8));

        final TextView delSelBtn = new TextView(ctx);
        delSelBtn.setText("Delete Selected (0)");
        delSelBtn.setTextColor(0xFFFF6B73);
        delSelBtn.setTextSize(13f);
        delSelBtn.setTypeface(Typeface.DEFAULT_BOLD);
        delSelBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0x3DE50914, 0x8CE50914, 18f));
        int bpH = NMSettingsWidgets.dp(ctx, 14), bpV = NMSettingsWidgets.dp(ctx, 8);
        delSelBtn.setPadding(bpH, bpV, bpH, bpV);

        final TextView cancelSelBtn = new TextView(ctx);
        cancelSelBtn.setText("Cancel");
        cancelSelBtn.setTextColor(pal.textPrimary);
        cancelSelBtn.setTextSize(13f);
        cancelSelBtn.setTypeface(Typeface.DEFAULT_BOLD);
        cancelSelBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 18f));
        cancelSelBtn.setPadding(bpH, bpV, bpH, bpV);

        NMSettingsWidgets.attachPressAnim(delSelBtn, 0.93f);
        NMSettingsWidgets.attachPressAnim(cancelSelBtn, 0.93f);

        actionBar.addView(delSelBtn, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        View spacer = new View(ctx);
        actionBar.addView(spacer, new LinearLayout.LayoutParams(0, 1, 1f));
        actionBar.addView(cancelSelBtn, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        final android.widget.EditText searchBox = new android.widget.EditText(ctx);
        searchBox.setHint("Search downloads...");
        searchBox.setHintTextColor(pal.textMuted);
        searchBox.setTextColor(pal.textPrimary);
        searchBox.setTextSize(14f);
        searchBox.setSingleLine(true);
        searchBox.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 22f));
        searchBox.setPadding(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 10));
        searchBox.setVisibility(View.GONE);

        final Runnable[] renderHolder = new Runnable[1];
        final Runnable[] pollHolder = new Runnable[1];

        renderHolder[0] = new Runnable() {
            @Override
            public void run() {
                boolean wantBar = selectMode[0];
                if (wantBar && actionBar.getVisibility() != View.VISIBLE) {
                    actionBar.setVisibility(View.VISIBLE);
                    actionBar.setAlpha(0f);
                    actionBar.setTranslationY(-NMSettingsWidgets.dpf(ctx, 8f));
                    actionBar.animate().alpha(1f).translationY(0f).setDuration(200L).setInterpolator(new DecelerateInterpolator(2f)).start();
                } else if (!wantBar) {
                    actionBar.setVisibility(View.GONE);
                }
                delSelBtn.setText("Delete Selected (" + selectedIds.size() + ")");

                String raw = NMDownloadManager.getDownloadsJson();
                List<JSONObject> matching = new ArrayList<>();
                boolean hasActive = false;
                StringBuilder sigSb = new StringBuilder();
                sigSb.append(curTab[0]).append('|').append(selectMode[0]).append('|').append(selectedIds.size()).append('|');
                try {
                    JSONObject obj = new JSONObject(raw);
                    String serverUrl = obj.optString("serverUrl", "");
                    JSONArray items = obj.optJSONArray("items");
                    String wantType = curTab[0] == 0 ? "movie" : "series";
                    if (items != null) {
                        for (int i = 0; i < items.length(); i++) {
                            JSONObject it = items.optJSONObject(i);
                            if (it == null) continue;
                            String st = it.optString("status", "");
                            if ("downloading".equals(st) || "queued".equals(st) || "pending".equals(st)) hasActive = true;
                            String t = "series".equals(it.optString("type")) ? "series" : "movie";
                            if (!wantType.equals(t)) continue;
                            if (!searchQuery[0].isEmpty()) {
                                String hay = (it.optString("title", "") + " " + it.optString("seriesTitle", "")).toLowerCase(Locale.US);
                                if (!hay.contains(searchQuery[0])) continue;
                            }
                            it.put("_serverUrl", serverUrl);
                            matching.add(it);
                            sigSb.append(it.optString("id")).append(':').append(st).append(':').append(selectedIds.contains(it.optString("id"))).append(';');
                        }
                    }
                } catch (Throwable ignored) {}

                String curSig = sigSb.toString();
                if (matching.isEmpty()) {
                    lastSig[0] = "";
                    contentArea.removeAllViews();
                    contentArea.addView(buildEmptyState(ctx, pal, NMSettingsWidgets.VectorIconView.ICON_DOWNLOAD,
                        0xFF47C1D6, curTab[0] == 0 ? "No Movies Downloaded" : "No Series Downloaded",
                        curTab[0] == 0 ? "Open any movie and tap Download to save it for offline viewing."
                            : "Open any series episode and tap Download to save it for offline viewing."));
                } else if (curSig.equals(lastSig[0]) && contentArea.getChildCount() == matching.size()) {
                    for (int i = 0; i < matching.size(); i++) {
                        View child = contentArea.getChildAt(i);
                        if (child instanceof DlCardLayout) {
                            updateDownloadCardInPlace(ctx, pal, (DlCardLayout) child, matching.get(i));
                        }
                    }
                } else {
                    lastSig[0] = curSig;
                    contentArea.removeAllViews();
                    for (final JSONObject item : matching) {
                        final String id = item.optString("id", "");
                        final DlCardLayout card = buildDownloadCard(ctx, pal, item, selectMode[0],
                            selectedIds.contains(id), expandedIds.contains(id), host,
                            new View.OnClickListener() {
                                @Override
                                public void onClick(View v) {
                                    if (selectMode[0]) {
                                        if (selectedIds.contains(id)) selectedIds.remove(id);
                                        else selectedIds.add(id);
                                        v.animate().scaleX(0.95f).scaleY(0.95f).setDuration(90L).withEndAction(new Runnable() {
                                            @Override public void run() {
                                                v.animate().scaleX(1f).scaleY(1f).setDuration(140L).start();
                                                renderHolder[0].run();
                                            }
                                        }).start();
                                    } else {
                                        String st = item.optString("status", "");
                                        if ("completed".equals(st)) {
                                            host.closeAll();
                                            NMSettingsStore.pushJsToWebView("try{window.__NM_OPEN_OFFLINE_ITEM__&&window.__NM_OPEN_OFFLINE_ITEM__(" + JSONObject.quote(id) + ");}catch(e){}");
                                        } else {
                                            if (expandedIds.contains(id)) expandedIds.remove(id);
                                            else expandedIds.add(id);
                                            animateDrawerToggle(ctx, findDlCard(v), expandedIds.contains(id));
                                        }
                                    }
                                }
                            },
                            new View.OnLongClickListener() {
                                @Override
                                public boolean onLongClick(View v) {
                                    selectMode[0] = true;
                                    selectedIds.add(id);
                                    v.animate().scaleX(0.94f).scaleY(0.94f).setDuration(100L).withEndAction(new Runnable() {
                                        @Override public void run() {
                                            v.animate().scaleX(1f).scaleY(1f).setDuration(150L).start();
                                            renderHolder[0].run();
                                        }
                                    }).start();
                                    return true;
                                }
                            },
                            new View.OnClickListener() {
                                @Override
                                public void onClick(View v) {
                                    NMSettingsWidgets.playIconBounce(v);
                                    String st = item.optString("status", "");
                                    if ("downloading".equals(st)) NMDownloadManager.pauseDownload(id);
                                    else NMDownloadManager.resumeDownload(id);
                                    lastSig[0] = "";
                                    MAIN.postDelayed(renderHolder[0], 60L);
                                }
                            },
                            new View.OnClickListener() {
                                @Override
                                public void onClick(View v) {
                                    NMSettingsWidgets.playIconBounce(v);
                                    if (expandedIds.contains(id)) expandedIds.remove(id);
                                    else expandedIds.add(id);
                                    animateDrawerToggle(ctx, findDlCard(v), expandedIds.contains(id));
                                }
                            }
                        );
                        contentArea.addView(card);
                    }
                }

                MAIN.removeCallbacks(pollHolder[0]);
                if (root.isAttachedToWindow()) {
                    MAIN.postDelayed(pollHolder[0], hasActive ? 600L : 2000L);
                }
            }
        };

        pollHolder[0] = new Runnable() {
            @Override
            public void run() {
                if (root.isAttachedToWindow() && root.getVisibility() == View.VISIBLE) {
                    renderHolder[0].run();
                }
            }
        };

        root.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
            @Override public void onViewAttachedToWindow(View v) { renderHolder[0].run(); }
            @Override public void onViewDetachedFromWindow(View v) { MAIN.removeCallbacks(pollHolder[0]); }
        });

        root.addView(host.buildTopBar("Downloads", false, 1,
            new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (searchBox.getVisibility() == View.VISIBLE) {
                        searchBox.animate().alpha(0f).translationY(-NMSettingsWidgets.dpf(ctx, 8f)).setDuration(150L)
                            .withEndAction(new Runnable() { @Override public void run() { searchBox.setVisibility(View.GONE); searchBox.setAlpha(1f); searchBox.setTranslationY(0f); } }).start();
                        searchBox.setText("");
                        searchQuery[0] = "";
                        renderHolder[0].run();
                    } else {
                        searchBox.setVisibility(View.VISIBLE);
                        searchBox.setAlpha(0f);
                        searchBox.setTranslationY(-NMSettingsWidgets.dpf(ctx, 8f));
                        searchBox.animate().alpha(1f).translationY(0f).setDuration(200L).setInterpolator(new DecelerateInterpolator(2f)).start();
                        searchBox.requestFocus();
                    }
                }
            },
            new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    host.showDropdown(v, new String[]{selectMode[0] ? "Exit Select Mode" : "Select Items", "Download Settings", "Delete All"}, new Runnable[]{
                        new Runnable() { @Override public void run() { selectMode[0] = !selectMode[0]; selectedIds.clear(); renderHolder[0].run(); } },
                        new Runnable() { @Override public void run() { host.pushPage("dl_settings", buildDownloadSettingsPage(ctx, pal, host)); } },
                        new Runnable() { @Override public void run() { NMDownloadManager.deleteDownloads("ALL"); selectedIds.clear(); selectMode[0] = false; renderHolder[0].run(); } }
                    });
                }
            }, null));

        LinearLayout.LayoutParams sblp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sblp.setMargins(hp, NMSettingsWidgets.dp(ctx, 4), hp, NMSettingsWidgets.dp(ctx, 8));
        root.addView(searchBox, sblp);
        searchBox.addTextChangedListener(new android.text.TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {
                searchQuery[0] = s != null ? s.toString().trim().toLowerCase(Locale.US) : "";
                renderHolder[0].run();
            }
            @Override public void afterTextChanged(android.text.Editable s) {}
        });

        NMSettingsWidgets.GlassSegmentedTabs tabs = new NMSettingsWidgets.GlassSegmentedTabs(ctx, new String[]{"Movies", "Series"}, pal);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 44));
        tlp.setMargins(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 10));
        root.addView(tabs, tlp);
        tabs.setOnTabSelectListener(new NMSettingsWidgets.GlassSegmentedTabs.OnTabSelectListener() {
            @Override
            public void onSelect(int index) {
                curTab[0] = index;
                renderHolder[0].run();
                NMSettingsWidgets.playStaggeredEntrance(contentArea, 0);
            }
        });

        root.addView(actionBar);

        cancelSelBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { selectMode[0] = false; selectedIds.clear(); renderHolder[0].run(); }
        });
        delSelBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                if (selectedIds.isEmpty()) return;
                final JSONArray ids = new JSONArray();
                for (String s : selectedIds) ids.put(s);
                // Animated slide-out of selected cards before deleting
                int count = contentArea.getChildCount();
                int delay = 0;
                for (int i = 0; i < count; i++) {
                    View child = contentArea.getChildAt(i);
                    Object tag = child.getTag();
                    if (tag instanceof String && selectedIds.contains(tag)) {
                        child.animate().translationX(child.getWidth() * 0.85f).alpha(0f)
                            .setStartDelay(delay).setDuration(220L)
                            .setInterpolator(new DecelerateInterpolator(2.0f)).start();
                        delay += 35;
                    }
                }
                MAIN.postDelayed(new Runnable() {
                    @Override public void run() {
                        NMDownloadManager.deleteDownloads(ids.toString());
                        selectedIds.clear();
                        selectMode[0] = false;
                        renderHolder[0].run();
                    }
                }, Math.min(360L, 220L + delay));
            }
        });

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        contentArea.setPadding(hp, 0, hp, NMSettingsWidgets.dp(ctx, 48));
        renderHolder[0].run();
        sv.addView(contentArea);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private static final class DlCardLayout extends LinearLayout {
        ImageView posterView;
        TextView subTxt;
        TextView speedTxt;
        TextView etaTxt;
        View progFill;
        TextView kvDownloaded;
        TextView kvRemaining;
        TextView kvSpeedEta;
        LinearLayout drawerWrap;
        View expIconView;
        android.animation.ValueAnimator drawerAnim;
        boolean isExpanded;
        DlCardLayout(Context c) { super(c); }
    }

    private static DlCardLayout findDlCard(View v) {
        View cur = v;
        while (cur != null) {
            if (cur instanceof DlCardLayout) return (DlCardLayout) cur;
            android.view.ViewParent p = cur.getParent();
            cur = (p instanceof View) ? (View) p : null;
        }
        return null;
    }

    private static void animateDrawerToggle(final Context ctx, final DlCardLayout card, final boolean expand) {
        if (card == null || card.drawerWrap == null) return;
        card.isExpanded = expand;
        if (card.expIconView != null) {
            card.expIconView.animate().cancel();
            card.expIconView.animate()
                .rotation(expand ? 180f : 0f)
                .setDuration(300L)
                .setInterpolator(new DecelerateInterpolator(2.2f))
                .start();
        }
        if (card.drawerAnim != null) {
            card.drawerAnim.cancel();
            card.drawerAnim = null;
        }
        final LinearLayout dw = card.drawerWrap;
        final ViewGroup.LayoutParams rawLp = dw.getLayoutParams();
        if (expand) {
            int availW = Math.max(1, card.getWidth() - card.getPaddingLeft() - card.getPaddingRight());
            if (availW <= 1) availW = ctx.getResources().getDisplayMetrics().widthPixels - NMSettingsWidgets.dp(ctx, 56);
            dw.measure(
                View.MeasureSpec.makeMeasureSpec(availW, View.MeasureSpec.EXACTLY),
                View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED)
            );
            final int targetH = Math.max(NMSettingsWidgets.dp(ctx, 90), dw.getMeasuredHeight());
            rawLp.height = 0;
            dw.setLayoutParams(rawLp);
            dw.setAlpha(0f);
            dw.setTranslationY(-NMSettingsWidgets.dpf(ctx, 8f));
            dw.setVisibility(View.VISIBLE);
            android.animation.ValueAnimator anim = android.animation.ValueAnimator.ofInt(0, targetH);
            anim.setDuration(320L);
            if (Build.VERSION.SDK_INT >= 21) {
                anim.setInterpolator(new android.view.animation.PathInterpolator(0.22f, 1f, 0.36f, 1f));
            } else {
                anim.setInterpolator(new DecelerateInterpolator(2.4f));
            }
            anim.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(android.animation.ValueAnimator va) {
                    int h = (int) va.getAnimatedValue();
                    float f = va.getAnimatedFraction();
                    rawLp.height = h;
                    dw.setLayoutParams(rawLp);
                    dw.setAlpha(Math.min(1f, f * 1.15f));
                    dw.setTranslationY(-NMSettingsWidgets.dpf(ctx, 8f) * (1f - f));
                }
            });
            anim.addListener(new android.animation.AnimatorListenerAdapter() {
                @Override public void onAnimationEnd(android.animation.Animator animation) {
                    rawLp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    dw.setLayoutParams(rawLp);
                    dw.setAlpha(1f);
                    dw.setTranslationY(0f);
                    card.drawerAnim = null;
                }
            });
            card.drawerAnim = anim;
            anim.start();
        } else {
            final int startH = dw.getHeight() > 0 ? dw.getHeight() : NMSettingsWidgets.dp(ctx, 130);
            android.animation.ValueAnimator anim = android.animation.ValueAnimator.ofInt(startH, 0);
            anim.setDuration(260L);
            anim.setInterpolator(new DecelerateInterpolator(2.1f));
            anim.addUpdateListener(new android.animation.ValueAnimator.AnimatorUpdateListener() {
                @Override public void onAnimationUpdate(android.animation.ValueAnimator va) {
                    int h = (int) va.getAnimatedValue();
                    float f = va.getAnimatedFraction();
                    rawLp.height = h;
                    dw.setLayoutParams(rawLp);
                    dw.setAlpha(1f - f);
                    dw.setTranslationY(-NMSettingsWidgets.dpf(ctx, 6f) * f);
                }
            });
            anim.addListener(new android.animation.AnimatorListenerAdapter() {
                @Override public void onAnimationEnd(android.animation.Animator animation) {
                    dw.setVisibility(View.GONE);
                    rawLp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                    dw.setLayoutParams(rawLp);
                    dw.setAlpha(0f);
                    dw.setTranslationY(0f);
                    card.drawerAnim = null;
                }
            });
            card.drawerAnim = anim;
            anim.start();
        }
    }

    private static String formatEtaHuman(long sec) {
        if (sec <= 0L) return "Calculating ETA...";
        long h = sec / 3600L;
        long m = (sec % 3600L) / 60L;
        long s = sec % 60L;
        if (h > 0) return h + "h " + m + "m left";
        if (m > 0) return m + "m " + s + "s left";
        return s + "s left";
    }

    private static String formatOttName(String ott) {
        String k = ott != null ? ott.toLowerCase(Locale.US) : "nf";
        if ("pv".equals(k) || "prime".equals(k)) return "Prime Video";
        if ("dp".equals(k) || "hotstar".equals(k) || "disney".equals(k)) return "Disney+";
        if ("jc".equals(k) || "jiocinema".equals(k)) return "JioCinema";
        if ("hl".equals(k) || "hulu".equals(k)) return "Hulu";
        if ("ap".equals(k) || "apple".equals(k)) return "Apple TV+";
        return "Netflix";
    }

    private static LinearLayout makeKvCell(Context ctx, String key, TextView valView, NMSettingsWidgets.ThemePalette pal) {
        LinearLayout cell = new LinearLayout(ctx);
        cell.setOrientation(LinearLayout.VERTICAL);
        TextView k = new TextView(ctx);
        k.setText(key);
        k.setTextSize(10.5f);
        k.setTypeface(Typeface.DEFAULT_BOLD);
        k.setLetterSpacing(0.05f);
        k.setTextColor(pal.textMuted);
        cell.addView(k);
        valView.setTextSize(13f);
        valView.setTypeface(Typeface.DEFAULT_BOLD);
        valView.setTextColor(pal.textPrimary);
        valView.setMaxLines(1);
        valView.setEllipsize(TextUtils.TruncateAt.END);
        valView.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, 0);
        cell.addView(valView);
        return cell;
    }

    private static void addKvPairRow(Context ctx, LinearLayout parent,
                                     String k1, TextView v1, String k2, TextView v2,
                                     NMSettingsWidgets.ThemePalette pal) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = NMSettingsWidgets.dp(ctx, 8);

        LinearLayout left = makeKvCell(ctx, k1, v1, pal);
        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        row.addView(left, llp);

        LinearLayout right = makeKvCell(ctx, k2, v2, pal);
        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        qlp.leftMargin = NMSettingsWidgets.dp(ctx, 10);
        row.addView(right, qlp);

        parent.addView(row, rlp);
    }

    private static String[] buildPosterCandidates(Context ctx, JSONObject it) {
        String id = it.optString("id", "");
        String postId = it.optString("postId", "");
        if (postId.isEmpty()) postId = id;
        String ott = it.optString("ott", "nf").toLowerCase(Locale.US);
        List<String> list = new ArrayList<>();
        if (!id.isEmpty()) {
            java.io.File lp = new java.io.File(new java.io.File(ctx.getFilesDir(), "nm_downloads/" + id), "poster.jpg");
            if (lp.exists() && lp.length() > 100) {
                list.add("file://" + lp.getAbsolutePath());
            }
        }
        String vp = it.optString("vPoster", "");
        String hp = it.optString("poster", "");
        boolean isPv = "pv".equals(ott) || "prime".equals(ott);
        boolean isDp = "dp".equals(ott) || "hs".equals(ott) || "hotstar".equals(ott) || "disney".equals(ott);
        if (!postId.isEmpty()) {
            if (isPv) {
                list.add("https://imgcdn.kim/pv/341/" + postId + ".jpg");
                list.add("https://imgcdn.kim/poster/341/" + postId + ".jpg");
            } else if (isDp) {
                list.add("https://imgcdn.kim/hs/v/166/" + postId + ".jpg");
            }
        }
        if (!vp.isEmpty()) list.add(vp);
        if (!hp.isEmpty()) list.add(hp);
        if (!postId.isEmpty()) {
            list.add("https://imgcdn.kim/poster/341/" + postId + ".jpg");
            list.add("https://imgcdn.kim/nf/v/200/" + postId + ".jpg");
            list.add("https://imgcdn.kim/poster/v/" + postId + ".jpg");
            list.add("https://imgcdn.kim/poster/h/" + postId + ".jpg");
        }
        return list.toArray(new String[0]);
    }

    private static void updateDownloadCardInPlace(Context ctx, NMSettingsWidgets.ThemePalette pal, DlCardLayout card, JSONObject it) {
        if (card.posterView != null && card.posterView.getDrawable() == null) {
            NMSettingsStore.loadImageAsync(card.posterView, buildPosterCandidates(ctx, it));
        }
        String status = it.optString("status", "");
        boolean isDone = "completed".equals(status);
        boolean isPaused = "paused".equals(status);
        boolean isWaitNet = isPaused && it.optBoolean("waitingNetwork", false);
        boolean isErr = "error".equals(status);
        long dlBytes = Math.max(0L, it.optLong("downloadedBytes", 0L));
        long estBytes = Math.max(dlBytes, it.optLong("estTotalBytes", 0L));
        long remBytes = isDone ? 0L : Math.max(0L, estBytes - dlBytes);
        long spdBps = Math.max(0L, it.optLong("speedBps", 0L));
        long etaSec = Math.max(0L, it.optLong("etaSec", 0L));
        int doneSeg = it.optInt("completedSegs", 0);
        int totSeg = Math.max(1, it.optInt("totalSegs", 1));
        int pct = isDone ? 100
            : (estBytes > 0 ? (int) Math.min(99L, (dlBytes * 100L) / estBytes) : (int) Math.min(99, (doneSeg * 100) / totSeg));

        String qLbl = it.optString("qualityLabel", "HD");
        String aLbl = it.optString("audioLabel", "Original");
        if (card.subTxt != null) {
            card.subTxt.setText(isDone
                ? (qLbl + " \u2022 " + aLbl + " \u2022 " + formatBytes(dlBytes))
                : (formatBytes(dlBytes) + (estBytes > 0 ? (" / " + formatBytes(estBytes)) : "") + " (" + pct + "%)"));
        }
        if (card.speedTxt != null) {
            String stTxt = isDone ? "Offline Ready"
                : (isWaitNet ? it.optString("errorMsg", "Waiting for network")
                : (isPaused ? "Paused"
                : (isErr ? it.optString("errorMsg", "Failed")
                : (formatBytes(spdBps) + "/s"))));
            card.speedTxt.setText(stTxt);
            card.speedTxt.setTextColor("downloading".equals(status) ? 0xFF4ADE80
                : (isWaitNet ? 0xFFFBBF24 : (isErr ? 0xFFF87171 : pal.textSecondary)));
        }
        if (card.etaTxt != null) {
            card.etaTxt.setText("downloading".equals(status) ? formatEtaHuman(etaSec) : "");
        }
        if (card.progFill != null) {
            LinearLayout.LayoutParams flp = (LinearLayout.LayoutParams) card.progFill.getLayoutParams();
            flp.weight = Math.max(1f, pct);
            card.progFill.setLayoutParams(flp);
            View parent = (View) card.progFill.getParent();
            if (parent instanceof LinearLayout) {
                LinearLayout trk = (LinearLayout) parent;
                if (trk.getChildCount() >= 2) {
                    LinearLayout.LayoutParams elp = (LinearLayout.LayoutParams) trk.getChildAt(1).getLayoutParams();
                    elp.weight = Math.max(0f, 100f - flp.weight);
                    trk.getChildAt(1).setLayoutParams(elp);
                }
            }
        }
        if (card.kvDownloaded != null) card.kvDownloaded.setText(formatBytes(dlBytes));
        if (card.kvRemaining != null) card.kvRemaining.setText(estBytes > 0 ? formatBytes(remBytes) : "Estimating...");
        if (card.kvSpeedEta != null) {
            card.kvSpeedEta.setText(isWaitNet ? it.optString("errorMsg", "Waiting for network")
                : (isPaused ? "Paused"
                : (isErr ? "Error"
                : (formatBytes(spdBps) + "/s \u2022 " + formatEtaHuman(etaSec)))));
        }
    }

    private static DlCardLayout buildDownloadCard(final Context ctx, NMSettingsWidgets.ThemePalette pal,
                                                  final JSONObject it, boolean selectMode, boolean selected, boolean expanded,
                                                  Host host, View.OnClickListener onClick,
                                                  View.OnLongClickListener onLongClick,
                                                  View.OnClickListener onTogglePause,
                                                  View.OnClickListener onToggleExpand) {
        final String id = it.optString("id", "");
        String status = it.optString("status", "");
        boolean isDone = "completed".equals(status);

        DlCardLayout card = new DlCardLayout(ctx);
        NMSettingsWidgets.attachPressAnim(card, 0.985f);
        card.setTag(id);
        card.setOrientation(LinearLayout.VERTICAL);
        int border = selected ? 0xFFE50914 : pal.cardStroke;
        int fill = selected ? 0x33E50914 : pal.cardFill;
        card.setBackground(NMSettingsWidgets.makeGlassShape(ctx, fill, border, 18f));
        int p = NMSettingsWidgets.dp(ctx, 12);
        card.setPadding(p, p, p, p);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.bottomMargin = NMSettingsWidgets.dp(ctx, 10);
        card.setLayoutParams(clp);
        card.setOnClickListener(onClick);
        card.setOnLongClickListener(onLongClick);

        LinearLayout top = new LinearLayout(ctx);
        top.setOrientation(LinearLayout.HORIZONTAL);
        top.setGravity(Gravity.CENTER_VERTICAL);

        if (selectMode) {
            NMSettingsWidgets.GlassRadioDot dot = new NMSettingsWidgets.GlassRadioDot(ctx);
            dot.setRadioSelected(selected);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 24), NMSettingsWidgets.dp(ctx, 24));
            dlp.rightMargin = NMSettingsWidgets.dp(ctx, 10);
            top.addView(dot, dlp);
        }

        ImageView poster = new ImageView(ctx);
        card.posterView = poster;
        poster.setScaleType(ImageView.ScaleType.CENTER_CROP);
        poster.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFF1F242D, 0x22FFFFFF, 11f));
        if (Build.VERSION.SDK_INT >= 21) poster.setClipToOutline(true);
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 60), NMSettingsWidgets.dp(ctx, 84));
        ilp.rightMargin = NMSettingsWidgets.dp(ctx, 12);
        top.addView(poster, ilp);

        NMSettingsStore.loadImageAsync(poster, buildPosterCandidates(ctx, it));

        LinearLayout info = new LinearLayout(ctx);
        info.setOrientation(LinearLayout.VERTICAL);

        TextView ttl = new TextView(ctx);
        ttl.setText(it.optString("title", "Download"));
        ttl.setTextSize(15.5f);
        ttl.setTypeface(Typeface.DEFAULT_BOLD);
        ttl.setTextColor(pal.textPrimary);
        ttl.setMaxLines(2);
        ttl.setEllipsize(TextUtils.TruncateAt.END);
        info.addView(ttl);

        card.subTxt = new TextView(ctx);
        card.subTxt.setTextSize(12.5f);
        card.subTxt.setTextColor(pal.textSecondary);
        card.subTxt.setPadding(0, NMSettingsWidgets.dp(ctx, 3), 0, 0);
        info.addView(card.subTxt);

        if (!isDone) {
            LinearLayout track = new LinearLayout(ctx);
            track.setOrientation(LinearLayout.HORIZONTAL);
            track.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0x26FFFFFF, 0x00000000, 3f));
            LinearLayout.LayoutParams trlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 5));
            trlp.topMargin = NMSettingsWidgets.dp(ctx, 7);
            card.progFill = new View(ctx);
            card.progFill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFFE50914, 0x00000000, 3f));
            track.addView(card.progFill, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));
            track.addView(new View(ctx), new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 99f));
            info.addView(track, trlp);
        }

        LinearLayout statsRow = new LinearLayout(ctx);
        statsRow.setOrientation(LinearLayout.HORIZONTAL);
        statsRow.setPadding(0, NMSettingsWidgets.dp(ctx, 5), 0, 0);
        card.speedTxt = new TextView(ctx);
        card.speedTxt.setTextSize(12f);
        card.speedTxt.setTypeface(Typeface.DEFAULT_BOLD);
        statsRow.addView(card.speedTxt, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        card.etaTxt = new TextView(ctx);
        card.etaTxt.setTextSize(12f);
        card.etaTxt.setTextColor(pal.textSecondary);
        statsRow.addView(card.etaTxt);
        info.addView(statsRow);

        top.addView(info, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        if (!selectMode && !isDone) {
            LinearLayout ctrls = new LinearLayout(ctx);
            ctrls.setOrientation(LinearLayout.VERTICAL);
            ctrls.setGravity(Gravity.CENTER_HORIZONTAL);
            LinearLayout.LayoutParams cl = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            cl.leftMargin = NMSettingsWidgets.dp(ctx, 8);

            FrameLayout pBtn = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(pBtn, 0.86f);
            pBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 18f));
            int ico = "downloading".equals(status) ? NMSettingsWidgets.VectorIconView.ICON_PAUSE : NMSettingsWidgets.VectorIconView.ICON_PLAY;
            pBtn.addView(new NMSettingsWidgets.VectorIconView(ctx, ico, pal.textPrimary),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 16), Gravity.CENTER));
            pBtn.setOnClickListener(onTogglePause);
            ctrls.addView(pBtn, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 35), NMSettingsWidgets.dp(ctx, 35)));

            FrameLayout expBtn = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(expBtn, 0.86f);
            expBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 18f));
            NMSettingsWidgets.VectorIconView expIco = new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_CHEV_DOWN, pal.textPrimary);
            card.expIconView = expIco;
            expIco.setRotation(expanded ? 180f : 0f);
            expBtn.addView(expIco, new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 16), Gravity.CENTER));
            expBtn.setOnClickListener(onToggleExpand);
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 35), NMSettingsWidgets.dp(ctx, 35));
            elp.topMargin = NMSettingsWidgets.dp(ctx, 6);
            ctrls.addView(expBtn, elp);

            top.addView(ctrls, cl);
        } else if (!selectMode && isDone) {
            FrameLayout pBtn = new FrameLayout(ctx);
            NMSettingsWidgets.attachPressAnim(pBtn, 0.86f);
            pBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 18f));
            pBtn.addView(new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_PLAY, pal.textPrimary),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 16), Gravity.CENTER));
            pBtn.setOnClickListener(onClick);
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 36), NMSettingsWidgets.dp(ctx, 36));
            plp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
            top.addView(pBtn, plp);
        }

        card.addView(top);

        // Full-details expandable 2x3 drawer matching v3.7.0 (animated in-place via drawerWrap)
        if (!isDone) {
            LinearLayout drawerWrap = new LinearLayout(ctx);
            drawerWrap.setOrientation(LinearLayout.VERTICAL);
            drawerWrap.setClipChildren(true);
            drawerWrap.setClipToPadding(true);
            drawerWrap.setVisibility(expanded ? View.VISIBLE : View.GONE);
            drawerWrap.setAlpha(expanded ? 1f : 0f);
            card.drawerWrap = drawerWrap;
            card.isExpanded = expanded;

            View div = new View(ctx);
            div.setBackgroundColor(pal.dividerColor);
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, NMSettingsWidgets.dp(ctx, 1)));
            dlp.topMargin = NMSettingsWidgets.dp(ctx, 10);
            dlp.bottomMargin = NMSettingsWidgets.dp(ctx, 2);
            drawerWrap.addView(div, dlp);

            card.kvDownloaded = new TextView(ctx);
            card.kvRemaining = new TextView(ctx);
            card.kvSpeedEta = new TextView(ctx);
            TextView kvQual = new TextView(ctx);
            kvQual.setText(it.optString("qualityLabel", "HD"));
            TextView kvLang = new TextView(ctx);
            kvLang.setText(it.optString("audioLabel", "Original"));
            TextView kvOtt = new TextView(ctx);
            kvOtt.setText(formatOttName(it.optString("ott", "nf")));

            addKvPairRow(ctx, drawerWrap, "DOWNLOADED", card.kvDownloaded, "REMAINING", card.kvRemaining, pal);
            addKvPairRow(ctx, drawerWrap, "SPEED & ETA", card.kvSpeedEta, "QUALITY", kvQual, pal);
            addKvPairRow(ctx, drawerWrap, "LANGUAGE", kvLang, "PLATFORM", kvOtt, pal);
            card.addView(drawerWrap, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        updateDownloadCardInPlace(ctx, pal, card, it);
        return card;
    }

    public static View buildDownloadSettingsPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(host.buildTopBar("Download Settings", false, 2, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        boolean initWifi = true, initCell = true;
        try {
            JSONObject obj = new JSONObject(NMDownloadManager.getDownloadNetworkPrefsJson());
            initWifi = obj.optBoolean("allowWifi", true);
            initCell = obj.optBoolean("allowCellular", true);
        } catch (Throwable ignored) {}
        final boolean[] st = new boolean[]{initWifi, initCell};

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(host.createSectionHeader("NETWORK", pal));
        LinearLayout card = host.createGroupCard(pal);

        final TextView[] subs = new TextView[2];
        final NMSettingsWidgets.GlassSwitch[] sws = new NMSettingsWidgets.GlassSwitch[2];

        LinearLayout wifiRow = host.createIconRow(NMSettingsWidgets.VectorIconView.ICON_WIFI,
            0xFF0A66FF, 0xFF0051D5, "Download with Wi-Fi",
            st[0] ? "Enabled - Allow downloads over Wi-Fi" : "Disabled - Downloads pause on Wi-Fi",
            false, pal, null);
        subs[0] = findSubtitleText(wifiRow);
        sws[0] = new NMSettingsWidgets.GlassSwitch(ctx);
        sws[0].setChecked(st[0], false, false);
        wifiRow.addView(sws[0]);
        card.addView(wifiRow);
        host.addDivider(card, pal);

        LinearLayout cellRow = host.createIconRow(NMSettingsWidgets.VectorIconView.ICON_SIGNAL,
            0xFF10B95F, 0xFF059669, "Download with Mobile Data",
            st[1] ? "Enabled - Allow downloads over cellular data" : "Disabled - Downloads wait for Wi-Fi",
            false, pal, null);
        subs[1] = findSubtitleText(cellRow);
        sws[1] = new NMSettingsWidgets.GlassSwitch(ctx);
        sws[1].setChecked(st[1], false, false);
        cellRow.addView(sws[1]);
        card.addView(cellRow);

        final Runnable persist = new Runnable() {
            @Override public void run() {
                try {
                    JSONObject req = new JSONObject();
                    req.put("allowWifi", st[0]);
                    req.put("allowCellular", st[1]);
                    NMDownloadManager.setDownloadNetworkPrefsJson(req.toString());
                    if (subs[0] != null) subs[0].setText(st[0] ? "Enabled - Allow downloads over Wi-Fi" : "Disabled - Downloads pause on Wi-Fi");
                    if (subs[1] != null) subs[1].setText(st[1] ? "Enabled - Allow downloads over cellular data" : "Disabled - Downloads wait for Wi-Fi");
                } catch (Throwable ignored) {}
            }
        };

        sws[0].setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override public void onToggle(boolean c) { st[0] = c; persist.run(); }
        });
        wifiRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { sws[0].setChecked(!sws[0].isChecked(), true, true); }
        });
        sws[1].setOnToggleListener(new NMSettingsWidgets.GlassSwitch.OnToggleListener() {
            @Override public void onToggle(boolean c) { st[1] = c; persist.run(); }
        });
        cellRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { sws[1].setChecked(!sws[1].isChecked(), true, true); }
        });

        body.addView(card);
        TextView note = new TextView(ctx);
        note.setText("Active downloads will automatically pause when using a disabled network type and resume automatically once an allowed connection becomes available.");
        note.setTextSize(13f);
        note.setLineSpacing(NMSettingsWidgets.dpf(ctx, 3f), 1.0f);
        note.setTextColor(pal.textSecondary);
        note.setPadding(NMSettingsWidgets.dp(ctx, 6), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 6), 0);
        body.addView(note);

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    public static View buildAppInfoPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        FrameLayout outer = new FrameLayout(ctx);
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(host.buildTopBar("App Info", false, 4, null,
            new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.showDropdown(v, new String[]{"Copy Version"}, new Runnable[]{
                        new Runnable() { @Override public void run() { copyText(ctx, "NetMirror v" + NMSettingsStore.APP_VERSION); } }
                    });
                }
            },
            new View.OnClickListener() {
                @Override public void onClick(View v) { Toast.makeText(ctx, "NetMirror v" + NMSettingsStore.APP_VERSION + " (" + NMSettingsStore.APP_CHANNEL + ")", Toast.LENGTH_SHORT).show(); }
            }));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 2), hp, NMSettingsWidgets.dp(ctx, 112));

        LinearLayout hero = new LinearLayout(ctx);
        hero.setOrientation(LinearLayout.VERTICAL);
        hero.setGravity(Gravity.CENTER_HORIZONTAL);
        hero.setPadding(0, NMSettingsWidgets.dp(ctx, 2), 0, NMSettingsWidgets.dp(ctx, 10));

        FrameLayout logoWrap = new FrameLayout(ctx);
        android.graphics.drawable.GradientDrawable aura = new android.graphics.drawable.GradientDrawable(
            android.graphics.drawable.GradientDrawable.Orientation.TOP_BOTTOM,
            new int[]{0x44E50914, 0x22E50914});
        aura.setGradientType(android.graphics.drawable.GradientDrawable.RADIAL_GRADIENT);
        aura.setGradientRadius(NMSettingsWidgets.dpf(ctx, 50f));
        aura.setColors(new int[]{0x66E50914, 0x18E50914, 0x00E50914});
        logoWrap.setBackground(aura);

        ImageView logo = new ImageView(ctx);
        logo.setScaleType(ImageView.ScaleType.CENTER_CROP);
        Bitmap nBmp = NMSettingsStore.loadAssetBitmap(ctx, "nm_n_logo.jpg");
        if (nBmp != null) logo.setImageBitmap(nBmp);
        logo.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFF0E1015, 0x55FFFFFF, 20f));
        if (Build.VERSION.SDK_INT >= 21) {
            logo.setClipToOutline(true);
            logo.setElevation(NMSettingsWidgets.dpf(ctx, 12f));
        }
        logoWrap.addView(logo, new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 78), NMSettingsWidgets.dp(ctx, 78), Gravity.CENTER));
        logoWrap.setScaleX(0.86f);
        logoWrap.setScaleY(0.86f);
        logoWrap.setAlpha(0f);
        logoWrap.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(340L).setInterpolator(new android.view.animation.OvershootInterpolator(1.2f)).start();
        hero.addView(logoWrap, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 96), NMSettingsWidgets.dp(ctx, 96)));

        TextView appTitle = new TextView(ctx);
        appTitle.setText("NetMirror");
        appTitle.setTextSize(23f);
        appTitle.setTypeface(Typeface.DEFAULT_BOLD);
        appTitle.setTextColor(pal.textPrimary);
        appTitle.setGravity(Gravity.CENTER_HORIZONTAL);
        appTitle.setPadding(0, NMSettingsWidgets.dp(ctx, 8), 0, NMSettingsWidgets.dp(ctx, 3));
        hero.addView(appTitle, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        LinearLayout verLine = new LinearLayout(ctx);
        verLine.setOrientation(LinearLayout.HORIZONTAL);
        verLine.setGravity(Gravity.CENTER);
        TextView verTxt = new TextView(ctx);
        verTxt.setText("Version " + NMSettingsStore.APP_VERSION + " (Build " + NMSettingsStore.APP_BUILD + ")");
        verTxt.setTextSize(14f);
        verTxt.setTypeface(Typeface.DEFAULT_BOLD);
        verTxt.setTextColor(0xFFEF4444);
        verLine.addView(verTxt);

        TextView badge = new TextView(ctx);
        badge.setText("\u2713 " + NMSettingsStore.APP_CHANNEL);
        badge.setTextSize(12f);
        badge.setTypeface(Typeface.DEFAULT_BOLD);
        badge.setTextColor(0xFF22C55E);
        badge.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0x2622C55E, 0x5522C55E, 14f));
        badge.setPadding(NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 4));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        verLine.addView(badge, blp);
        hero.addView(verLine, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        body.addView(hero);

        body.addView(host.createSectionHeader("APPLICATION SPECIFICATIONS", pal));
        LinearLayout card = host.createGroupCard(pal);

        LinearLayout pkgRow = buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_PKG, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Package Name", "app.netmirror.nmv2", pal);
        View pkgDiv = new View(ctx);
        pkgDiv.setBackgroundColor(pal.dividerColor);
        LinearLayout.LayoutParams pdlp = new LinearLayout.LayoutParams(Math.max(1, NMSettingsWidgets.dp(ctx, 1f)), NMSettingsWidgets.dp(ctx, 24));
        pdlp.rightMargin = NMSettingsWidgets.dp(ctx, 10);
        pkgRow.addView(pkgDiv, pdlp);
        FrameLayout copyBtn = new FrameLayout(ctx);
        NMSettingsWidgets.attachPressAnim(copyBtn, 0.86f);
        copyBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 10f));
        copyBtn.addView(new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_COPY, pal.textPrimary),
            new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 17), NMSettingsWidgets.dp(ctx, 17), Gravity.CENTER));
        copyBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { NMSettingsWidgets.playIconBounce(v); copyText(ctx, "app.netmirror.nmv2"); }
        });
        pkgRow.addView(copyBtn, new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 36), NMSettingsWidgets.dp(ctx, 36)));
        card.addView(pkgRow);
        host.addDivider(card, pal);

        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_SDK, 0x2638BDF8, 0x3338BDF8, 0xFF38BDF8,
            "Target SDK", "Android 15 (API 35)", pal));
        host.addDivider(card, pal);
        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_ARCH, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Architecture", "Universal (arm64-v8a, armeabi-v7a, x86, x86_64)", pal));
        host.addDivider(card, pal);
        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_SPEED, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Motion Engine", "60/120 FPS Hardware-Accelerated Compositor", pal));
        host.addDivider(card, pal);
        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_SHIELD, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Ad Policy", "Automated Background Handshake (Zero Intrusive Popups)", pal));
        host.addDivider(card, pal);
        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_LOCK, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Security & Sandbox", "Audited (No screen capture, no mic, zero trackers)", pal));
        host.addDivider(card, pal);
        card.addView(buildAppInfoSpecRow(ctx, NMSettingsWidgets.VectorIconView.ICON_USER, 0xFF282D37, 0x1AFFFFFF, 0xFFD1D5DB,
            "Developer & Maintainer", "smartworldarafath", pal));

        body.addView(card);
        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        outer.addView(root, new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        // Floating Close capsule button matching App Info screenshot
        TextView closePill = new TextView(ctx);
        NMSettingsWidgets.attachPressAnim(closePill, 0.93f);
        closePill.setText("Close");
        closePill.setTextColor(pal.textPrimary);
        closePill.setTextSize(15f);
        closePill.setTypeface(Typeface.DEFAULT_BOLD);
        closePill.setGravity(Gravity.CENTER);
        closePill.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 24f));
        closePill.setPadding(NMSettingsWidgets.dp(ctx, 28), NMSettingsWidgets.dp(ctx, 11), NMSettingsWidgets.dp(ctx, 28), NMSettingsWidgets.dp(ctx, 11));
        closePill.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { host.popPage(); }
        });
        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL);
        clp.bottomMargin = NMSettingsWidgets.dp(ctx, 26);
        outer.addView(closePill, clp);
        return outer;
    }

    public static View buildAppUpdatesPage(final Context ctx, final NMSettingsWidgets.ThemePalette pal, final Host host) {
        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.addView(host.buildTopBar("App Updates", false, 2, null, new View.OnClickListener() {
            @Override public void onClick(View v) {}
        }, null));

        ScrollView sv = new ScrollView(ctx);
        sv.setVerticalScrollBarEnabled(false);
        LinearLayout body = new LinearLayout(ctx);
        body.setOrientation(LinearLayout.VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16);
        body.setPadding(hp, NMSettingsWidgets.dp(ctx, 8), hp, NMSettingsWidgets.dp(ctx, 48));

        body.addView(host.createSectionHeader("INSTALLED VERSION", pal));
        LinearLayout instCard = host.createGroupCard(pal);
        String apkSizeMb = "";
        try {
            if (ctx instanceof Activity) {
                Object br = Class.forName("com.reactnativecommunity.webview.NetMirrorBridge")
                    .getConstructor(Activity.class).newInstance((Activity) ctx);
                Object r = br.getClass().getMethod("getApkSizeMb").invoke(br);
                if (r != null) apkSizeMb = String.valueOf(r);
            }
        } catch (Throwable ignored) {}
        LinearLayout instRow = new LinearLayout(ctx);
        instRow.setOrientation(LinearLayout.HORIZONTAL);
        instRow.setGravity(Gravity.CENTER_VERTICAL);
        instRow.setPadding(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 14), NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 14));

        FrameLayout instIco = new FrameLayout(ctx);
        if (pal.isNothing) {
            android.graphics.drawable.GradientDrawable ntIcoBg = new android.graphics.drawable.GradientDrawable();
            ntIcoBg.setShape(android.graphics.drawable.GradientDrawable.OVAL);
            ntIcoBg.setColor(0x2622C55E);
            ntIcoBg.setStroke(Math.max(2, NMSettingsWidgets.dp(ctx, 1.4f)), 0xFF22C55E);
            instIco.setBackground(ntIcoBg);
            instIco.addView(new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_CHECK, 0xFF4ADE80),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), Gravity.CENTER));
        } else {
            instIco.setBackground(NMSettingsWidgets.makeCircleGradient(0xFF145338, 0xFF0E3F2A));
            instIco.addView(new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_CHECK, 0xFF22C55E),
                new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), Gravity.CENTER));
        }
        LinearLayout.LayoutParams iilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 40), NMSettingsWidgets.dp(ctx, 40));
        iilp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
        instRow.addView(instIco, iilp);

        LinearLayout instCol = new LinearLayout(ctx);
        instCol.setOrientation(LinearLayout.VERTICAL);

        LinearLayout topTitleLine = new LinearLayout(ctx);
        topTitleLine.setOrientation(LinearLayout.HORIZONTAL);
        topTitleLine.setGravity(Gravity.CENTER_VERTICAL);
        TextView verHdr = new TextView(ctx);
        String verText = "NetMirror v" + NMSettingsStore.APP_VERSION;
        verHdr.setText(pal.isNothing ? verText.toUpperCase(java.util.Locale.US) : verText);
        verHdr.setTextSize(pal.isNothing ? 15f : 15.5f);
        verHdr.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        verHdr.setLetterSpacing(pal.isNothing ? 0.05f : 0f);
        verHdr.setTextColor(pal.textPrimary);
        topTitleLine.addView(verHdr, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView badge = new TextView(ctx);
        badge.setText(pal.isNothing ? "\u2713 INSTALLED" : "\u2713 Installed");
        badge.setTextSize(pal.isNothing ? 10.5f : 11.5f);
        badge.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        badge.setLetterSpacing(pal.isNothing ? 0.04f : 0f);
        badge.setTextColor(pal.isNothing ? 0xFF4ADE80 : 0xFF22C55E);
        badge.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.isNothing ? 0x2222C55E : 0x2622C55E, pal.isNothing ? 0x6622C55E : 0x5522C55E, 14f));
        badge.setPadding(NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 3), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 3));
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        topTitleLine.addView(badge, blp);
        instCol.addView(topTitleLine, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        TextView instSub = new TextView(ctx);
        instSub.setText("Currently active build on this device" + (apkSizeMb.isEmpty() ? "" : " \u2022 " + apkSizeMb));
        instSub.setTextSize(12.5f);
        instSub.setTextColor(pal.textSecondary);
        instSub.setMaxLines(1);
        instSub.setEllipsize(TextUtils.TruncateAt.END);
        instSub.setPadding(0, NMSettingsWidgets.dp(ctx, 3), 0, 0);
        instCol.addView(instSub);

        instRow.addView(instCol, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        instCard.addView(instRow);
        body.addView(instCard);

        body.addView(host.createSectionHeader("LATEST RELEASE STATUS", pal));
        final LinearLayout statusCard = host.createGroupCard(pal);
        final LinearLayout statusInner = new LinearLayout(ctx);
        statusInner.setOrientation(LinearLayout.VERTICAL);
        int spPad = NMSettingsWidgets.dp(ctx, 16);
        statusInner.setPadding(spPad, spPad, spPad, spPad);
        statusCard.addView(statusInner);
        body.addView(statusCard);

        final LinearLayout checkBtn = new LinearLayout(ctx);
        checkBtn.setOrientation(LinearLayout.HORIZONTAL);
        checkBtn.setGravity(Gravity.CENTER);
        checkBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, pal.cardFill, pal.cardStroke, 24f));
        LinearLayout.LayoutParams cblp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, NMSettingsWidgets.dp(ctx, 50));
        cblp.topMargin = NMSettingsWidgets.dp(ctx, 14);
        TextView cbTxt = new TextView(ctx);
        cbTxt.setText(pal.isNothing ? "CHECK FOR UPDATES" : "Check for Updates");
        cbTxt.setTextColor(pal.textPrimary);
        cbTxt.setTextSize(pal.isNothing ? 14.5f : 15.5f);
        cbTxt.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
        cbTxt.setLetterSpacing(pal.isNothing ? 0.06f : 0f);
        checkBtn.addView(cbTxt);
        final NMSettingsWidgets.VectorIconView rfIco = new NMSettingsWidgets.VectorIconView(ctx, NMSettingsWidgets.VectorIconView.ICON_REFRESH, pal.textPrimary);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18));
        rlp.leftMargin = NMSettingsWidgets.dp(ctx, 8);
        checkBtn.addView(rfIco, rlp);
        NMSettingsWidgets.attachPressAnim(checkBtn, 0.96f);
        body.addView(checkBtn, cblp);

        final Runnable runCheck = new Runnable() {
            @Override
            public void run() {
                rfIco.animate().rotationBy(360f).setDuration(520L).setInterpolator(new DecelerateInterpolator(2f)).start();
                statusInner.removeAllViews();
                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                ProgressBar pb = new ProgressBar(ctx);
                LinearLayout.LayoutParams pblp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 26), NMSettingsWidgets.dp(ctx, 26));
                pblp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
                row.addView(pb, pblp);
                TextView msg = new TextView(ctx);
                msg.setText("Checking for updates from GitHub...");
                msg.setTextSize(14f);
                msg.setTextColor(pal.textSecondary);
                row.addView(msg);
                statusInner.addView(row);

                new Thread(new Runnable() {
                    @Override
                    public void run() {
                        final String res = NMDownloadManager.checkGithubReleasesNative();
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                statusInner.removeAllViews();
                                try {
                                    JSONObject rel = new JSONObject(res);
                                    if (!rel.optBoolean("ok", false)) {
                                        TextView err = new TextView(ctx);
                                        err.setText(rel.optString("error", "Could not check GitHub releases."));
                                        err.setTextColor(0xFFF87171);
                                        err.setTextSize(13.5f);
                                        statusInner.addView(err);
                                        return;
                                    }
                                    String tag = rel.optString("tag_name", "");
                                    String cleanTag = tag.replaceFirst("^[vV]", "");
                                    int cmp = compareSemver(cleanTag, NMSettingsStore.APP_VERSION);
                                    TextView hdr = new TextView(ctx);
                                    String hdrText = cmp > 0 ? ("Update Available: " + tag) : ("You're up to date (" + tag + ")");
                                    hdr.setText(pal.isNothing ? hdrText.toUpperCase(java.util.Locale.US) : hdrText);
                                    hdr.setTextSize(pal.isNothing ? 14.5f : 15.5f);
                                    hdr.setTypeface(pal.isNothing ? NMSettingsWidgets.getNothingTypeface(ctx) : Typeface.DEFAULT_BOLD);
                                    hdr.setLetterSpacing(pal.isNothing ? 0.05f : 0f);
                                    hdr.setTextColor(cmp > 0 ? 0xFF22C55E : pal.textPrimary);
                                    statusInner.addView(hdr);

                                    String relBody = rel.optString("body", "");
                                    if (!relBody.isEmpty()) {
                                        final TextView b = new TextView(ctx);
                                        b.setText(relBody);
                                        b.setTextSize(13f);
                                        b.setTextColor(pal.textSecondary);
                                        b.setMaxLines(6);
                                        b.setEllipsize(TextUtils.TruncateAt.END);
                                        b.setPadding(0, NMSettingsWidgets.dp(ctx, 8), 0, 0);
                                        statusInner.addView(b);

                                        final TextView moreBtn = new TextView(ctx);
                                        moreBtn.setText("Show full changelog");
                                        moreBtn.setTextSize(12.5f);
                                        moreBtn.setTypeface(Typeface.DEFAULT_BOLD);
                                        moreBtn.setTextColor(0xFF60A5FA);
                                        moreBtn.setPadding(0, NMSettingsWidgets.dp(ctx, 6), 0, 0);
                                        final boolean[] expandedLog = new boolean[]{false};
                                        moreBtn.setOnClickListener(new View.OnClickListener() {
                                            @Override public void onClick(View v) {
                                                expandedLog[0] = !expandedLog[0];
                                                b.setMaxLines(expandedLog[0] ? Integer.MAX_VALUE : 6);
                                                b.setEllipsize(expandedLog[0] ? null : TextUtils.TruncateAt.END);
                                                moreBtn.setText(expandedLog[0] ? "Show less" : "Show full changelog");
                                            }
                                        });
                                        statusInner.addView(moreBtn);
                                    }

                                    if (cmp > 0 && ctx instanceof Activity) {
                                        JSONArray assets = rel.optJSONArray("assets");
                                        String apkUrl = "";
                                        if (assets != null && assets.length() > 0) {
                                            apkUrl = assets.optJSONObject(0).optString("browser_download_url", "");
                                        }
                                        final String dlUrl = apkUrl;
                                        TextView updBtn = new TextView(ctx);
                                        NMSettingsWidgets.attachPressAnim(updBtn, 0.96f);
                                        updBtn.setText("Download & Install " + tag);
                                        updBtn.setTextColor(0xFFFFFFFF);
                                        updBtn.setTypeface(Typeface.DEFAULT_BOLD);
                                        updBtn.setGravity(Gravity.CENTER);
                                        updBtn.setBackground(NMSettingsWidgets.makeGlassShape(ctx, 0xFF16A34A, 0x44FFFFFF, 18f));
                                        updBtn.setPadding(NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 10), NMSettingsWidgets.dp(ctx, 16), NMSettingsWidgets.dp(ctx, 10));
                                        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                                        ulp.topMargin = NMSettingsWidgets.dp(ctx, 12);
                                        updBtn.setOnClickListener(new View.OnClickListener() {
                                            @Override public void onClick(View v) {
                                                if (!dlUrl.isEmpty()) {
                                                    NMUpdateManager.handleUpdateClick((Activity) ctx, dlUrl);
                                                } else {
                                                    NMUpdateManager.checkNowAndPrompt((Activity) ctx, true);
                                                }
                                            }
                                        });
                                        statusInner.addView(updBtn, ulp);
                                    }
                                } catch (Throwable ignored) {}
                            }
                        });
                    }
                }, "nm-native-upd-chk").start();
            }
        };

        checkBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { runCheck.run(); }
        });
        runCheck.run();

        sv.addView(body);
        root.addView(sv, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));
        return root;
    }

    private static LinearLayout buildAppInfoSpecRow(Context ctx, int iconType, int boxFill, int boxStroke, int iconTint, String title, String sub, NMSettingsWidgets.ThemePalette pal) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16), vp = NMSettingsWidgets.dp(ctx, 11);
        row.setPadding(hp, vp, hp, vp);

        FrameLayout icoBg = new FrameLayout(ctx);
        icoBg.setBackground(NMSettingsWidgets.makeGlassShape(ctx, boxFill, boxStroke, 10f));
        icoBg.addView(new NMSettingsWidgets.VectorIconView(ctx, iconType, iconTint),
            new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), Gravity.CENTER));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 38), NMSettingsWidgets.dp(ctx, 38));
        ilp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
        row.addView(icoBg, ilp);

        LinearLayout txt = new LinearLayout(ctx);
        txt.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(ctx);
        t.setText(title);
        t.setTextSize(15.5f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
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

    private static LinearLayout buildSpecRow(Context ctx, int iconType, int c1, int c2, String title, String sub, NMSettingsWidgets.ThemePalette pal) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        int hp = NMSettingsWidgets.dp(ctx, 16), vp = NMSettingsWidgets.dp(ctx, 14);
        row.setPadding(hp, vp, hp, vp);

        FrameLayout icoBg = new FrameLayout(ctx);
        icoBg.setBackground(NMSettingsWidgets.makeCircleGradient(c1, c2));
        icoBg.addView(new NMSettingsWidgets.VectorIconView(ctx, iconType, 0xFFFFFFFF),
            new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 18), NMSettingsWidgets.dp(ctx, 18), Gravity.CENTER));
        LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, 36), NMSettingsWidgets.dp(ctx, 36));
        ilp.rightMargin = NMSettingsWidgets.dp(ctx, 14);
        row.addView(icoBg, ilp);

        LinearLayout txt = new LinearLayout(ctx);
        txt.setOrientation(LinearLayout.VERTICAL);
        TextView t = new TextView(ctx);
        t.setText(title);
        t.setTextSize(15.5f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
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

    private static View buildEmptyState(Context ctx, NMSettingsWidgets.ThemePalette pal,
                                        int iconType, int iconTint, String title, String desc) {
        LinearLayout wrap = new LinearLayout(ctx);
        wrap.setOrientation(LinearLayout.VERTICAL);
        wrap.setGravity(Gravity.CENTER);
        wrap.setPadding(NMSettingsWidgets.dp(ctx, 28), NMSettingsWidgets.dp(ctx, 72), NMSettingsWidgets.dp(ctx, 28), NMSettingsWidgets.dp(ctx, 48));

        boolean isBookmark = (iconType == NMSettingsWidgets.VectorIconView.ICON_BOOKMARK);
        boolean isDownload = (iconType == NMSettingsWidgets.VectorIconView.ICON_DOWNLOAD);
        int boxDp = isDownload ? 74 : 64;
        float radiusDp = isBookmark ? 32f : (isDownload ? 20f : 18f);

        FrameLayout box = new FrameLayout(ctx);
        android.graphics.drawable.GradientDrawable boxGlow = new android.graphics.drawable.GradientDrawable();
        boxGlow.setCornerRadius(NMSettingsWidgets.dpf(ctx, radiusDp));
        boxGlow.setColor(pal.cardFill);
        boxGlow.setStroke(Math.max(1, NMSettingsWidgets.dp(ctx, 1f)), pal.pillStroke);
        android.graphics.drawable.GradientDrawable innerTint = new android.graphics.drawable.GradientDrawable();
        innerTint.setGradientType(android.graphics.drawable.GradientDrawable.RADIAL_GRADIENT);
        innerTint.setGradientRadius(NMSettingsWidgets.dpf(ctx, 36f));
        int glowCol = (0x30 << 24) | (iconTint & 0x00FFFFFF);
        innerTint.setColors(new int[]{glowCol, 0x00000000});
        box.setBackground(new android.graphics.drawable.LayerDrawable(new android.graphics.drawable.Drawable[]{boxGlow, innerTint}));
        box.addView(new NMSettingsWidgets.VectorIconView(ctx, iconType, iconTint),
            new FrameLayout.LayoutParams(NMSettingsWidgets.dp(ctx, isDownload ? 30 : 28), NMSettingsWidgets.dp(ctx, isDownload ? 30 : 28), Gravity.CENTER));
        box.setScaleX(0.82f);
        box.setScaleY(0.82f);
        box.setAlpha(0f);
        box.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(360L).setInterpolator(new android.view.animation.OvershootInterpolator(1.3f)).start();
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(NMSettingsWidgets.dp(ctx, boxDp), NMSettingsWidgets.dp(ctx, boxDp));
        blp.bottomMargin = NMSettingsWidgets.dp(ctx, 16);
        wrap.addView(box, blp);

        TextView t = new TextView(ctx);
        t.setText(title);
        t.setTextSize(18f);
        t.setTypeface(Typeface.DEFAULT_BOLD);
        t.setTextColor(pal.textPrimary);
        t.setGravity(Gravity.CENTER);
        wrap.addView(t);

        TextView d = new TextView(ctx);
        d.setText(desc);
        d.setTextSize(13.5f);
        d.setTextColor(pal.textSecondary);
        d.setGravity(Gravity.CENTER);
        d.setPadding(0, NMSettingsWidgets.dp(ctx, 8), 0, 0);
        wrap.addView(d);
        return wrap;
    }

    private static TextView findSubtitleText(LinearLayout row) {
        for (int i = 0; i < row.getChildCount(); i++) {
            View c = row.getChildAt(i);
            if (c instanceof LinearLayout && ((LinearLayout) c).getChildCount() >= 2) {
                View sub = ((LinearLayout) c).getChildAt(1);
                if (sub instanceof TextView) return (TextView) sub;
            }
        }
        return null;
    }

    private static void copyText(Context ctx, String text) {
        try {
            ClipboardManager cm = (ClipboardManager) ctx.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) cm.setPrimaryClip(ClipData.newPlainText("NetMirror", text));
            Toast.makeText(ctx, "Copied: " + text, Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
    }

    public static String formatBytes(long bytes) {
        if (bytes <= 0) return "0 MB";
        if (bytes >= 1073741824L) {
            return String.format(Locale.US, "%.2f GB", bytes / 1073741824.0);
        }
        if (bytes >= 1048576L) {
            return String.format(Locale.US, "%.1f MB", bytes / 1048576.0);
        }
        return String.format(Locale.US, "%d KB", Math.max(1L, bytes / 1024L));
    }

    private static int compareSemver(String a, String b) {
        String[] pa = a.split("[^0-9]+");
        String[] pb = b.split("[^0-9]+");
        int n = Math.max(pa.length, pb.length);
        for (int i = 0; i < n; i++) {
            int va = i < pa.length && !pa[i].isEmpty() ? Integer.parseInt(pa[i]) : 0;
            int vb = i < pb.length && !pb[i].isEmpty() ? Integer.parseInt(pb[i]) : 0;
            if (va != vb) return va > vb ? 1 : -1;
        }
        return 0;
    }
}
