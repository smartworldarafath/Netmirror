package com.reactnativecommunity.webview;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.OvershootInterpolator;
import android.view.animation.PathInterpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/**
 * Hardware-accelerated native widgets & vector icon drawables matching the 19
 * NetMirror Settings UI screens with 60/90/120fps touch feedback and zero DOM/WebView overhead.
 */
public final class NMSettingsWidgets {
    private NMSettingsWidgets() {}

    public static int dp(Context ctx, float dpVal) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 2.75f;
        return Math.round(dpVal * d);
    }

    public static float dpf(Context ctx, float dpVal) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 2.75f;
        return dpVal * d;
    }

    /** Palette adapts cleanly across Dark, AMOLED, Light, and Nothing OS modes. */
    public static final class ThemePalette {
        public final boolean isLight;
        public final boolean isAmoled;
        public final boolean isNothing;
        public final int accentColor;
        public final int textPrimary;
        public final int textSecondary;
        public final int textMuted;
        public final int cardFill;
        public final int cardStroke;
        public final int dividerColor;
        public final int pillFill;
        public final int pillStroke;
        public final int dropdownFill;

        public ThemePalette(boolean isLight, boolean isAmoled) {
            this(isLight, isAmoled, false);
        }

        public ThemePalette(boolean isLight, boolean isAmoled, boolean isNothing) {
            this.isLight = isLight;
            this.isAmoled = isAmoled;
            this.isNothing = isNothing;
            if (isNothing && !isLight) {
                accentColor = 0xFFD71921;
                textPrimary = 0xFFFFFFFF;
                textSecondary = 0xFF9CA3AF;
                textMuted = 0xFF71717A;
                cardFill = 0xCC121214;
                cardStroke = 0x24FFFFFF;
                dividerColor = 0x26FFFFFF;
                pillFill = 0xD91C1C1F;
                pillStroke = 0x28FFFFFF;
                dropdownFill = 0xF5121214;
            } else if (isNothing) {
                accentColor = 0xFFD71921;
                textPrimary = 0xFF111111;
                textSecondary = 0xFF52525B;
                textMuted = 0xFF71717A;
                cardFill = 0xF5FFFFFF;
                cardStroke = 0x1F000000;
                dividerColor = 0x1A000000;
                pillFill = 0xFFE4E4E7;
                pillStroke = 0x24000000;
                dropdownFill = 0xFFFFFFFF;
            } else if (isLight) {
                accentColor = 0xFFE50914;
                textPrimary = 0xFF0F172A;
                textSecondary = 0xFF525866;
                textMuted = 0xFF7B8392;
                cardFill = 0xDDFDFEFF;
                cardStroke = 0x220F172A;
                dividerColor = 0x160F172A;
                pillFill = 0xDCE6EBF2;
                pillStroke = 0x260F172A;
                dropdownFill = 0xF5FFFFFF;
            } else if (isAmoled) {
                accentColor = 0xFFE50914;
                textPrimary = 0xFFF5F7FA;
                textSecondary = 0xFF9EA6B2;
                textMuted = 0xFF707884;
                cardFill = 0xCC111317;
                cardStroke = 0x28FFFFFF;
                dividerColor = 0x18FFFFFF;
                pillFill = 0xCC181B22;
                pillStroke = 0x3AFFFFFF;
                dropdownFill = 0xEE181B22;
            } else {
                accentColor = 0xFFE50914;
                textPrimary = 0xFFF5F7FA;
                textSecondary = 0xFFA5ADB9;
                textMuted = 0xFF7B8390;
                cardFill = 0x521E1619;
                cardStroke = 0x36FFFFFF;
                dividerColor = 0x1EFFFFFF;
                pillFill = 0x58241B1E;
                pillStroke = 0x46FFFFFF;
                dropdownFill = 0xDE1B1417;
            }
        }
    }

    private static android.graphics.Typeface sNothingTypeface = null;

    /** Loads bundled dot-matrix pixel font (DotGothic16) for Nothing OS UI with safe fallback. */
    public static android.graphics.Typeface getNothingTypeface(Context ctx) {
        if (sNothingTypeface != null) return sNothingTypeface;
        if (ctx != null) {
            try {
                sNothingTypeface = android.graphics.Typeface.createFromAsset(ctx.getAssets(), "fonts/ndot.ttf");
                if (sNothingTypeface != null) return sNothingTypeface;
            } catch (Throwable ignored) {}
        }
        sNothingTypeface = android.graphics.Typeface.MONOSPACE;
        return sNothingTypeface;
    }

    public static volatile boolean sIsLiteMode = false;
    private static String sCachedBackdropKey = null;
    private static Bitmap sCachedBackdropBmp = null;

    /** Creates (and caches) the ambient radial dark/amoled/light/nothing canvas backdrop once per size/theme. */
    public static Drawable createBackdropDrawable(Context ctx, int w, int h, ThemePalette pal) {
        if (pal.isNothing && !pal.isLight) {
            int bw = Math.max(360, Math.min(720, w > 0 ? w / 2 : 540));
            int bh = Math.max(720, Math.min(1440, h > 0 ? h / 2 : 1080));
            String key = bw + "x" + bh + "_n_k";
            if (key.equals(sCachedBackdropKey) && sCachedBackdropBmp != null && !sCachedBackdropBmp.isRecycled()) {
                return new android.graphics.drawable.BitmapDrawable(ctx.getResources(), sCachedBackdropBmp);
            }
            Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bmp);
            c.drawColor(0xFF000000);

            Paint gp = new Paint(Paint.ANTI_ALIAS_FLAG);
            gp.setShader(new RadialGradient(bw * 0.80f, bh * 0.14f, bw * 0.90f,
                new int[]{0x2CD71921, 0x00D71921}, null, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, bw, bh, gp);

            gp.setShader(new RadialGradient(bw * 0.18f, bh * 0.78f, bw * 0.80f,
                new int[]{0x1FD71921, 0x00D71921}, null, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, bw, bh, gp);

            // Subtle Nothing technical drafting grid with intersection crosshairs
            int step = Math.max(48, bw / 9);
            Paint lineP = new Paint();
            lineP.setColor(0x11FFFFFF);
            lineP.setStrokeWidth(1f);
            lineP.setPathEffect(new android.graphics.DashPathEffect(new float[]{4f, 5f}, 0f));
            for (int x = 0; x < bw; x += step) {
                c.drawLine(x, 0, x, bh, lineP);
            }
            for (int y = 0; y < bh; y += step) {
                c.drawLine(0, y, bw, y, lineP);
            }
            Paint crossP = new Paint();
            crossP.setColor(0x28FFFFFF);
            crossP.setStrokeWidth(1.5f);
            for (int x = 0; x < bw; x += step) {
                for (int y = 0; y < bh; y += step) {
                    c.drawLine(x - 4f, y, x + 4f, y, crossP);
                    c.drawLine(x, y - 4f, x, y + 4f, crossP);
                }
            }
            sCachedBackdropKey = key;
            sCachedBackdropBmp = bmp;
            return new android.graphics.drawable.BitmapDrawable(ctx.getResources(), bmp);
        }
        if (pal.isNothing) {
            return new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{0xFFF4F4F6, 0xFFEFEFF2, 0xFFF4F4F6}
            );
        }
        if (pal.isLight) {
            GradientDrawable gd = new GradientDrawable(
                GradientDrawable.Orientation.TL_BR,
                new int[]{0xFFF4F6FA, 0xFFEAF0F6, 0xFFF4F5F8}
            );
            return gd;
        }
        if (pal.isAmoled) {
            return new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{0xFF000000, 0xFF020406, 0xFF000000}
            );
        }
        // New Default UI: Obsidian canvas (#080607) with rich ambient crimson radial glows
        if (sIsLiteMode) {
            return new GradientDrawable(
                GradientDrawable.Orientation.TL_BR,
                new int[]{0xFF1A070B, 0xFF080607, 0xFF140609}
            );
        }
        int bw = Math.max(240, Math.min(540, w > 0 ? w / 2 : 360));
        int bh = Math.max(480, Math.min(1080, h > 0 ? h / 2 : 760));
        String dKey = bw + "x" + bh + "_d_k";
        if (dKey.equals(sCachedBackdropKey) && sCachedBackdropBmp != null && !sCachedBackdropBmp.isRecycled()) {
            return new BitmapDrawable(ctx.getResources(), sCachedBackdropBmp);
        }
        Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        c.drawColor(0xFF080607);

        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new RadialGradient(bw * 0.86f, bh * 0.08f, bw * 0.98f,
            new int[]{0x96990C18, 0x00990C18}, null, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, bw, bh, p);

        p.setShader(new RadialGradient(bw * 0.52f, bh * 0.90f, bw * 0.95f,
            new int[]{0x728A0C16, 0x008A0C16}, null, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, bw, bh, p);

        p.setShader(new RadialGradient(bw * 0.15f, bh * 0.45f, bw * 0.78f,
            new int[]{0x3E7A0A14, 0x007A0A14}, null, Shader.TileMode.CLAMP));
        c.drawRect(0, 0, bw, bh, p);

        sCachedBackdropKey = dKey;
        sCachedBackdropBmp = bmp;
        return new BitmapDrawable(ctx.getResources(), bmp);
    }

    /** Hardware-accelerated dashed horizontal divider (zero LAYER_TYPE_SOFTWARE). */
    public static final class DashedDividerView extends View {
        private final Paint paint = new Paint();
        private final float dashPx;
        private final float gapPx;

        public DashedDividerView(Context ctx, int color) {
            super(ctx);
            paint.setColor(color);
            paint.setStyle(Paint.Style.FILL);
            this.dashPx = dpf(ctx, 3f);
            this.gapPx = dpf(ctx, 4f);
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = Math.max(1f, getHeight());
            float step = dashPx + gapPx;
            for (float x = 0f; x < w; x += step) {
                float end = Math.min(x + dashPx, w);
                c.drawRect(x, 0f, end, h, paint);
            }
        }
    }

    public static GradientDrawable makeGlassShape(Context ctx, int fillColor, int strokeColor, float radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setShape(GradientDrawable.RECTANGLE);
        gd.setCornerRadius(dpf(ctx, radiusDp));
        gd.setColor(fillColor);
        gd.setStroke(Math.max(1, dp(ctx, 0.8f)), strokeColor);
        return gd;
    }

    public static GradientDrawable makeCircleGradient(int topLeftColor, int bottomRightColor) {
        GradientDrawable gd = new GradientDrawable(
            GradientDrawable.Orientation.TL_BR,
            new int[]{topLeftColor, bottomRightColor}
        );
        gd.setShape(GradientDrawable.OVAL);
        return gd;
    }

    /** Crisp vector icon view drawn with Android Path/Canvas so every icon matches the 19 screenshots. */
    public static final class VectorIconView extends View {
        public static final int ICON_GEAR = 1;
        public static final int ICON_CHEV_LEFT = 2;
        public static final int ICON_CHEV_RIGHT = 3;
        public static final int ICON_SEARCH = 4;
        public static final int ICON_DOTS_V = 5;
        public static final int ICON_DOTS_H = 6;
        public static final int ICON_INFO = 7;
        public static final int ICON_LIBRARY = 8;
        public static final int ICON_DOWNLOAD = 9;
        public static final int ICON_APPEARANCE = 10;
        public static final int ICON_PALETTE = 11;
        public static final int ICON_QUALITY = 12;
        public static final int ICON_UPDATES = 13;
        public static final int ICON_BOLT = 14;
        public static final int ICON_BETA = 15;
        public static final int ICON_CLOCK = 16;
        public static final int ICON_HEART = 17;
        public static final int ICON_BOOKMARK = 18;
        public static final int ICON_WIFI = 19;
        public static final int ICON_SIGNAL = 20;
        public static final int ICON_TARGET = 21;
        public static final int ICON_CLOSE = 22;
        public static final int ICON_COPY = 23;
        public static final int ICON_REFRESH = 24;
        public static final int ICON_PKG = 25;
        public static final int ICON_SDK = 26;
        public static final int ICON_ARCH = 27;
        public static final int ICON_SPEED = 28;
        public static final int ICON_SHIELD = 29;
        public static final int ICON_LOCK = 30;
        public static final int ICON_USER = 31;
        public static final int ICON_CHECK = 32;
        public static final int ICON_PLAY = 33;
        public static final int ICON_PAUSE = 34;
        public static final int ICON_TRASH = 35;
        public static final int ICON_CHEV_DOWN = 36;
        public static final int ICON_FEEDBACK = 37;

        private final int iconType;
        private int tintColor;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        public VectorIconView(Context ctx, int iconType, int tintColor) {
            super(ctx);
            this.iconType = iconType;
            this.tintColor = tintColor;
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            fillPaint.setStyle(Paint.Style.FILL);
        }

        public void setTintColor(int color) {
            this.tintColor = color;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            super.onDraw(c);
            float w = getWidth();
            float h = getHeight();
            if (w <= 0 || h <= 0) return;
            float s = Math.min(w, h) / 24f;
            float cx = w * 0.5f;
            float cy = h * 0.5f;
            c.save();
            c.translate(cx - 12f * s, cy - 12f * s);
            c.scale(s, s);
            paint.setColor(tintColor);
            fillPaint.setColor(tintColor);
            paint.setStrokeWidth(2.0f);

            switch (iconType) {
                case ICON_CHEV_LEFT: {
                    Path p = new Path();
                    p.moveTo(15f, 6f);
                    p.lineTo(9f, 12f);
                    p.lineTo(15f, 18f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_CHEV_RIGHT: {
                    Path p = new Path();
                    p.moveTo(9.5f, 7f);
                    p.lineTo(14.5f, 12f);
                    p.lineTo(9.5f, 17f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_SEARCH: {
                    c.drawCircle(10.5f, 10.5f, 6.2f, paint);
                    c.drawLine(15.2f, 15.2f, 19.5f, 19.5f, paint);
                    break;
                }
                case ICON_DOTS_V: {
                    c.drawCircle(12f, 6.2f, 1.55f, fillPaint);
                    c.drawCircle(12f, 12f, 1.55f, fillPaint);
                    c.drawCircle(12f, 17.8f, 1.55f, fillPaint);
                    break;
                }
                case ICON_DOTS_H: {
                    c.drawCircle(6.2f, 12f, 1.55f, fillPaint);
                    c.drawCircle(12f, 12f, 1.55f, fillPaint);
                    c.drawCircle(17.8f, 12f, 1.55f, fillPaint);
                    break;
                }
                case ICON_GEAR: {
                    c.drawCircle(12f, 12f, 3.2f, paint);
                    for (int i = 0; i < 8; i++) {
                        double a = i * Math.PI / 4.0;
                        float x1 = 12f + (float) Math.cos(a) * 5.6f;
                        float y1 = 12f + (float) Math.sin(a) * 5.6f;
                        float x2 = 12f + (float) Math.cos(a) * 8.4f;
                        float y2 = 12f + (float) Math.sin(a) * 8.4f;
                        c.drawLine(x1, y1, x2, y2, paint);
                    }
                    c.drawCircle(12f, 12f, 6.3f, paint);
                    break;
                }
                case ICON_INFO: {
                    c.drawCircle(12f, 12f, 9f, paint);
                    c.drawCircle(12f, 8.2f, 1.15f, fillPaint);
                    c.drawLine(12f, 11.4f, 12f, 16.6f, paint);
                    break;
                }
                case ICON_LIBRARY: {
                    c.drawRoundRect(new RectF(5.5f, 5.5f, 18.5f, 18.5f), 2.5f, 2.5f, fillPaint);
                    Paint cutout = new Paint(Paint.ANTI_ALIAS_FLAG);
                    cutout.setColor(0xFFFF4D1A);
                    c.drawRect(7.5f, 8.5f, 11.5f, 12.2f, cutout);
                    c.drawLine(13f, 9.5f, 16.8f, 9.5f, cutout);
                    c.drawLine(7.5f, 14.3f, 16.8f, 14.3f, cutout);
                    break;
                }
                case ICON_DOWNLOAD: {
                    c.drawLine(12f, 4.5f, 12f, 14.5f, paint);
                    Path arr = new Path();
                    arr.moveTo(8f, 10.8f);
                    arr.lineTo(12f, 14.8f);
                    arr.lineTo(16f, 10.8f);
                    c.drawPath(arr, paint);
                    Path tray = new Path();
                    tray.moveTo(4.5f, 15.5f);
                    tray.lineTo(4.5f, 18.5f);
                    tray.lineTo(19.5f, 18.5f);
                    tray.lineTo(19.5f, 15.5f);
                    c.drawPath(tray, paint);
                    break;
                }
                case ICON_APPEARANCE: {
                    c.drawCircle(12f, 12f, 4.0f, fillPaint);
                    for (int i = 0; i < 8; i++) {
                        double a = i * Math.PI / 4.0;
                        float x1 = 12f + (float) Math.cos(a) * 6.5f;
                        float y1 = 12f + (float) Math.sin(a) * 6.5f;
                        float x2 = 12f + (float) Math.cos(a) * 9.0f;
                        float y2 = 12f + (float) Math.sin(a) * 9.0f;
                        c.drawLine(x1, y1, x2, y2, paint);
                    }
                    break;
                }
                case ICON_PALETTE: {
                    c.drawCircle(12f, 12f, 8.5f, paint);
                    c.drawCircle(9.2f, 9.5f, 1.3f, fillPaint);
                    c.drawCircle(14.6f, 9.5f, 1.3f, fillPaint);
                    c.drawCircle(8.6f, 14f, 1.3f, fillPaint);
                    c.drawCircle(14.5f, 14.5f, 1.8f, paint);
                    break;
                }
                case ICON_QUALITY: {
                    c.drawRoundRect(new RectF(4.5f, 5.5f, 18.5f, 18.5f), 3f, 3f, paint);
                    Path tri = new Path();
                    tri.moveTo(9.8f, 9.2f);
                    tri.lineTo(14.8f, 12f);
                    tri.lineTo(9.8f, 14.8f);
                    tri.close();
                    c.drawPath(tri, paint);
                    break;
                }
                case ICON_UPDATES:
                case ICON_REFRESH: {
                    RectF arc = new RectF(5f, 5f, 19f, 19f);
                    c.drawArc(arc, -150f, 140f, false, paint);
                    c.drawArc(arc, 30f, 140f, false, paint);
                    Path a1 = new Path();
                    a1.moveTo(16.2f, 6.2f);
                    a1.lineTo(18.8f, 8.5f);
                    a1.lineTo(15.4f, 9.5f);
                    c.drawPath(a1, paint);
                    Path a2 = new Path();
                    a2.moveTo(7.8f, 17.8f);
                    a2.lineTo(5.2f, 15.5f);
                    a2.lineTo(8.6f, 14.5f);
                    c.drawPath(a2, paint);
                    break;
                }
                case ICON_BOLT: {
                    Path p = new Path();
                    p.moveTo(13.2f, 3.8f);
                    p.lineTo(6.8f, 13.0f);
                    p.lineTo(11.6f, 13.0f);
                    p.lineTo(10.8f, 20.2f);
                    p.lineTo(17.2f, 11.0f);
                    p.lineTo(12.4f, 11.0f);
                    p.close();
                    c.drawPath(p, fillPaint);
                    break;
                }
                case ICON_BETA: {
                    Path p = new Path();
                    p.moveTo(9.5f, 4.5f);
                    p.lineTo(14.5f, 4.5f);
                    p.moveTo(10.5f, 4.5f);
                    p.lineTo(10.5f, 10f);
                    p.lineTo(6.0f, 18.2f);
                    p.lineTo(18.0f, 18.2f);
                    p.lineTo(13.5f, 10f);
                    p.lineTo(13.5f, 4.5f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_CLOCK: {
                    c.drawCircle(12f, 12f, 8.5f, paint);
                    c.drawLine(12f, 7.5f, 12f, 12f, paint);
                    c.drawLine(12f, 12f, 15.2f, 13.8f, paint);
                    break;
                }
                case ICON_HEART: {
                    Path p = new Path();
                    p.moveTo(12f, 19.2f);
                    p.cubicTo(6f, 15f, 4f, 11f, 4f, 8.4f);
                    p.cubicTo(4f, 5.8f, 6.2f, 4.5f, 8.4f, 4.5f);
                    p.cubicTo(10.1f, 4.5f, 11.4f, 5.4f, 12f, 6.6f);
                    p.cubicTo(12.6f, 5.4f, 13.9f, 4.5f, 15.6f, 4.5f);
                    p.cubicTo(17.8f, 4.5f, 20f, 5.8f, 20f, 8.4f);
                    p.cubicTo(20f, 11f, 18f, 15f, 12f, 19.2f);
                    p.close();
                    c.drawPath(p, fillPaint);
                    break;
                }
                case ICON_BOOKMARK: {
                    Path p = new Path();
                    p.moveTo(6.8f, 4.5f);
                    p.lineTo(17.2f, 4.5f);
                    p.lineTo(17.2f, 19.5f);
                    p.lineTo(12f, 15.6f);
                    p.lineTo(6.8f, 19.5f);
                    p.close();
                    c.drawPath(p, fillPaint);
                    break;
                }
                case ICON_WIFI: {
                    c.drawArc(new RectF(4.5f, 7.2f, 19.5f, 22.2f), -135f, 90f, false, paint);
                    c.drawArc(new RectF(7.6f, 10.6f, 16.4f, 19.4f), -135f, 90f, false, paint);
                    c.drawCircle(12f, 17.6f, 1.4f, fillPaint);
                    break;
                }
                case ICON_SIGNAL: {
                    c.drawLine(7.5f, 17.5f, 7.5f, 14.0f, paint);
                    c.drawLine(12f, 17.5f, 12f, 10.2f, paint);
                    c.drawLine(16.5f, 17.5f, 16.5f, 6.5f, paint);
                    break;
                }
                case ICON_TARGET: {
                    c.drawCircle(12f, 12f, 8.5f, paint);
                    c.drawCircle(12f, 12f, 4.2f, paint);
                    c.drawCircle(12f, 12f, 1.3f, fillPaint);
                    break;
                }
                case ICON_CLOSE: {
                    c.drawLine(6.5f, 6.5f, 17.5f, 17.5f, paint);
                    c.drawLine(17.5f, 6.5f, 6.5f, 17.5f, paint);
                    break;
                }
                case ICON_COPY: {
                    c.drawRoundRect(new RectF(8.5f, 8.5f, 18.5f, 18.5f), 2f, 2f, paint);
                    Path p = new Path();
                    p.moveTo(6.5f, 15.5f);
                    p.lineTo(5.5f, 15.5f);
                    p.lineTo(5.5f, 5.5f);
                    p.lineTo(15.5f, 5.5f);
                    p.lineTo(15.5f, 6.5f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_PKG: {
                    // 3D wireframe hexagon package cube
                    Path p = new Path();
                    p.moveTo(12f, 4.2f);
                    p.lineTo(18.8f, 8.0f);
                    p.lineTo(18.8f, 16.0f);
                    p.lineTo(12f, 19.8f);
                    p.lineTo(5.2f, 16.0f);
                    p.lineTo(5.2f, 8.0f);
                    p.close();
                    c.drawPath(p, paint);
                    c.drawLine(5.2f, 8.0f, 12f, 11.8f, paint);
                    c.drawLine(18.8f, 8.0f, 12f, 11.8f, paint);
                    c.drawLine(12f, 11.8f, 12f, 19.8f, paint);
                    break;
                }
                case ICON_ARCH: {
                    // CPU microchip with pins on all 4 sides
                    c.drawRoundRect(new RectF(7.2f, 7.2f, 16.8f, 16.8f), 1.6f, 1.6f, paint);
                    c.drawRoundRect(new RectF(10.0f, 10.0f, 14.0f, 14.0f), 0.8f, 0.8f, paint);
                    float[] pins = new float[]{10f, 14f};
                    for (float pos : pins) {
                        c.drawLine(pos, 4.5f, pos, 7.2f, paint);
                        c.drawLine(pos, 16.8f, pos, 19.5f, paint);
                        c.drawLine(4.5f, pos, 7.2f, pos, paint);
                        c.drawLine(16.8f, pos, 19.5f, pos, paint);
                    }
                    break;
                }
                case ICON_SDK: {
                    // Android robot head silhouette (dome + antennae + eyes)
                    Path dome = new Path();
                    dome.addArc(new RectF(5.5f, 8.2f, 18.5f, 20.4f), 180f, 180f);
                    dome.close();
                    c.drawPath(dome, fillPaint);
                    c.drawLine(8.2f, 6.2f, 9.8f, 9.0f, paint);
                    c.drawLine(15.8f, 6.2f, 14.2f, 9.0f, paint);
                    Paint eye = new Paint(Paint.ANTI_ALIAS_FLAG);
                    eye.setColor(0xFF0A66C2);
                    c.drawCircle(9.8f, 11.8f, 0.95f, eye);
                    c.drawCircle(14.2f, 11.8f, 0.95f, eye);
                    break;
                }
                case ICON_SHIELD: {
                    Path p = new Path();
                    p.moveTo(12f, 4.4f);
                    p.lineTo(18.2f, 7.0f);
                    p.lineTo(18.2f, 12.0f);
                    p.cubicTo(18.2f, 15.8f, 15.2f, 18.4f, 12f, 19.6f);
                    p.cubicTo(8.8f, 18.4f, 5.8f, 15.8f, 5.8f, 12.0f);
                    p.lineTo(5.8f, 7.0f);
                    p.close();
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_LOCK: {
                    c.drawRoundRect(new RectF(6.2f, 10.6f, 17.8f, 19.0f), 2.2f, 2.2f, paint);
                    c.drawArc(new RectF(8.6f, 5.2f, 15.4f, 14.0f), 180f, 180f, false, paint);
                    c.drawLine(8.6f, 9.6f, 8.6f, 10.6f, paint);
                    c.drawLine(15.4f, 9.6f, 15.4f, 10.6f, paint);
                    break;
                }
                case ICON_USER: {
                    c.drawCircle(12f, 8.4f, 3.1f, paint);
                    c.drawArc(new RectF(6.2f, 13.6f, 17.8f, 21.8f), 195f, 150f, false, paint);
                    break;
                }
                case ICON_SPEED: {
                    c.drawArc(new RectF(5.2f, 5.6f, 18.8f, 19.2f), 145f, 250f, false, paint);
                    c.drawLine(12f, 13.0f, 15.6f, 9.4f, paint);
                    c.drawCircle(12f, 13.0f, 1.3f, fillPaint);
                    break;
                }
                case ICON_CHECK: {
                    paint.setStrokeWidth(2.4f);
                    Path p = new Path();
                    p.moveTo(6.5f, 12.2f);
                    p.lineTo(10.5f, 16.2f);
                    p.lineTo(17.8f, 7.8f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_PLAY: {
                    Path p = new Path();
                    p.moveTo(7.5f, 5.5f);
                    p.lineTo(18.5f, 12f);
                    p.lineTo(7.5f, 18.5f);
                    p.close();
                    c.drawPath(p, fillPaint);
                    break;
                }
                case ICON_PAUSE: {
                    c.drawRoundRect(new RectF(7f, 5.5f, 10.5f, 18.5f), 1f, 1f, fillPaint);
                    c.drawRoundRect(new RectF(13.5f, 5.5f, 17f, 18.5f), 1f, 1f, fillPaint);
                    break;
                }
                case ICON_TRASH: {
                    c.drawLine(5.5f, 7.5f, 18.5f, 7.5f, paint);
                    c.drawLine(9.5f, 5f, 14.5f, 5f, paint);
                    c.drawRoundRect(new RectF(7f, 7.5f, 17f, 19f), 1.5f, 1.5f, paint);
                    break;
                }
                case ICON_CHEV_DOWN: {
                    Path p = new Path();
                    p.moveTo(6.5f, 9.5f);
                    p.lineTo(12f, 15.0f);
                    p.lineTo(17.5f, 9.5f);
                    c.drawPath(p, paint);
                    break;
                }
                case ICON_FEEDBACK: {
                    Path p = new Path();
                    p.moveTo(4.5f, 6.5f);
                    p.lineTo(19.5f, 6.5f);
                    p.lineTo(19.5f, 16.0f);
                    p.lineTo(10.0f, 16.0f);
                    p.lineTo(6.0f, 19.5f);
                    p.lineTo(6.0f, 16.0f);
                    p.lineTo(4.5f, 16.0f);
                    p.close();
                    c.drawPath(p, paint);
                    c.drawLine(8.5f, 10.2f, 15.5f, 10.2f, paint);
                    c.drawLine(8.5f, 13.0f, 13.2f, 13.0f, paint);
                    break;
                }
                default:
                    break;
            }
            c.restore();
        }
    }

    /** iOS-style pill toggle switch with smooth hardware thumb transition. */
    public static final class GlassSwitch extends View {
        private boolean checked = false;
        private float animFrac = 0f;
        private int onColor = 0xFF10C858;
        private final Paint trackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private OnToggleListener listener;
        private ValueAnimator animator;

        public interface OnToggleListener {
            void onToggle(boolean isChecked);
        }

        public GlassSwitch(Context ctx) {
            super(ctx);
            thumbPaint.setColor(0xFFFFFFFF);
            shadowPaint.setColor(0x33000000);
            setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    setChecked(!checked, true, true);
                }
            });
        }

        public void setOnColor(int color) {
            this.onColor = color;
            invalidate();
        }

        public void setOnToggleListener(OnToggleListener l) {
            this.listener = l;
        }

        public boolean isChecked() {
            return checked;
        }

        public void setChecked(boolean value, boolean animate, boolean notify) {
            if (this.checked == value) return;
            this.checked = value;
            if (animator != null) animator.cancel();
            if (!animate) {
                animFrac = value ? 1f : 0f;
                invalidate();
            } else {
                animator = ValueAnimator.ofFloat(animFrac, value ? 1f : 0f);
                animator.setDuration(200L);
                animator.setInterpolator(new DecelerateInterpolator(2.0f));
                animator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override
                    public void onAnimationUpdate(ValueAnimator a) {
                        animFrac = (Float) a.getAnimatedValue();
                        invalidate();
                    }
                });
                animator.start();
            }
            if (notify && listener != null) {
                listener.onToggle(this.checked);
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(dp(getContext(), 54), dp(getContext(), 32));
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = getHeight();
            float pad = dpf(getContext(), 2.5f);
            RectF track = new RectF(0, 0, w, h);
            float radius = h * 0.5f;
            int offColor = 0xFF474C56;
            trackPaint.setColor(lerpColor(offColor, onColor, animFrac));
            c.drawRoundRect(track, radius, radius, trackPaint);

            float thumbW = dpf(getContext(), 29f);
            float thumbH = h - pad * 2f;
            float left = pad + (w - pad * 2f - thumbW) * animFrac;
            RectF sh = new RectF(left, pad + dpf(getContext(), 1f), left + thumbW, pad + thumbH + dpf(getContext(), 1f));
            c.drawRoundRect(sh, thumbH * 0.5f, thumbH * 0.5f, shadowPaint);
            RectF th = new RectF(left, pad, left + thumbW, pad + thumbH);
            c.drawRoundRect(th, thumbH * 0.5f, thumbH * 0.5f, thumbPaint);
        }
    }

    /** Crisp radio indicator matching the 19 screenshots (red fill + white center dot when selected). */
    public static final class GlassRadioDot extends View {
        private boolean selected = false;
        private float dotScale = 0f;
        private ValueAnimator dotAnim;
        private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        public GlassRadioDot(Context ctx) {
            super(ctx);
            ringPaint.setStyle(Paint.Style.STROKE);
            fillPaint.setStyle(Paint.Style.FILL);
        }

        public void setRadioSelected(boolean sel) {
            if (this.selected == sel) return;
            this.selected = sel;
            if (dotAnim != null) dotAnim.cancel();
            if (isAttachedToWindow()) {
                dotAnim = ValueAnimator.ofFloat(dotScale, sel ? 1f : 0f);
                dotAnim.setDuration(sel ? 240L : 170L);
                dotAnim.setInterpolator(sel ? new OvershootInterpolator(1.6f) : new DecelerateInterpolator(2f));
                dotAnim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                    @Override public void onAnimationUpdate(ValueAnimator a) {
                        dotScale = (float) a.getAnimatedValue();
                        invalidate();
                    }
                });
                dotAnim.start();
            } else {
                dotScale = sel ? 1f : 0f;
                invalidate();
            }
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int sz = dp(getContext(), 24);
            setMeasuredDimension(sz, sz);
        }

        @Override
        protected void onDraw(Canvas c) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float r = Math.min(cx, cy) - dpf(getContext(), 2f);
            if (dotScale > 0.02f) {
                if (dotScale < 0.99f) {
                    ringPaint.setStrokeWidth(dpf(getContext(), 1.9f));
                    ringPaint.setColor(0xFF7B8390);
                    c.drawCircle(cx, cy, r, ringPaint);
                }
                float s = Math.max(0f, Math.min(1.15f, dotScale));
                fillPaint.setColor(0xFFFF1B2D);
                c.drawCircle(cx, cy, r * Math.min(1f, s), fillPaint);
                fillPaint.setColor(0xFFFFFFFF);
                c.drawCircle(cx, cy, r * 0.34f * s, fillPaint);
            } else {
                ringPaint.setStrokeWidth(dpf(getContext(), 1.9f));
                ringPaint.setColor(0xFF7B8390);
                c.drawCircle(cx, cy, r, ringPaint);
            }
        }
    }

    /** iOS-style blue active track + crisp white pill thumb slider running at pure native touch vsync. */
    public static final class GlassIosSlider extends View {
        private float minVal;
        private float maxVal;
        private float value;
        private final Paint bgTrack = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint activeTrack = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumbPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint thumbShadow = new Paint(Paint.ANTI_ALIAS_FLAG);
        private OnSliderChangeListener listener;

        public interface OnSliderChangeListener {
            void onChanged(float newVal, boolean fromUser, boolean finished);
        }

        public GlassIosSlider(Context ctx, float min, float max, float initial) {
            super(ctx);
            this.minVal = min;
            this.maxVal = max;
            this.value = Math.max(min, Math.min(max, initial));
            bgTrack.setColor(0xFF3A3F4B);
            activeTrack.setColor(0xFF0A84FF);
            thumbPaint.setColor(0xFFFFFFFF);
            thumbShadow.setColor(0x44000000);
        }

        public void setActiveTrackColor(int color) {
            activeTrack.setColor(color);
            invalidate();
        }

        public void setOnSliderChangeListener(OnSliderChangeListener l) {
            this.listener = l;
        }

        public float getValue() {
            return value;
        }

        public void setValue(float v) {
            float clamped = Math.max(minVal, Math.min(maxVal, v));
            if (Math.abs(clamped - this.value) > 0.0001f) {
                this.value = clamped;
                invalidate();
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int w = MeasureSpec.getSize(widthMeasureSpec);
            setMeasuredDimension(w, dp(getContext(), 34));
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (!isEnabled()) return false;
            float thumbW = dpf(getContext(), 30f);
            float pad = thumbW * 0.5f;
            float usable = Math.max(1f, getWidth() - pad * 2f);
            int act = ev.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN) {
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                updateFromX(ev.getX(), pad, usable, false);
                return true;
            } else if (act == MotionEvent.ACTION_MOVE) {
                updateFromX(ev.getX(), pad, usable, false);
                return true;
            } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                updateFromX(ev.getX(), pad, usable, true);
                return true;
            }
            return super.onTouchEvent(ev);
        }

        private void updateFromX(float x, float pad, float usable, boolean finished) {
            float frac = Math.max(0f, Math.min(1f, (x - pad) / usable));
            float next = minVal + frac * (maxVal - minVal);
            this.value = next;
            invalidate();
            if (listener != null) {
                listener.onChanged(next, true, finished);
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = getHeight();
            float cy = h * 0.5f;
            float trackH = dpf(getContext(), 6.5f);
            float thumbW = dpf(getContext(), 30f);
            float thumbH = dpf(getContext(), 19f);
            float pad = thumbW * 0.5f;
            float usable = Math.max(1f, w - pad * 2f);
            float frac = maxVal > minVal ? Math.max(0f, Math.min(1f, (value - minVal) / (maxVal - minVal))) : 0f;
            float cx = pad + usable * frac;

            RectF full = new RectF(pad * 0.35f, cy - trackH * 0.5f, w - pad * 0.35f, cy + trackH * 0.5f);
            c.drawRoundRect(full, trackH * 0.5f, trackH * 0.5f, bgTrack);

            RectF actR = new RectF(full.left, full.top, Math.max(full.left + trackH, cx), full.bottom);
            c.drawRoundRect(actR, trackH * 0.5f, trackH * 0.5f, activeTrack);

            RectF sh = new RectF(cx - thumbW * 0.5f, cy - thumbH * 0.5f + dpf(getContext(), 1.2f), cx + thumbW * 0.5f, cy + thumbH * 0.5f + dpf(getContext(), 1.2f));
            c.drawRoundRect(sh, thumbH * 0.5f, thumbH * 0.5f, thumbShadow);

            RectF th = new RectF(cx - thumbW * 0.5f, cy - thumbH * 0.5f, cx + thumbW * 0.5f, cy + thumbH * 0.5f);
            c.drawRoundRect(th, thumbH * 0.5f, thumbH * 0.5f, thumbPaint);
        }
    }

    /** Sliding segmented pill tabs (e.g. Series | Movies, Low | Medium | High). */
    public static final class GlassSegmentedTabs extends FrameLayout {
        private final View pill;
        private final LinearLayout row;
        private final TextView[] labels;
        private int activeIdx = 0;
        private OnTabSelectListener listener;
        private final ThemePalette pal;

        public interface OnTabSelectListener {
            void onSelect(int index);
        }

        public GlassSegmentedTabs(Context ctx, String[] items, ThemePalette pal) {
            super(ctx);
            this.pal = pal;
            setBackground(makeGlassShape(ctx, pal.pillFill, pal.pillStroke, 23f));
            int pad = dp(ctx, 4);
            setPadding(pad, pad, pad, pad);

            pill = new View(ctx);
            pill.setBackground(makeGlassShape(ctx, 0xFFE50914, 0x33FFFFFF, 19f));
            addView(pill, new LayoutParams(0, LayoutParams.MATCH_PARENT));

            row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            labels = new TextView[items.length];
            for (int i = 0; i < items.length; i++) {
                final int idx = i;
                TextView tv = new TextView(ctx);
                tv.setText(items[i]);
                tv.setGravity(Gravity.CENTER);
                tv.setTextSize(14f);
                tv.setTypeface(Typeface.DEFAULT_BOLD);
                tv.setTextColor(i == 0 ? 0xFFFFFFFF : pal.textSecondary);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, LayoutParams.MATCH_PARENT, 1f);
                row.addView(tv, lp);
                labels[i] = tv;
                tv.setOnClickListener(new OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        setSelectedIndex(idx, true, true);
                    }
                });
            }
            addView(row, new LayoutParams(LayoutParams.MATCH_PARENT, LayoutParams.MATCH_PARENT));
        }

        public void setOnTabSelectListener(OnTabSelectListener l) {
            this.listener = l;
        }

        public int getSelectedIndex() {
            return activeIdx;
        }

        public void setSelectedIndex(int idx, boolean animate, boolean notify) {
            if (idx < 0 || idx >= labels.length) return;
            this.activeIdx = idx;
            for (int i = 0; i < labels.length; i++) {
                labels[i].setTextColor(i == idx ? 0xFFFFFFFF : pal.textSecondary);
            }
            positionPill(animate);
            if (notify && listener != null) {
                listener.onSelect(idx);
            }
        }

        @Override
        protected void onLayout(boolean changed, int left, int top, int right, int bottom) {
            super.onLayout(changed, left, top, right, bottom);
            positionPill(false);
        }

        private void positionPill(boolean animate) {
            int rowW = row.getWidth();
            if (rowW <= 0 || labels.length == 0) return;
            int tabW = rowW / labels.length;
            LayoutParams lp = (LayoutParams) pill.getLayoutParams();
            if (lp.width != tabW) {
                lp.width = tabW;
                pill.setLayoutParams(lp);
            }
            float targetX = activeIdx * tabW;
            if (animate) {
                pill.animate().translationX(targetX).setDuration(220L)
                    .setInterpolator(new DecelerateInterpolator(2.0f)).start();
            } else {
                pill.setTranslationX(targetX);
            }
        }
    }

    /** Custom starburst + draggable refractive lens live preview matching Liquid Glass screenshot. */
    public static final class LiquidGlassPreviewView extends View {
        private int wallpaperKind = 3; // 0=crimson,1=aurora,2=teal,3=ribbons(selected),4=grid
        private int lgSize = NMSettingsStore.DEF_LG_SIZE;
        private float lgDepth = NMSettingsStore.DEF_LG_DEPTH;
        private float lgBend = NMSettingsStore.DEF_LG_BEND;
        private float lgDisp = NMSettingsStore.DEF_LG_DISP;
        private float lgZoom = NMSettingsStore.DEF_LG_ZOOM;
        private float lgFrost = NMSettingsStore.DEF_LG_FROST;
        private boolean lgEnabled = true;
        private float lensX = -1f;
        private float lensY = -1f;
        private Bitmap wallBmp;
        private int cachedW = 0, cachedH = 0, cachedKind = -1;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint lensPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clipPath = new Path();

        public LiquidGlassPreviewView(Context ctx) {
            super(ctx);
        }

        public void setWallpaperKind(int kind) {
            if (this.wallpaperKind != kind) {
                this.wallpaperKind = kind;
                cachedKind = -1;
                invalidate();
            }
        }

        public void setParams(boolean enabled, int size, float depth, float bend, float disp, float zoom, float frost) {
            this.lgEnabled = enabled;
            this.lgSize = size;
            this.lgDepth = depth;
            this.lgBend = bend;
            this.lgDisp = disp;
            this.lgZoom = zoom;
            this.lgFrost = frost;
            invalidate();
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            int act = ev.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_MOVE) {
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                lensX = Math.max(0f, Math.min(getWidth(), ev.getX()));
                lensY = Math.max(0f, Math.min(getHeight(), ev.getY()));
                invalidate();
                return true;
            } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(false);
                return true;
            }
            return super.onTouchEvent(ev);
        }

        private void ensureWallpaper(int w, int h) {
            if (wallBmp != null && cachedW == w && cachedH == h && cachedKind == wallpaperKind) return;
            cachedW = w;
            cachedH = h;
            cachedKind = wallpaperKind;
            wallBmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(wallBmp);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            if (wallpaperKind == 3) {
                p.setShader(new LinearGradient(0, 0, 0, h, new int[]{0xFF0A2738, 0xFF04141E, 0xFF01080E}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
                float ox = w * 0.80f;
                float oy = h * 1.10f;
                float rad = Math.max(w, h) * 1.35f;
                int rays = 22;
                for (int i = 0; i < rays; i++) {
                    double a0 = Math.PI * 0.86 + (i / (double) rays) * (Math.PI * 0.72);
                    double a1 = a0 + 0.068;
                    Path path = new Path();
                    path.moveTo(ox, oy);
                    path.lineTo(ox + (float) Math.cos(a0) * rad, oy + (float) Math.sin(a0) * rad);
                    path.lineTo(ox + (float) Math.cos(a1) * rad, oy + (float) Math.sin(a1) * rad);
                    path.close();
                    p.setShader(new LinearGradient(
                        ox + (float) Math.cos(a0) * rad * 0.85f, oy + (float) Math.sin(a0) * rad * 0.85f,
                        ox, oy,
                        i % 2 == 0 ? new int[]{0xFFF4FBFF, 0xFF67C9EB, 0xFF083952, 0xFF020910}
                                   : new int[]{0xFFBDEAF9, 0xFF288FB5, 0xFF062538, 0xFF01060B},
                        null, Shader.TileMode.CLAMP));
                    c.drawPath(path, p);
                    p.setShader(null);
                    p.setStyle(Paint.Style.STROKE);
                    p.setStrokeWidth(dpf(getContext(), 1.4f));
                    p.setColor(0xD9020910);
                    c.drawPath(path, p);
                    p.setStyle(Paint.Style.FILL);
                }
            } else if (wallpaperKind == 0) {
                p.setShader(new LinearGradient(0, 0, w, h, new int[]{0xFF450A0A, 0xFFDC2626, 0xFFF97316}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
            } else if (wallpaperKind == 1) {
                p.setShader(new LinearGradient(0, 0, w, h, new int[]{0xFF052E16, 0xFF0F766E, 0xFF1D4ED8}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
            } else if (wallpaperKind == 2) {
                p.setShader(new LinearGradient(0, 0, 0, h, new int[]{0xFF082F49, 0xFF0284C7, 0xFF090D16}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
            } else {
                p.setShader(new LinearGradient(0, 0, w, h, new int[]{0xFFF1F5F9, 0xFFCBD5E1, 0xFFE2E8F0}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, h, p);
                p.setShader(null);
                p.setColor(0x1E0F172A);
                p.setStrokeWidth(2f);
                for (float x = 20; x < w; x += dpf(getContext(), 22)) c.drawLine(x, 0, x, h, p);
                for (float y = 20; y < h; y += dpf(getContext(), 22)) c.drawLine(0, y, w, y, p);
            }
            blurSrcBmp = null;
        }

        private Bitmap blurSrcBmp;
        private float cachedFrost = -1f;
        private int cachedWallHash = 0;

        private Bitmap getFrostedWallpaper(int w, int h) {
            int blurR = Math.max(0, Math.min(18, Math.round(lgFrost * 1.15f)));
            if (blurR <= 0 || wallBmp == null) return wallBmp;
            int hash = wallpaperKind * 31 + w * 7 + h;
            if (blurSrcBmp != null && Math.abs(cachedFrost - blurR) < 0.5f && cachedWallHash == hash) {
                return blurSrcBmp;
            }
            cachedFrost = blurR;
            cachedWallHash = hash;
            int sw = Math.max(24, w / 4);
            int sh = Math.max(24, h / 4);
            Bitmap small = Bitmap.createScaledBitmap(wallBmp, sw, sh, true);
            int[] pix = new int[sw * sh];
            small.getPixels(pix, 0, sw, 0, 0, sw, sh);
            int[] tmp = new int[sw * sh];
            int r = Math.max(1, blurR / 3);
            for (int pass = 0; pass < 2; pass++) {
                for (int y = 0; y < sh; y++) {
                    int row = y * sw;
                    for (int x = 0; x < sw; x++) {
                        int rr = 0, gg = 0, bb = 0, cnt = 0;
                        int x0 = Math.max(0, x - r), x1 = Math.min(sw - 1, x + r);
                        for (int kx = x0; kx <= x1; kx++) {
                            int c = pix[row + kx];
                            rr += (c >> 16) & 0xFF; gg += (c >> 8) & 0xFF; bb += c & 0xFF; cnt++;
                        }
                        tmp[row + x] = 0xFF000000 | ((rr / cnt) << 16) | ((gg / cnt) << 8) | (bb / cnt);
                    }
                }
                for (int x = 0; x < sw; x++) {
                    for (int y = 0; y < sh; y++) {
                        int rr = 0, gg = 0, bb = 0, cnt = 0;
                        int y0 = Math.max(0, y - r), y1 = Math.min(sh - 1, y + r);
                        for (int ky = y0; ky <= y1; ky++) {
                            int c = tmp[ky * sw + x];
                            rr += (c >> 16) & 0xFF; gg += (c >> 8) & 0xFF; bb += c & 0xFF; cnt++;
                        }
                        pix[y * sw + x] = 0xFF000000 | ((rr / cnt) << 16) | ((gg / cnt) << 8) | (bb / cnt);
                    }
                }
            }
            small.setPixels(pix, 0, sw, 0, 0, sw, sh);
            blurSrcBmp = Bitmap.createScaledBitmap(small, w, h, true);
            return blurSrcBmp;
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            ensureWallpaper(w, h);
            float radCorner = dpf(getContext(), 16f);
            clipPath.reset();
            clipPath.addRoundRect(new RectF(0, 0, w, h), radCorner, radCorner, Path.Direction.CW);
            c.save();
            c.clipPath(clipPath);
            if (wallBmp != null) c.drawBitmap(wallBmp, 0, 0, null);

            if (lgEnabled) {
                if (lensX < 0 || lensY < 0) {
                    lensX = w * 0.5f;
                    lensY = h * 0.5f;
                }
                float lensRadius = dpf(getContext(), Math.max(36f, Math.min(110f, lgSize * 0.44f)));

                // Soft ambient lens shadow under glass sphere
                lensPaint.setStyle(Paint.Style.FILL);
                lensPaint.setShader(new RadialGradient(lensX, lensY + dpf(getContext(), 5f), lensRadius * 1.18f,
                    new int[]{0x58000000, 0x00000000}, new float[]{0.72f, 1.0f}, Shader.TileMode.CLAMP));
                c.drawCircle(lensX, lensY + dpf(getContext(), 5f), lensRadius * 1.18f, lensPaint);
                lensPaint.setShader(null);

                Bitmap src = getFrostedWallpaper(w, h);
                c.save();
                Path lensClip = new Path();
                lensClip.addCircle(lensX, lensY, lensRadius, Path.Direction.CW);
                c.clipPath(lensClip);

                // Optical zoom center + concave edge refraction matching Glisse optics.ts
                if (src != null) {
                    c.save();
                    float zScale = Math.max(0.55f, Math.min(2.4f, lgZoom));
                    c.translate(lensX, lensY);
                    c.scale(zScale, zScale);
                    c.translate(-lensX, -lensY);
                    c.drawBitmap(src, 0, 0, paint);
                    c.restore();

                    if (lgDepth > 0.005f || lgBend > 0.05f) {
                        float rimFactor = Math.min(0.32f, (lgDepth * 0.35f + lgBend * 0.03f));
                        if (rimFactor > 0.01f) {
                            c.save();
                            Path outerBand = new Path();
                            outerBand.addCircle(lensX, lensY, lensRadius, Path.Direction.CW);
                            Path innerHole = new Path();
                            innerHole.addCircle(lensX, lensY, lensRadius * (1f - Math.max(0.06f, lgDepth * 0.35f)), Path.Direction.CCW);
                            outerBand.op(innerHole, Path.Op.DIFFERENCE);
                            c.clipPath(outerBand);
                            c.translate(lensX, lensY);
                            float bendScale = Math.max(0.75f, lgZoom * (1.0f + rimFactor));
                            c.scale(bendScale, bendScale);
                            c.translate(-lensX, -lensY);
                            c.drawBitmap(src, 0, 0, paint);
                            c.restore();
                        }
                    }
                }

                // Subtle frost brightness lift & internal curved glass reflection
                if (lgFrost > 0.05f) {
                    lensPaint.setStyle(Paint.Style.FILL);
                    lensPaint.setColor(Color.argb(Math.round(Math.min(28f, lgFrost * 2.2f)), 220, 240, 250));
                    c.drawCircle(lensX, lensY, lensRadius, lensPaint);
                }

                lensPaint.setShader(new RadialGradient(lensX, lensY - lensRadius * 0.22f, lensRadius,
                    new int[]{0x06FFFFFF, 0x10FFFFFF, Color.argb(Math.round(48 + lgBend * 12), 255, 255, 255)},
                    new float[]{0.0f, 0.72f, 1.0f}, Shader.TileMode.CLAMP));
                c.drawCircle(lensX, lensY, lensRadius, lensPaint);
                lensPaint.setShader(null);
                c.restore();

                if (lgDisp > 0.01f) {
                    lensPaint.setStyle(Paint.Style.STROKE);
                    lensPaint.setStrokeWidth(dpf(getContext(), 1.8f));
                    lensPaint.setColor(Color.argb(Math.round(lgDisp * 180), 96, 215, 255));
                    c.drawCircle(lensX + dpf(getContext(), 1f), lensY, lensRadius, lensPaint);
                }

                lensPaint.setStyle(Paint.Style.STROKE);
                lensPaint.setStrokeWidth(dpf(getContext(), 1.4f));
                lensPaint.setColor(0xAAFFFFFF);
                c.drawCircle(lensX, lensY, lensRadius, lensPaint);
            }
            c.restore();
        }
    }

    /** Authentic 480P / 720P / 1080P photographic comparison card matching Video Quality UI. */
    public static final class QualityCompareView extends View {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        private final Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
        private Bitmap cmpBmp;

        public QualityCompareView(Context ctx) {
            super(ctx);
            sp.setColor(0xD8E2E8F0);
            sp.setTextAlign(Paint.Align.CENTER);
            try {
                cmpBmp = NMSettingsStore.loadAssetBitmap(ctx, "nm_quality_compare.webp");
            } catch (Throwable ignored) {}
        }

        @Override
        protected void onMeasure(int wSpec, int hSpec) {
            int w = MeasureSpec.getSize(wSpec);
            int imgH = w > 0 ? Math.round(w * 483f / 900f) : dp(getContext(), 172);
            setMeasuredDimension(w, imgH + dp(getContext(), 44));
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            float r = dpf(getContext(), 16f);
            Path clip = new Path();
            clip.addRoundRect(new RectF(0, 0, w, h), r, r, Path.Direction.CW);
            c.save();
            c.clipPath(clip);

            float imgH = Math.round(w * 483f / 900f);
            if (cmpBmp != null && !cmpBmp.isRecycled()) {
                android.graphics.Rect src = new android.graphics.Rect(0, 0, cmpBmp.getWidth(), cmpBmp.getHeight());
                RectF dst = new RectF(0, 0, w, imgH);
                c.drawBitmap(cmpBmp, src, dst, p);
            } else {
                p.setShader(new LinearGradient(0, 0, w, imgH,
                    new int[]{0xFF33417A, 0xFF6B4ED2, 0xFFA84DE6}, null, Shader.TileMode.CLAMP));
                c.drawRect(0, 0, w, imgH, p);
                p.setShader(null);
            }

            // Bottom caption bar matching Video Quality screenshot
            p.setColor(0xFF1F232B);
            c.drawRect(0, imgH, w, h, p);
            p.setColor(0x1EFFFFFF);
            c.drawRect(0, imgH, w, imgH + dpf(getContext(), 1f), p);

            sp.setTextSize(dpf(getContext(), 11.5f));
            c.drawText("Resolution Comparison: 480p (Low) \u2022 720p (Medium) \u2022 1080p",
                w * 0.5f, imgH + (h - imgH) * 0.42f, sp);
            c.drawText("(High)", w * 0.5f, imgH + (h - imgH) * 0.78f, sp);
            c.restore();

            // Subtle outer card border stroke
            Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
            bp.setStyle(Paint.Style.STROKE);
            bp.setStrokeWidth(dpf(getContext(), 1f));
            bp.setColor(0x22FFFFFF);
            c.drawRoundRect(new RectF(0.5f, 0.5f, w - 0.5f, h - 0.5f), r, r, bp);
        }
    }

    /** Hardware-rendered live preview for Transparent Blur & Home Floating Bar matching v3.7.0. */
    public static final class BlurPreviewView extends View {
        private final boolean isDock;
        private int blurPx = 12;
        private int transPct = 64;
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint tp = new Paint(Paint.ANTI_ALIAS_FLAG);
        private Bitmap bgBmp;
        private Bitmap blurBmp;
        private int cachedW = 0, cachedH = 0, cachedBlur = -1;

        public BlurPreviewView(Context ctx, boolean isDock) {
            super(ctx);
            this.isDock = isDock;
        }

        public void setParams(int blurPx, int transPct) {
            this.blurPx = Math.max(0, Math.min(40, blurPx));
            this.transPct = Math.max(0, Math.min(100, transPct));
            invalidate();
        }

        private void ensureBg(int w, int h) {
            if (bgBmp != null && cachedW == w && cachedH == h) return;
            cachedW = w;
            cachedH = h;
            cachedBlur = -1;
            bgBmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bgBmp);
            Paint g = new Paint(Paint.ANTI_ALIAS_FLAG);
            g.setShader(new LinearGradient(0, 0, w, h,
                new int[]{0xFF10131C, 0xFF1E1424, 0xFF0A141E}, null, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, w, h, g);
            g.setShader(null);

            // Demo poster cards behind glass
            float gap = dpf(getContext(), 10f);
            float cardW = (w - gap * 4f) / 3f;
            float cardH = h * 0.72f;
            float topY = h * 0.14f;
            int[][] cols = new int[][]{
                {0xFF7C3AED, 0xFF2563EB},
                {0xFFE11D48, 0xFFEA580C},
                {0xFF0EA5E9, 0xFF10B981}
            };
            String[] tags = new String[]{"4K HDR", "TOP 10", "FILM"};
            String[] names = new String[]{"Cyber Pulse", "Crimson", "Golden Era"};
            Paint t = new Paint(Paint.ANTI_ALIAS_FLAG);
            t.setColor(0xFFFFFFFF);
            t.setTypeface(Typeface.DEFAULT_BOLD);
            for (int i = 0; i < 3; i++) {
                float x = gap + i * (cardW + gap);
                g.setShader(new LinearGradient(x, topY, x + cardW, topY + cardH, cols[i][0], cols[i][1], Shader.TileMode.CLAMP));
                c.drawRoundRect(new RectF(x, topY, x + cardW, topY + cardH), dpf(getContext(), 10f), dpf(getContext(), 10f), g);
                g.setShader(null);
                t.setTextSize(dpf(getContext(), 8.5f));
                c.drawText(tags[i], x + dpf(getContext(), 8f), topY + dpf(getContext(), 16f), t);
                t.setTextSize(dpf(getContext(), 10.5f));
                c.drawText(names[i], x + dpf(getContext(), 8f), topY + cardH - dpf(getContext(), 10f), t);
            }
        }

        private Bitmap getBlurredBg(int w, int h) {
            if (blurPx <= 1 || bgBmp == null) return bgBmp;
            if (blurBmp != null && cachedBlur == blurPx) return blurBmp;
            cachedBlur = blurPx;
            int sw = Math.max(24, w / 4);
            int sh = Math.max(20, h / 4);
            Bitmap small = Bitmap.createScaledBitmap(bgBmp, sw, sh, true);
            int[] pix = new int[sw * sh];
            small.getPixels(pix, 0, sw, 0, 0, sw, sh);
            int[] tmp = new int[sw * sh];
            int r = Math.max(1, Math.min(10, Math.round(blurPx * 0.25f)));
            for (int y = 0; y < sh; y++) {
                int row = y * sw;
                for (int x = 0; x < sw; x++) {
                    int rr = 0, gg = 0, bb = 0, cnt = 0;
                    for (int kx = Math.max(0, x - r); kx <= Math.min(sw - 1, x + r); kx++) {
                        int col = pix[row + kx];
                        rr += (col >> 16) & 0xFF; gg += (col >> 8) & 0xFF; bb += col & 0xFF; cnt++;
                    }
                    tmp[row + x] = 0xFF000000 | ((rr / cnt) << 16) | ((gg / cnt) << 8) | (bb / cnt);
                }
            }
            for (int x = 0; x < sw; x++) {
                for (int y = 0; y < sh; y++) {
                    int rr = 0, gg = 0, bb = 0, cnt = 0;
                    for (int ky = Math.max(0, y - r); ky <= Math.min(sh - 1, y + r); ky++) {
                        int col = tmp[ky * sw + x];
                        rr += (col >> 16) & 0xFF; gg += (col >> 8) & 0xFF; bb += col & 0xFF; cnt++;
                    }
                    pix[y * sw + x] = 0xFF000000 | ((rr / cnt) << 16) | ((gg / cnt) << 8) | (bb / cnt);
                }
            }
            small.setPixels(pix, 0, sw, 0, 0, sw, sh);
            blurBmp = Bitmap.createScaledBitmap(small, w, h, true);
            return blurBmp;
        }

        @Override
        protected void onDraw(Canvas c) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            ensureBg(w, h);
            float r = dpf(getContext(), 14f);
            Path clip = new Path();
            clip.addRoundRect(new RectF(0, 0, w, h), r, r, Path.Direction.CW);
            c.save();
            c.clipPath(clip);
            if (bgBmp != null) c.drawBitmap(bgBmp, 0, 0, null);

            float alphaFrac = 1.0f - (transPct / 100f) * 0.85f;
            int panelAlpha = Math.max(25, Math.min(242, Math.round(alphaFrac * 240f)));
            Bitmap blurred = getBlurredBg(w, h);

            if (isDock) {
                float dw = w * 0.88f, dh = dpf(getContext(), 48f);
                float dx = (w - dw) * 0.5f, dy = h - dh - dpf(getContext(), 14f);
                RectF dr = new RectF(dx, dy, dx + dw, dy + dh);
                Path dp = new Path();
                dp.addRoundRect(dr, dh * 0.5f, dh * 0.5f, Path.Direction.CW);
                c.save();
                c.clipPath(dp);
                if (blurred != null) c.drawBitmap(blurred, 0, 0, p);
                p.setStyle(Paint.Style.FILL);
                p.setColor(Color.argb(panelAlpha, 16, 19, 24));
                c.drawRect(dr, p);
                c.restore();

                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(dpf(getContext(), 1.2f));
                p.setColor(0x38FFFFFF);
                c.drawRoundRect(dr, dh * 0.5f, dh * 0.5f, p);
                p.setStyle(Paint.Style.FILL);

                String[] items = new String[]{"Home", "Series", "N", "Movies", "Setting"};
                tp.setTextAlign(Paint.Align.CENTER);
                for (int i = 0; i < 5; i++) {
                    float ix = dx + (i + 0.5f) * (dw / 5f);
                    tp.setColor(i == 0 ? 0xFFEF4444 : (i == 2 ? 0xFFE50914 : 0xDCE5E7EB));
                    tp.setTextSize(dpf(getContext(), i == 2 ? 17f : 10f));
                    tp.setTypeface(Typeface.DEFAULT_BOLD);
                    c.drawText(items[i], ix, dy + dh * (i == 2 ? 0.65f : 0.60f), tp);
                }
            } else {
                float pw = w * 0.48f, ph = h * 0.82f;
                float px = w - pw - dpf(getContext(), 10f), py = (h - ph) * 0.5f;
                RectF pr = new RectF(px, py, px + pw, py + ph);
                Path pp = new Path();
                pp.addRoundRect(pr, dpf(getContext(), 12f), dpf(getContext(), 12f), Path.Direction.CW);
                c.save();
                c.clipPath(pp);
                if (blurred != null) c.drawBitmap(blurred, 0, 0, p);
                p.setStyle(Paint.Style.FILL);
                p.setColor(Color.argb(panelAlpha, 18, 22, 29));
                c.drawRect(pr, p);
                c.restore();

                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(dpf(getContext(), 1f));
                p.setColor(0x36FFFFFF);
                c.drawRoundRect(pr, dpf(getContext(), 12f), dpf(getContext(), 12f), p);
                p.setStyle(Paint.Style.FILL);

                tp.setTextAlign(Paint.Align.LEFT);
                tp.setColor(0xFFFFFFFF);
                tp.setTypeface(Typeface.DEFAULT_BOLD);
                tp.setTextSize(dpf(getContext(), 11f));
                c.drawText("Menu", px + dpf(getContext(), 12f), py + dpf(getContext(), 22f), tp);
                String[] rows = new String[]{"\u25B6 Off", "English", "Hindi"};
                for (int i = 0; i < 3; i++) {
                    tp.setColor(i == 0 ? 0xFFE50914 : 0xCCE2E8F0);
                    tp.setTextSize(dpf(getContext(), 10.5f));
                    c.drawText(rows[i], px + dpf(getContext(), 12f), py + dpf(getContext(), 44f + i * 24f), tp);
                }
            }
            c.restore();
        }
    }

    public static void attachPressAnim(final View target, final float pressedScale) {
        if (target == null) return;
        target.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent e) {
                int act = e.getActionMasked();
                if (act == MotionEvent.ACTION_DOWN) {
                    v.animate().cancel();
                    v.animate().scaleX(pressedScale).scaleY(pressedScale)
                        .setDuration(90L)
                        .setInterpolator(new DecelerateInterpolator(1.8f))
                        .start();
                } else if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                    v.animate().cancel();
                    v.animate().scaleX(1f).scaleY(1f)
                        .setDuration(240L)
                        .setInterpolator(new OvershootInterpolator(1.5f))
                        .start();
                }
                return false;
            }
        });
    }

    public static void playIconBounce(final View target) {
        if (target == null) return;
        target.animate().cancel();
        target.setScaleX(0.84f);
        target.setScaleY(0.84f);
        target.animate().scaleX(1f).scaleY(1f)
            .setDuration(260L)
            .setInterpolator(new OvershootInterpolator(2.0f))
            .start();
    }

    public static void playStaggeredEntrance(final ViewGroup container, final int baseDelayMs) {
        if (container == null) return;
        Context ctx = container.getContext();
        float offset = dpf(ctx, 16f);
        android.view.animation.Interpolator ease = Build.VERSION.SDK_INT >= 21
            ? new PathInterpolator(0.22f, 1f, 0.36f, 1f)
            : new DecelerateInterpolator(2.2f);
        int animIdx = 0;
        for (int i = 0; i < container.getChildCount() && animIdx < 14; i++) {
            final View child = container.getChildAt(i);
            if (child == null || child.getVisibility() != View.VISIBLE) continue;
            child.animate().cancel();
            child.setAlpha(0f);
            child.setTranslationY(offset);
            child.setScaleX(0.985f);
            child.setScaleY(0.985f);
            child.setLayerType(View.LAYER_TYPE_HARDWARE, null);
            child.animate()
                .alpha(1f)
                .translationY(0f)
                .scaleX(1f)
                .scaleY(1f)
                .setStartDelay(baseDelayMs + animIdx * 28L)
                .setDuration(300L)
                .setInterpolator(ease)
                .withEndAction(new Runnable() {
                    @Override public void run() {
                        child.setLayerType(View.LAYER_TYPE_NONE, null);
                    }
                })
                .start();
            animIdx++;
        }
    }

    public static int lerpColor(int a, int b, float t) {
        int aa = Color.alpha(a), ra = Color.red(a), ga = Color.green(a), ba = Color.blue(a);
        int ab = Color.alpha(b), rb = Color.red(b), gb = Color.green(b), bb = Color.blue(b);
        return Color.argb(
            Math.round(aa + (ab - aa) * t),
            Math.round(ra + (rb - ra) * t),
            Math.round(ga + (gb - ga) * t),
            Math.round(ba + (bb - ba) * t)
        );
    }
}
