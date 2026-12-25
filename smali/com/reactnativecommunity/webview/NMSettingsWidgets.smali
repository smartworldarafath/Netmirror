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

.field public static volatile sIsLiteMode:Z

.field private static sNothingTypeface:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 132
    const/4 v0, 0x0

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sNothingTypeface:Landroid/graphics/Typeface;

    .line 147
    const/4 v1, 0x0

    sput-boolean v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sIsLiteMode:Z

    .line 148
    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 149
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

    .line 1584
    if-nez p0, :cond_0

    return-void

    .line 1585
    :cond_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$1;

    invoke-direct {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$1;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 1605
    return-void
.end method

.method public static createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;
    .locals 22

    .line 153
    move-object/from16 v0, p3

    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const v2, 0x3f47ae14    # 0.78f

    const v3, 0x3f666666    # 0.9f

    const/4 v4, 0x1

    const-string v5, "x"

    const/16 v6, 0x438

    const/16 v7, 0x21c

    const/16 v8, 0x168

    const/high16 v9, -0x1000000

    const/4 v10, 0x2

    if-eqz v1, :cond_7

    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-nez v1, :cond_7

    .line 154
    if-lez p1, :cond_0

    div-int/lit8 v7, p1, 0x2

    :cond_0
    const/16 v0, 0x2d0

    invoke-static {v0, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 155
    if-lez p2, :cond_1

    div-int/lit8 v6, p2, 0x2

    :cond_1
    const/16 v7, 0x5a0

    invoke-static {v7, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-static {v0, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 156
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_n_k"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 157
    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_2

    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_2

    .line 158
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 160
    :cond_2
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 161
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 162
    invoke-virtual {v7, v9}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 164
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 165
    new-instance v4, Landroid/graphics/RadialGradient;

    int-to-float v9, v1

    const v11, 0x3f4ccccd    # 0.8f

    mul-float v18, v9, v11

    int-to-float v15, v0

    const v11, 0x3e0f5c29    # 0.14f

    mul-float v13, v15, v11

    mul-float v14, v9, v3

    const v3, 0x2cd71921

    const v12, 0xd71921

    filled-new-array {v3, v12}, [I

    move-result-object v3

    const/16 v16, 0x0

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v11, v4

    const v10, 0xd71921

    move/from16 v12, v18

    move/from16 v20, v15

    move-object v15, v3

    invoke-direct/range {v11 .. v17}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 167
    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v11, v7

    move v14, v9

    move/from16 v15, v20

    move-object/from16 v16, v8

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 169
    new-instance v3, Landroid/graphics/RadialGradient;

    const v4, 0x3e3851ec    # 0.18f

    mul-float v13, v9, v4

    mul-float v14, v20, v2

    const v2, 0x1fd71921

    filled-new-array {v2, v10}, [I

    move-result-object v16

    const/16 v17, 0x0

    sget-object v2, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v12, v3

    move/from16 v15, v18

    move-object/from16 v18, v2

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v8, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 171
    const/4 v12, 0x0

    const/4 v13, 0x0

    move v14, v9

    move/from16 v15, v20

    move-object/from16 v16, v8

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 174
    div-int/lit8 v2, v1, 0x9

    const/16 v3, 0x30

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 175
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 176
    const v4, 0x11ffffff

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 178
    new-instance v4, Landroid/graphics/DashPathEffect;

    const/4 v8, 0x2

    new-array v8, v8, [F

    fill-array-data v8, :array_0

    const/4 v10, 0x0

    invoke-direct {v4, v8, v10}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 179
    const/4 v4, 0x0

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v1, :cond_3

    .line 180
    int-to-float v14, v8

    const/4 v13, 0x0

    move-object v11, v7

    move v12, v14

    move/from16 v15, v20

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 179
    add-int/2addr v8, v2

    goto :goto_0

    .line 182
    :cond_3
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v0, :cond_4

    .line 183
    const/4 v12, 0x0

    int-to-float v15, v8

    move-object v11, v7

    move v13, v15

    move v14, v9

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 182
    add-int/2addr v8, v2

    goto :goto_1

    .line 185
    :cond_4
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    .line 186
    const v8, 0x28ffffff

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 187
    const/high16 v8, 0x3fc00000    # 1.5f

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 188
    const/4 v8, 0x0

    :goto_2
    if-ge v8, v1, :cond_6

    .line 189
    const/4 v9, 0x0

    :goto_3
    if-ge v9, v0, :cond_5

    .line 190
    int-to-float v10, v8

    const/high16 v17, 0x40800000    # 4.0f

    sub-float v12, v10, v17

    int-to-float v15, v9

    add-float v14, v10, v17

    move-object v11, v7

    move v13, v15

    move/from16 v18, v15

    move-object/from16 v16, v3

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 191
    sub-float v13, v18, v17

    add-float v15, v18, v17

    move v12, v10

    move v14, v10

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 189
    add-int/2addr v9, v2

    goto :goto_3

    .line 188
    :cond_5
    add-int/2addr v8, v2

    goto :goto_2

    .line 194
    :cond_6
    sput-object v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 195
    sput-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    .line 196
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 198
    :cond_7
    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_8

    .line 199
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x10100e

    const v3, -0xb0b0a

    filled-new-array {v3, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0

    .line 204
    :cond_8
    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-eqz v1, :cond_9

    .line 205
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x150f0a

    const v3, -0xb0a08

    const v4, -0xb0906

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 209
    return-object v0

    .line 211
    :cond_9
    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isAmoled:Z

    if-eqz v0, :cond_a

    .line 212
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0xfdfbfa

    filled-new-array {v9, v2, v9}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0

    .line 218
    :cond_a
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sIsLiteMode:Z

    const v1, -0xf7f9f9

    if-eqz v0, :cond_b

    .line 219
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0xe5f8f5

    const v4, -0xebf9f7

    filled-new-array {v3, v1, v4}, [I

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    return-object v0

    .line 224
    :cond_b
    if-lez p1, :cond_c

    const/4 v0, 0x2

    div-int/lit8 v8, p1, 0x2

    goto :goto_4

    :cond_c
    const/4 v0, 0x2

    :goto_4
    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    const/16 v8, 0xf0

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 225
    if-lez p2, :cond_d

    div-int/lit8 v0, p2, 0x2

    goto :goto_5

    :cond_d
    const/16 v0, 0x2f8

    :goto_5
    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/16 v6, 0x1e0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 226
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "_d_k"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 227
    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e

    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    if-eqz v6, :cond_e

    sget-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v6

    if-nez v6, :cond_e

    .line 228
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 230
    :cond_e
    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v7, v0, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 231
    new-instance v14, Landroid/graphics/Canvas;

    invoke-direct {v14, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 232
    invoke-virtual {v14, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 234
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    .line 235
    new-instance v4, Landroid/graphics/RadialGradient;

    int-to-float v7, v7

    const v8, 0x3f5c28f6    # 0.86f

    mul-float v16, v7, v8

    int-to-float v0, v0

    const v8, 0x3da3d70a    # 0.08f

    mul-float v17, v0, v8

    const v8, 0x3f7ae148    # 0.98f

    mul-float v18, v7, v8

    const v8, -0x6966f3e8

    const v9, 0x990c18

    filled-new-array {v8, v9}, [I

    move-result-object v19

    const/16 v20, 0x0

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v15, v4

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 237
    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v14

    move v11, v7

    move v12, v0

    move-object v13, v1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 239
    new-instance v4, Landroid/graphics/RadialGradient;

    const v8, 0x3f051eb8    # 0.52f

    mul-float v16, v7, v8

    mul-float v17, v0, v3

    const v3, 0x3f733333    # 0.95f

    mul-float v18, v7, v3

    const v3, 0x728a0c16

    const v8, 0x8a0c16

    filled-new-array {v3, v8}, [I

    move-result-object v19

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v15, v4

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 241
    move-object v8, v14

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 243
    new-instance v3, Landroid/graphics/RadialGradient;

    const v4, 0x3e19999a    # 0.15f

    mul-float v16, v7, v4

    const v4, 0x3ee66666    # 0.45f

    mul-float v17, v0, v4

    mul-float v18, v7, v2

    const v2, 0x3e7a0a14    # 0.24417907f

    const v4, 0x7a0a14

    filled-new-array {v2, v4}, [I

    move-result-object v19

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v15, v3

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 245
    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 247
    sput-object v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropKey:Ljava/lang/String;

    .line 248
    sput-object v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->sCachedBackdropBmp:Landroid/graphics/Bitmap;

    .line 249
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, v6}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    nop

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

    .line 1654
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    .line 1655
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    .line 1656
    int-to-float v6, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float v0, v0, p2

    add-float/2addr v6, v0

    .line 1657
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v3, v1

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float v1, v1, p2

    add-float/2addr v3, v1

    .line 1658
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    int-to-float v3, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float v2, v2, p2

    add-float/2addr v3, v2

    .line 1659
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    int-to-float v3, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float p0, p0, p2

    add-float/2addr v3, p0

    .line 1660
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1656
    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static makeCircleGradient(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 288
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array {p0, p1}, [I

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 292
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 293
    return-object v0
.end method

.method public static makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 279
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 280
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 281
    invoke-static {p0, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p3

    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 282
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 283
    const p1, 0x3f4ccccd    # 0.8f

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 284
    return-object v0
.end method

.method public static playIconBounce(Landroid/view/View;)V
    .locals 2

    .line 1608
    if-nez p0, :cond_0

    return-void

    .line 1609
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1610
    const v0, 0x3f570a3d    # 0.84f

    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    .line 1611
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleY(F)V

    .line 1612
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1613
    const-wide/16 v0, 0x104

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 1614
    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    .line 1615
    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1616
    return-void
.end method

.method public static playStaggeredEntrance(Landroid/view/ViewGroup;I)V
    .locals 13

    .line 1619
    if-nez p0, :cond_0

    return-void

    .line 1620
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1621
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v0

    .line 1622
    nop

    .line 1623
    new-instance v1, Landroid/view/animation/PathInterpolator;

    const v2, 0x3e6147ae    # 0.22f

    const v3, 0x3eb851ec    # 0.36f

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v3, v4}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 1625
    nop

    .line 1626
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-ge v2, v5, :cond_3

    const/16 v5, 0xe

    if-ge v3, v5, :cond_3

    .line 1627
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 1628
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-eqz v6, :cond_1

    goto :goto_1

    .line 1629
    :cond_1
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1630
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/view/View;->setAlpha(F)V

    .line 1631
    invoke-virtual {v5, v0}, Landroid/view/View;->setTranslationY(F)V

    .line 1632
    const v7, 0x3f7c28f6    # 0.985f

    invoke-virtual {v5, v7}, Landroid/view/View;->setScaleX(F)V

    .line 1633
    invoke-virtual {v5, v7}, Landroid/view/View;->setScaleY(F)V

    .line 1634
    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-virtual {v5, v7, v8}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1635
    invoke-virtual {v5}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 1636
    invoke-virtual {v7, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v7

    .line 1637
    invoke-virtual {v7, v6}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1638
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1639
    invoke-virtual {v6, v4}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    int-to-long v7, p1

    int-to-long v9, v3

    const-wide/16 v11, 0x1c

    mul-long v9, v9, v11

    add-long/2addr v7, v9

    .line 1640
    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1641
    const-wide/16 v7, 0x12c

    invoke-virtual {v6, v7, v8}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    .line 1642
    invoke-virtual {v6, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v6

    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$2;

    invoke-direct {v7, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$2;-><init>(Landroid/view/View;)V

    .line 1643
    invoke-virtual {v6, v7}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v5

    .line 1648
    invoke-virtual {v5}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1649
    add-int/lit8 v3, v3, 0x1

    .line 1626
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1651
    :cond_3
    return-void
.end method
