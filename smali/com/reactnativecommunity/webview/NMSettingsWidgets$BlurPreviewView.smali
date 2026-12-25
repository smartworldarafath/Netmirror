.class public final Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;
.super Landroid/view/View;
.source "NMSettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reactnativecommunity/webview/NMSettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BlurPreviewView"
.end annotation


# instance fields
.field private bgBmp:Landroid/graphics/Bitmap;

.field private blurBmp:Landroid/graphics/Bitmap;

.field private blurPx:I

.field private cachedBlur:I

.field private cachedH:I

.field private cachedW:I

.field private final isDock:Z

.field private final p:Landroid/graphics/Paint;

.field private final tp:Landroid/graphics/Paint;

.field private transPct:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Z)V
    .locals 1

    .line 1414
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1405
    const/16 p1, 0xc

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    .line 1406
    const/16 p1, 0x40

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->transPct:I

    .line 1407
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    .line 1408
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    .line 1411
    const/4 p1, 0x0

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedW:I

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedH:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedBlur:I

    .line 1415
    iput-boolean p2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->isDock:Z

    .line 1416
    return-void
.end method

.method private ensureBg(II)V
    .locals 26

    .line 1425
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_0

    iget v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedW:I

    if-ne v3, v1, :cond_0

    iget v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedH:I

    if-ne v3, v2, :cond_0

    return-void

    .line 1426
    :cond_0
    iput v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedW:I

    .line 1427
    iput v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedH:I

    .line 1428
    const/4 v3, -0x1

    iput v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedBlur:I

    .line 1429
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    .line 1430
    new-instance v4, Landroid/graphics/Canvas;

    iget-object v5, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    invoke-direct {v4, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1431
    new-instance v11, Landroid/graphics/Paint;

    const/4 v12, 0x1

    invoke-direct {v11, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 1432
    new-instance v5, Landroid/graphics/LinearGradient;

    int-to-float v1, v1

    int-to-float v2, v2

    const v6, -0xe1ebdc

    const v7, -0xf5ebe2

    const v8, -0xefece4

    filled-new-array {v8, v6, v7}, [I

    move-result-object v18

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v13, v5

    move/from16 v16, v1

    move/from16 v17, v2

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1434
    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v4

    move v8, v1

    move v9, v2

    move-object v10, v11

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1435
    const/4 v5, 0x0

    invoke-virtual {v11, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1438
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v6, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    .line 1439
    const/high16 v8, 0x40800000    # 4.0f

    mul-float v8, v8, v6

    sub-float/2addr v1, v8

    const/high16 v8, 0x40400000    # 3.0f

    div-float/2addr v1, v8

    .line 1440
    const v8, 0x3f3851ec    # 0.72f

    mul-float v8, v8, v2

    .line 1441
    const v9, 0x3e0f5c29    # 0.14f

    mul-float v2, v2, v9

    .line 1442
    const/4 v9, 0x3

    new-array v10, v9, [[I

    const v13, -0x83c513

    const v14, -0xda9c15

    filled-new-array {v13, v14}, [I

    move-result-object v13

    const/16 v21, 0x0

    aput-object v13, v10, v21

    const v13, -0x1ee2b8

    const v14, -0x15a7f4

    filled-new-array {v13, v14}, [I

    move-result-object v13

    aput-object v13, v10, v12

    const v13, -0xf15a17

    const v14, -0xef467f

    filled-new-array {v13, v14}, [I

    move-result-object v13

    const/4 v14, 0x2

    aput-object v13, v10, v14

    .line 1447
    const-string v13, "TOP 10"

    const-string v14, "FILM"

    const-string v15, "4K HDR"

    filled-new-array {v15, v13, v14}, [Ljava/lang/String;

    move-result-object v22

    .line 1448
    const-string v13, "Crimson"

    const-string v14, "Golden Era"

    const-string v15, "Cyber Pulse"

    filled-new-array {v15, v13, v14}, [Ljava/lang/String;

    move-result-object v23

    .line 1449
    new-instance v15, Landroid/graphics/Paint;

    invoke-direct {v15, v12}, Landroid/graphics/Paint;-><init>(I)V

    .line 1450
    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1451
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v15, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1452
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v9, :cond_1

    .line 1453
    int-to-float v13, v3

    add-float v14, v1, v6

    mul-float v13, v13, v14

    add-float v14, v6, v13

    .line 1454
    new-instance v13, Landroid/graphics/LinearGradient;

    add-float v9, v14, v1

    add-float v5, v2, v8

    aget-object v16, v10, v3

    aget v18, v16, v21

    aget-object v16, v10, v3

    aget v19, v16, v12

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v24, v13

    move/from16 v25, v14

    move-object v12, v15

    move v15, v2

    move/from16 v16, v9

    move/from16 v17, v5

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1455
    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13, v14, v2, v9, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v9

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-static {v15, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v15

    invoke-virtual {v4, v13, v9, v15, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1456
    const/4 v9, 0x0

    invoke-virtual {v11, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1457
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v13

    const/high16 v15, 0x41080000    # 8.5f

    invoke-static {v13, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v13

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1458
    aget-object v13, v22, v3

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v15

    const/high16 v9, 0x41000000    # 8.0f

    invoke-static {v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v15

    add-float/2addr v15, v14

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v7, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v7

    add-float/2addr v7, v2

    invoke-virtual {v4, v13, v15, v7, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1459
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v7

    const/high16 v9, 0x41280000    # 10.5f

    invoke-static {v7, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v12, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1460
    aget-object v7, v23, v3

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v13, 0x41000000    # 8.0f

    invoke-static {v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v9

    add-float/2addr v14, v9

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v9

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v9

    sub-float/2addr v5, v9

    invoke-virtual {v4, v7, v14, v5, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1452
    add-int/lit8 v3, v3, 0x1

    move-object v15, v12

    const/4 v5, 0x0

    const/high16 v7, 0x41200000    # 10.0f

    const/4 v9, 0x3

    const/4 v12, 0x1

    goto/16 :goto_0

    .line 1462
    :cond_1
    return-void
.end method

.method private getBlurredBg(II)Landroid/graphics/Bitmap;
    .locals 20

    .line 1465
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    iget v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_8

    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    if-nez v3, :cond_0

    goto/16 :goto_6

    .line 1466
    :cond_0
    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurBmp:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedBlur:I

    iget v5, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    if-ne v3, v5, :cond_1

    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurBmp:Landroid/graphics/Bitmap;

    return-object v1

    .line 1467
    :cond_1
    iget v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    iput v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->cachedBlur:I

    .line 1468
    div-int/lit8 v3, v1, 0x4

    const/16 v5, 0x18

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 1469
    const/16 v5, 0x14

    div-int/lit8 v6, v2, 0x4

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 1470
    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    invoke-static {v6, v3, v5, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v14

    .line 1471
    mul-int v15, v3, v5

    new-array v13, v15, [I

    .line 1472
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v6, v14

    move-object v7, v13

    move v9, v3

    move v12, v3

    move-object/from16 v16, v13

    move v13, v5

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 1473
    new-array v6, v15, [I

    .line 1474
    iget v7, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    int-to-float v7, v7

    const/high16 v8, 0x3e800000    # 0.25f

    mul-float v7, v7, v8

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/16 v8, 0xa

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 1475
    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_0
    const/high16 v10, -0x1000000

    if-ge v9, v5, :cond_4

    .line 1476
    mul-int v11, v9, v3

    .line 1477
    const/4 v12, 0x0

    :goto_1
    if-ge v12, v3, :cond_3

    .line 1478
    nop

    .line 1479
    sub-int v13, v12, v7

    invoke-static {v8, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    :goto_2
    add-int/lit8 v4, v3, -0x1

    add-int v8, v12, v7

    invoke-static {v4, v8}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-gt v13, v4, :cond_2

    .line 1480
    add-int v4, v11, v13

    aget v4, v16, v4

    .line 1481
    shr-int/lit8 v8, v4, 0x10

    and-int/lit16 v8, v8, 0xff

    add-int/2addr v15, v8

    shr-int/lit8 v8, v4, 0x8

    and-int/lit16 v8, v8, 0xff

    add-int v18, v18, v8

    and-int/lit16 v4, v4, 0xff

    add-int v19, v19, v4

    add-int/lit8 v17, v17, 0x1

    .line 1479
    add-int/lit8 v13, v13, 0x1

    const/4 v4, 0x1

    const/4 v8, 0x0

    goto :goto_2

    .line 1483
    :cond_2
    add-int v4, v11, v12

    div-int v15, v15, v17

    shl-int/lit8 v8, v15, 0x10

    or-int/2addr v8, v10

    div-int v18, v18, v17

    shl-int/lit8 v13, v18, 0x8

    or-int/2addr v8, v13

    div-int v19, v19, v17

    or-int v8, v8, v19

    aput v8, v6, v4

    .line 1477
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x1

    const/4 v8, 0x0

    goto :goto_1

    .line 1475
    :cond_3
    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x1

    const/4 v8, 0x0

    goto :goto_0

    .line 1486
    :cond_4
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_7

    .line 1487
    const/4 v8, 0x0

    :goto_4
    if-ge v8, v5, :cond_6

    .line 1488
    nop

    .line 1489
    sub-int v9, v8, v7

    const/4 v11, 0x0

    invoke-static {v11, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    :goto_5
    add-int/lit8 v11, v5, -0x1

    add-int v10, v8, v7

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    if-gt v9, v10, :cond_5

    .line 1490
    mul-int v10, v9, v3

    add-int/2addr v10, v4

    aget v10, v6, v10

    .line 1491
    shr-int/lit8 v11, v10, 0x10

    and-int/lit16 v11, v11, 0xff

    add-int/2addr v12, v11

    shr-int/lit8 v11, v10, 0x8

    and-int/lit16 v11, v11, 0xff

    add-int/2addr v15, v11

    and-int/lit16 v10, v10, 0xff

    add-int v17, v17, v10

    add-int/lit8 v13, v13, 0x1

    .line 1489
    add-int/lit8 v9, v9, 0x1

    const/high16 v10, -0x1000000

    const/4 v11, 0x0

    goto :goto_5

    .line 1493
    :cond_5
    mul-int v9, v8, v3

    add-int/2addr v9, v4

    div-int/2addr v12, v13

    shl-int/lit8 v10, v12, 0x10

    const/high16 v11, -0x1000000

    or-int/2addr v10, v11

    div-int/2addr v15, v13

    shl-int/lit8 v12, v15, 0x8

    or-int/2addr v10, v12

    div-int v17, v17, v13

    or-int v10, v10, v17

    aput v10, v16, v9

    .line 1487
    add-int/lit8 v8, v8, 0x1

    const/high16 v10, -0x1000000

    goto :goto_4

    .line 1486
    :cond_6
    const/high16 v11, -0x1000000

    add-int/lit8 v4, v4, 0x1

    const/high16 v10, -0x1000000

    goto :goto_3

    .line 1496
    :cond_7
    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    move-object v6, v14

    move-object/from16 v7, v16

    move v9, v3

    move v12, v3

    move v13, v5

    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 1497
    const/4 v3, 0x1

    invoke-static {v14, v1, v2, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurBmp:Landroid/graphics/Bitmap;

    .line 1498
    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurBmp:Landroid/graphics/Bitmap;

    return-object v1

    .line 1465
    :cond_8
    :goto_6
    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    return-object v1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 16

    .line 1503
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getWidth()I

    move-result v2

    .line 1504
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getHeight()I

    move-result v3

    .line 1505
    if-lez v2, :cond_c

    if-gtz v3, :cond_0

    goto/16 :goto_7

    .line 1506
    :cond_0
    invoke-direct {v0, v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->ensureBg(II)V

    .line 1507
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    .line 1508
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 1509
    new-instance v7, Landroid/graphics/RectF;

    int-to-float v8, v2

    int-to-float v9, v3

    const/4 v10, 0x0

    invoke-direct {v7, v10, v10, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v11, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v6, v7, v4, v4, v11}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1510
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 1511
    invoke-virtual {v1, v6}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1512
    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_1

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->bgBmp:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    invoke-virtual {v1, v4, v10, v10, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1514
    :cond_1
    iget v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->transPct:I

    int-to-float v4, v4

    const/high16 v6, 0x42c80000    # 100.0f

    div-float/2addr v4, v6

    const v6, 0x3f59999a    # 0.85f

    mul-float v4, v4, v6

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v4, v6, v4

    .line 1515
    const/high16 v7, 0x43700000    # 240.0f

    mul-float v4, v4, v7

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/16 v7, 0xf2

    invoke-static {v7, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/16 v7, 0x19

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1516
    invoke-direct {v0, v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getBlurredBg(II)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 1518
    iget-boolean v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->isDock:Z

    const/4 v11, 0x0

    const/high16 v12, 0x41200000    # 10.0f

    const/high16 v13, 0x3f000000    # 0.5f

    if-eqz v3, :cond_8

    .line 1519
    const v3, 0x3f6147ae    # 0.88f

    mul-float v3, v3, v8

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v14, 0x42400000    # 48.0f

    invoke-static {v6, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    .line 1520
    sub-float/2addr v8, v3

    mul-float v8, v8, v13

    sub-float/2addr v9, v6

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-static {v14, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v5

    sub-float/2addr v9, v5

    .line 1521
    new-instance v5, Landroid/graphics/RectF;

    add-float v14, v8, v3

    add-float v15, v9, v6

    invoke-direct {v5, v8, v9, v14, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1522
    new-instance v14, Landroid/graphics/Path;

    invoke-direct {v14}, Landroid/graphics/Path;-><init>()V

    .line 1523
    mul-float v15, v6, v13

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v14, v5, v15, v15, v7}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1524
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 1525
    invoke-virtual {v1, v14}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1526
    if-eqz v2, :cond_2

    iget-object v7, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v10, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1527
    :cond_2
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1528
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    const/16 v7, 0x13

    const/16 v10, 0x18

    const/16 v14, 0x10

    invoke-static {v4, v14, v7, v10}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1529
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1530
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1532
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1533
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v4

    const v7, 0x3f99999a    # 1.2f

    invoke-static {v4, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1534
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    const v4, 0x38ffffff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1535
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v15, v15, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1536
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1538
    const-string v2, "Movies"

    const-string v4, "Setting"

    const-string v5, "Home"

    const-string v7, "Series"

    const-string v10, "N"

    filled-new-array {v5, v7, v10, v2, v4}, [Ljava/lang/String;

    move-result-object v2

    .line 1539
    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1540
    nop

    :goto_0
    const/4 v4, 0x5

    if-ge v11, v4, :cond_7

    .line 1541
    int-to-float v4, v11

    add-float/2addr v4, v13

    const/high16 v5, 0x40a00000    # 5.0f

    div-float v5, v3, v5

    mul-float v4, v4, v5

    add-float/2addr v4, v8

    .line 1542
    iget-object v5, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    const/4 v7, 0x2

    if-nez v11, :cond_3

    const v10, -0x10bbbc

    goto :goto_1

    :cond_3
    if-ne v11, v7, :cond_4

    const v10, -0x1af6ec

    goto :goto_1

    :cond_4
    const v10, -0x231a1815

    :goto_1
    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 1543
    iget-object v5, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v10

    if-ne v11, v7, :cond_5

    const/high16 v14, 0x41880000    # 17.0f

    goto :goto_2

    :cond_5
    const/high16 v14, 0x41200000    # 10.0f

    :goto_2
    invoke-static {v10, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1544
    iget-object v5, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1545
    aget-object v5, v2, v11

    if-ne v11, v7, :cond_6

    const v7, 0x3f266666    # 0.65f

    goto :goto_3

    :cond_6
    const v7, 0x3f19999a    # 0.6f

    :goto_3
    mul-float v7, v7, v6

    add-float/2addr v7, v9

    iget-object v10, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v7, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1540
    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 1547
    :cond_7
    goto/16 :goto_6

    .line 1548
    :cond_8
    const v3, 0x3ef5c28f    # 0.48f

    mul-float v3, v3, v8

    const v5, 0x3f51eb85    # 0.82f

    mul-float v5, v5, v9

    .line 1549
    sub-float/2addr v8, v3

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v7

    sub-float/2addr v8, v7

    sub-float/2addr v9, v5

    mul-float v9, v9, v13

    .line 1550
    new-instance v7, Landroid/graphics/RectF;

    add-float/2addr v3, v8

    add-float/2addr v5, v9

    invoke-direct {v7, v8, v9, v3, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1551
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    .line 1552
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v12, 0x41400000    # 12.0f

    invoke-static {v5, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v5

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v13, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v13

    sget-object v14, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v3, v7, v5, v13, v14}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1553
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 1554
    invoke-virtual {v1, v3}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1555
    if-eqz v2, :cond_9

    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v10, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 1556
    :cond_9
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1557
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    const/16 v3, 0x16

    const/16 v5, 0x1d

    const/16 v10, 0x12

    invoke-static {v4, v10, v3, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1558
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1559
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1561
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1562
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1563
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    const v3, 0x36ffffff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1564
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v3

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v2, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1565
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1567
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 1568
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 1569
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1570
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1571
    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    add-float/2addr v2, v8

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v3

    add-float/2addr v3, v9

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    const-string v5, "Menu"

    invoke-virtual {v1, v5, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1572
    const-string v2, "English"

    const-string v3, "Hindi"

    const-string v4, "\u25b6 Off"

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    .line 1573
    nop

    :goto_4
    const/4 v3, 0x3

    if-ge v11, v3, :cond_b

    .line 1574
    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    if-nez v11, :cond_a

    const v4, -0x1af6ec

    goto :goto_5

    :cond_a
    const v4, -0x331d1710

    :goto_5
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1575
    iget-object v3, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v4

    const/high16 v5, 0x41280000    # 10.5f

    invoke-static {v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1576
    aget-object v3, v2, v11

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    add-float/2addr v4, v8

    invoke-virtual/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->getContext()Landroid/content/Context;

    move-result-object v5

    int-to-float v6, v11

    const/high16 v7, 0x41c00000    # 24.0f

    mul-float v6, v6, v7

    const/high16 v7, 0x42300000    # 44.0f

    add-float/2addr v6, v7

    invoke-static {v5, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v5

    add-float/2addr v5, v9

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->tp:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1573
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    .line 1579
    :cond_b
    :goto_6
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1580
    return-void

    .line 1505
    :cond_c
    :goto_7
    return-void
.end method

.method public setParams(II)V
    .locals 1

    .line 1419
    const/16 v0, 0x28

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->blurPx:I

    .line 1420
    const/16 p1, 0x64

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->transPct:I

    .line 1421
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->invalidate()V

    .line 1422
    return-void
.end method
