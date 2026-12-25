.class public final Lcom/reactnativecommunity/webview/NMSettingsWidgets;
.super Ljava/lang/Object;
.source "NMSettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$QualityCompareView;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;,
        Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;
    }
.end annotation


# static fields
.field private static sCachedBackdropBmp:Landroid/graphics/Bitmap;

.field private static sCachedBackdropKey:Ljava/lang/String;

.field private static sNothingTypeface:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 132
    const/4 v0, 0x0

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    .line 147
    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 148
    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static attachPressAnim(Landroid/view/View;F)V
    .locals 1

    .line 1573
    if-nez p0, :cond_0

    return-void

    .line 1574
    :cond_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$1;

    invoke-direct {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$1;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1594
    return-void
.end method

.method public static createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;
    .locals 20

    .line 152
    move-object/from16 v0, p3

    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const/4 v2, 0x1

    const-string v3, "x"

    const/16 v4, 0x438

    const/16 v5, 0x21c

    const/16 v6, 0x168

    const/high16 v7, -0x1000000

    const/4 v8, 0x2

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-nez v1, :cond_7

    .line 153
    if-lez p1, :cond_0

    div-int/lit8 v5, p1, 0x2

    :cond_0
    const/16 v0, 0x2d0

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 154
    if-lez p2, :cond_1

    div-int/lit8 v4, p2, 0x2

    :cond_1
    const/16 v5, 0x5a0

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 155
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_n_k"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 156
    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2

    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_2

    .line 157
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 159
    :cond_2
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 160
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 161
    invoke-virtual {v5, v7}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 163
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 164
    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float v7, v1

    const v9, 0x3f4ccccd    # 0.8f

    mul-float v16, v7, v9

    int-to-float v15, v0

    const v9, 0x3e0f5c29    # 0.14f

    mul-float v11, v15, v9

    const v9, 0x3f666666    # 0.9f

    mul-float v12, v7, v9

    const v9, 0x2cd71921

    const v14, 0xd71921

    filled-new-array {v9, v14}, [I

    move-result-object v13

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v9, v2

    move/from16 v10, v16

    const v8, 0xd71921

    move-object/from16 v14, v17

    move/from16 v17, v15

    move-object/from16 v15, v18

    invoke-direct/range {v9 .. v15}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 166
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v9, v5

    move v12, v7

    move/from16 v13, v17

    move-object v14, v6

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 168
    new-instance v2, Landroid/graphics/RadialGradient;

    const v9, 0x3e3851ec    # 0.18f

    mul-float v11, v7, v9

    const v9, 0x3f47ae14    # 0.78f

    mul-float v12, v17, v9

    const v9, 0x1fd71921

    filled-new-array {v9, v8}, [I

    move-result-object v14

    const/4 v15, 0x0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v10, v2

    move/from16 v13, v16

    move-object/from16 v16, v8

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v6, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 170
    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v9, v5

    move v12, v7

    move/from16 v13, v17

    move-object v14, v6

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 173
    div-int/lit8 v2, v1, 0x9

    const/16 v6, 0x30

    invoke-static {v6, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 174
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 175
    const v8, 0x11ffffff

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 176
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 177
    new-instance v8, Landroid/graphics/DashPathEffect;

    const/4 v9, 0x2

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    invoke-direct {v8, v9, v10}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 178
    const/4 v8, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v15, v1, :cond_3

    .line 179
    int-to-float v12, v15

    const/4 v11, 0x0

    move-object v9, v5

    move v10, v12

    move/from16 v13, v17

    move-object v14, v6

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 178
    add-int/2addr v15, v2

    goto :goto_0

    .line 181
    :cond_3
    const/4 v15, 0x0

    :goto_1
    if-ge v15, v0, :cond_4

    .line 182
    const/4 v10, 0x0

    int-to-float v13, v15

    move-object v9, v5

    move v11, v13

    move v12, v7

    move-object v14, v6

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 181
    add-int/2addr v15, v2

    goto :goto_1

    .line 184
    :cond_4
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    .line 185
    const v7, 0x28ffffff

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 186
    const/high16 v7, 0x3fc00000    # 1.5f

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 187
    const/4 v7, 0x0

    :goto_2
    if-ge v7, v1, :cond_6

    .line 188
    const/4 v15, 0x0

    :goto_3
    if-ge v15, v0, :cond_5

    .line 189
    int-to-float v14, v7

    const/high16 v16, 0x40800000    # 4.0f

    sub-float v10, v14, v16

    int-to-float v13, v15

    add-float v12, v14, v16

    move-object v9, v5

    move v11, v13

    move/from16 v17, v13

    move/from16 v18, v14

    move-object v14, v6

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 190
    sub-float v11, v17, v16

    add-float v13, v17, v16

    move/from16 v10, v18

    move/from16 v12, v18

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 188
    add-int/2addr v15, v2

    goto :goto_3

    .line 187
    :cond_5
    add-int/2addr v7, v2

    goto :goto_2

    .line 193
    :cond_6
    sput-object v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 194
    sput-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    .line 195
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 197
    :cond_7
    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_8

    .line 198
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x10100e

    const v3, -0xb0b0a

    filled-new-array {v3, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0

    .line 203
    :cond_8
    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-eqz v1, :cond_9

    .line 204
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x150f0a

    const v3, -0xb0a08

    const v4, -0xb0906

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 208
    return-object v0

    .line 210
    :cond_9
    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isAmoled:Z

    if-eqz v0, :cond_a

    .line 211
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xfdfbfa

    filled-new-array {v7, v2, v7}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0

    .line 217
    :cond_a
    if-lez p1, :cond_b

    const/4 v0, 0x2

    div-int/lit8 v6, p1, 0x2

    goto :goto_4

    :cond_b
    const/4 v0, 0x2

    :goto_4
    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/16 v5, 0xf0

    invoke-static {v5, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 218
    if-lez p2, :cond_c

    div-int/lit8 v0, p2, 0x2

    goto :goto_5

    :cond_c
    const/16 v0, 0x2f8

    :goto_5
    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v4, 0x1e0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 219
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "_d_k"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 220
    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_d

    sget-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v4

    if-nez v4, :cond_d

    .line 221
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 223
    :cond_d
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 224
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 225
    const v5, -0xf7f9f9

    invoke-virtual {v11, v5}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 227
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 228
    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float v1, v1

    const v5, 0x3f59999a    # 0.85f

    mul-float v14, v1, v5

    int-to-float v0, v0

    const v5, 0x3da3d70a    # 0.08f

    mul-float v15, v0, v5

    const v5, 0x3f733333    # 0.95f

    mul-float v16, v1, v5

    const v5, 0x588a0c16

    const v10, 0x8a0c16

    filled-new-array {v5, v10}, [I

    move-result-object v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v2

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 230
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v11

    move v8, v1

    move v9, v0

    const v2, 0x8a0c16

    move-object v10, v12

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 232
    new-instance v5, Landroid/graphics/RadialGradient;

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float v14, v1, v6

    const v6, 0x3f6b851f    # 0.92f

    mul-float v15, v0, v6

    mul-float v16, v1, v6

    const v6, 0x3e8a0c16

    filled-new-array {v6, v2}, [I

    move-result-object v17

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v13, v5

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 234
    const/4 v6, 0x0

    move-object v5, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 236
    sput-object v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 237
    sput-object v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    .line 238
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    :array_0
    .array-data 4
        0x40800000    # 4.0f
        0x40a00000    # 5.0f
    .end array-data
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    .line 40
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40300000    # 2.75f

    .line 41
    :goto_0
    mul-float p1, p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static dpf(Landroid/content/Context;F)F
    .locals 0

    .line 45
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40300000    # 2.75f

    .line 46
    :goto_0
    mul-float p1, p1, p0

    return p1
.end method

.method public static getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;
    .locals 1

    .line 136
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    return-object p0

    .line 137
    :cond_0
    if-eqz p0, :cond_2

    .line 139
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "fonts/ndot.ttf"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    .line 140
    sget-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 141
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 143
    :cond_2
    sget-object p0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    sput-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    .line 144
    sget-object p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    return-object p0
.end method

.method public static lerpColor(IIF)I
    .locals 7

    .line 1643
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 1644
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    .line 1645
    int-to-float v6, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float v0, v0, p2

    add-float/2addr v6, v0

    .line 1646
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v3, v1

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float v1, v1, p2

    add-float/2addr v3, v1

    .line 1647
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v3, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float v2, v2, p2

    add-float/2addr v3, v2

    .line 1648
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v3, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v3, p0

    .line 1649
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1645
    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static makeCircleGradient(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 277
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p0, p1}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 281
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 282
    return-object v0
.end method

.method public static makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 268
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 269
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 270
    invoke-static {p0, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 271
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 272
    const p1, 0x3f4ccccd    # 0.8f

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 273
    return-object v0
.end method

.method public static playIconBounce(Landroid/view/View;)V
    .locals 2

    .line 1597
    if-nez p0, :cond_0

    return-void

    .line 1598
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1599
    const v0, 0x3f570a3d    # 0.84f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 1600
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 1601
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1602
    const-wide/16 v0, 0x104

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 1603
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1604
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1605
    return-void
.end method

.method public static playStaggeredEntrance(Landroid/view/ViewGroup;I)V
    .locals 13

    .line 1608
    if-nez p0, :cond_0

    return-void

    .line 1609
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1610
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v0

    .line 1611
    nop

    .line 1612
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e6147ae    # 0.22f

    const v3, 0x3eb851ec    # 0.36f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 1614
    nop

    .line 1615
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v2, v5, :cond_3

    const/16 v5, 0xe

    if-ge v3, v5, :cond_3

    .line 1616
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1617
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 1618
    :cond_1
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1619
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1620
    invoke-virtual {v5, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 1621
    const v7, 0x3f7c28f6    # 0.985f

    invoke-virtual {v5, v7}, Landroid/view/View;->setScaleX(F)V

    .line 1622
    invoke-virtual {v5, v7}, Landroid/view/View;->setScaleY(F)V

    .line 1623
    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-virtual {v5, v7, v8}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1624
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 1625
    invoke-virtual {v7, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 1626
    invoke-virtual {v7, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1627
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1628
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    int-to-long v7, p1

    int-to-long v9, v3

    const-wide/16 v11, 0x1c

    mul-long v9, v9, v11

    add-long/2addr v7, v9

    .line 1629
    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1630
    const-wide/16 v7, 0x12c

    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1631
    invoke-virtual {v6, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$2;

    invoke-direct {v7, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$2;-><init>(Landroid/view/View;)V

    .line 1632
    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1637
    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1638
    add-int/lit8 v3, v3, 0x1

    .line 1615
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1640
    :cond_3
    return-void
.end method
