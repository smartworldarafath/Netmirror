.class public final Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;
.super Landroid/view/View;
.source "NMSettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reactnativecommunity/webview/NMSettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DashedDividerView"
.end annotation


# instance fields
.field private final dashPx:F

.field private final gapPx:F

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1

    .line 259
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 254
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->paint:Landroid/graphics/Paint;

    .line 260
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 261
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->paint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 262
    const/high16 p2, 0x40400000    # 3.0f

    invoke-static {p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p2

    iput p2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->dashPx:F

    .line 263
    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->gapPx:F

    .line 264
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 268
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 269
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 270
    iget v2, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->dashPx:F

    iget v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->gapPx:F

    add-float/2addr v2, v3

    .line 271
    const/4 v3, 0x0

    const/4 v9, 0x0

    :goto_0
    cmpg-float v3, v9, v0

    if-gez v3, :cond_0

    .line 272
    iget v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->dashPx:F

    add-float/2addr v3, v9

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 273
    const/4 v5, 0x0

    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;->paint:Landroid/graphics/Paint;

    move-object v3, p1

    move v4, v9

    move v7, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 271
    add-float/2addr v9, v2

    goto :goto_0

    .line 275
    :cond_0
    return-void
.end method
