.class Lcom/reactnativecommunity/webview/NMUpdateManager$3;
.super Ljava/lang/Object;
.source "NMUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMUpdateManager;->maybeShowMiniPopup(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$autoStartDownload:Z

.field final synthetic val$downloadUrl:Ljava/lang/String;

.field final synthetic val$forceShow:Z

.field final synthetic val$installedVer:Ljava/lang/String;

.field final synthetic val$latestTag:Ljava/lang/String;

.field final synthetic val$notes:Ljava/lang/String;

.field final synthetic val$releaseName:Ljava/lang/String;

.field final synthetic val$sizeBytes:J


# direct methods
.method constructor <init>(Landroid/app/Activity;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 293
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$forceShow:Z

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$installedVer:Ljava/lang/String;

    iput-object p4, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$latestTag:Ljava/lang/String;

    iput-object p5, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$releaseName:Ljava/lang/String;

    iput-object p6, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$notes:Ljava/lang/String;

    iput-object p7, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$downloadUrl:Ljava/lang/String;

    iput-wide p8, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$sizeBytes:J

    iput-boolean p10, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$autoStartDownload:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 297
    :try_start_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 298
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 300
    :cond_1
    invoke-static {}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$500()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Dialog;

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 301
    :goto_0
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 302
    iget-boolean v1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$forceShow:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_3

    return-void

    .line 303
    :cond_3
    :try_start_1
    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 305
    :cond_4
    :goto_1
    :try_start_2
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$forceShow:Z

    if-nez v0, :cond_5

    invoke-static {}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$600()Z

    move-result v0

    if-eqz v0, :cond_5

    return-void

    .line 306
    :cond_5
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$602(Z)Z

    .line 308
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$activity:Landroid/app/Activity;

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$installedVer:Ljava/lang/String;

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$latestTag:Ljava/lang/String;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$releaseName:Ljava/lang/String;

    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$notes:Ljava/lang/String;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$downloadUrl:Ljava/lang/String;

    iget-wide v7, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$sizeBytes:J

    iget-boolean v9, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$3;->val$autoStartDownload:Z

    invoke-static/range {v1 .. v9}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZ)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    .line 309
    :catchall_1
    move-exception v0

    :goto_2
    nop

    .line 310
    return-void
.end method
