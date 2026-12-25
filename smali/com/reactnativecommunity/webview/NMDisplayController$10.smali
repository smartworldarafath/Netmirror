.class Lcom/reactnativecommunity/webview/NMDisplayController$10;
.super Ljava/lang/Object;
.source "NMDisplayController.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDisplayController;->installAssistiveObserver(Landroid/app/Activity;)V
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

    .line 772
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDisplayController$10;->val$activity:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 7

    .line 775
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 776
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$1200()J

    move-result-wide v2

    sub-long v2, v0, v2

    const-wide/16 v4, 0x190

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    return-void

    .line 777
    :cond_0
    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->access$1202(J)J

    .line 778
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDisplayController$10;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->syncAssistiveButton(Landroid/app/Activity;)V

    .line 779
    return-void
.end method
