.class Lcom/reactnativecommunity/webview/NMDisplayController$7;
.super Ljava/lang/Object;
.source "NMDisplayController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDisplayController;->syncAssistiveButton(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 554
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDisplayController$7;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 558
    :try_start_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->isAssistiveButtonEnabled(Landroid/content/Context;)Z

    move-result v2

    .line 559
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$600()Ljava/lang/ref/WeakReference;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$600()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 560
    :goto_0
    if-eqz v0, :cond_3

    .line 561
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 562
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    .line 563
    :goto_1
    if-eqz v3, :cond_2

    .line 564
    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$700(Landroid/view/View;Z)V

    .line 565
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$7;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->detachAssistiveObserver(Landroid/app/Activity;)V

    .line 566
    return-void

    .line 568
    :cond_2
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;

    .line 572
    :cond_3
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 573
    if-nez v0, :cond_4

    return-void

    .line 574
    :cond_4
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 575
    if-nez v1, :cond_5

    return-void

    .line 577
    :cond_5
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$7;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 578
    if-eqz v0, :cond_6

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v4, 0x0

    cmpl-float v3, v3, v4

    if-lez v3, :cond_6

    iget v3, v0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_2

    :cond_6
    const/high16 v3, 0x40200000    # 2.5f

    .line 579
    :goto_2
    if-eqz v0, :cond_7

    iget v4, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    .line 580
    :goto_3
    if-eqz v0, :cond_8

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_4

    :cond_8
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 581
    :goto_4
    if-gtz v4, :cond_9

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    :cond_9
    move v6, v4

    .line 582
    if-gtz v0, :cond_a

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v0

    :cond_a
    move v7, v0

    .line 584
    const/high16 v0, 0x42100000    # 36.0f

    mul-float v0, v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 585
    const/high16 v4, 0x42b00000    # 88.0f

    mul-float v4, v4, v3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 586
    const/high16 v5, 0x41600000    # 14.0f

    mul-float v3, v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    .line 588
    move v3, v0

    invoke-static/range {v1 .. v7}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$800(Landroid/view/View;ZIIIII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    .line 589
    :catchall_0
    move-exception v0

    :goto_5
    nop

    .line 590
    return-void
.end method
