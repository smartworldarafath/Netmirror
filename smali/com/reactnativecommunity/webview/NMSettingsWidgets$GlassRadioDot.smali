.class public final Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;
.super Landroid/view/View;
.source "NMSettingsWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/reactnativecommunity/webview/NMSettingsWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "GlassRadioDot"
.end annotation


# instance fields
.field private dotAnim:Landroid/animation/ValueAnimator;

.field private dotScale:F

.field private final fillPaint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private selected:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 817
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 810
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->selected:Z

    .line 811
    const/4 p1, 0x0

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    .line 813
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    .line 814
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    .line 818
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 819
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 820
    return-void
.end method

.method static synthetic access$202(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;F)F
    .locals 0

    .line 809
    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    return p1
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 7

    .line 851
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    .line 852
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, v1

    .line 853
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-static {v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v3

    sub-float/2addr v1, v3

    .line 854
    iget v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    const v4, 0x3ca3d70a    # 0.02f

    const v5, -0x847c70

    const v6, 0x3ff33333    # 1.9f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_1

    .line 855
    iget v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    const v4, 0x3f7d70a4    # 0.99f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_0

    .line 856
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 857
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 858
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 860
    :cond_0
    const v3, 0x3f933333    # 1.15f

    iget v4, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 861
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    const v5, -0xe4d3

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 862
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v4, v4, v1

    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 863
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 864
    const v4, 0x3eae147b    # 0.34f

    mul-float v1, v1, v4

    mul-float v1, v1, v3

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->fillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 865
    goto :goto_0

    .line 866
    :cond_1
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 867
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 868
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 870
    :goto_0
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    .line 845
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41c00000    # 24.0f

    invoke-static {p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 846
    invoke-virtual {p0, p1, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setMeasuredDimension(II)V

    .line 847
    return-void
.end method

.method public setRadioSelected(Z)V
    .locals 4

    .line 823
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->selected:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 824
    :cond_0
    iput-boolean p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->selected:Z

    .line 825
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 826
    :cond_1
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->isAttachedToWindow()Z

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 827
    iget v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput v0, v2, v3

    const/4 v0, 0x1

    aput v1, v2, v0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    .line 828
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_3

    const-wide/16 v1, 0xf0

    goto :goto_1

    :cond_3
    const-wide/16 v1, 0xaa

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 829
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_4

    new-instance p1, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {p1, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    goto :goto_2

    :cond_4
    new-instance p1, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p1, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    :goto_2
    invoke-virtual {v0, p1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 830
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot$1;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot$1;-><init>(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 836
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotAnim:Landroid/animation/ValueAnimator;

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    goto :goto_4

    .line 838
    :cond_5
    if-eqz p1, :cond_6

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    iput v1, p0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->dotScale:F

    .line 839
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->invalidate()V

    .line 841
    :goto_4
    return-void
.end method
