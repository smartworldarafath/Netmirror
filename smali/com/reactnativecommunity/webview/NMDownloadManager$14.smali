.class Lcom/reactnativecommunity/webview/NMDownloadManager$14;
.super Ljava/lang/Object;
.source "NMDownloadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDownloadManager;->tryGoOnline(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1897
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$14;->val$act:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 1901
    :try_start_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$1300()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1902
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$1300()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1903
    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$1300()Landroid/webkit/WebView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1904
    :cond_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$1300()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 1905
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$1302(Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 1907
    :cond_1
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$14;->val$act:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 1908
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$14;->val$act:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->finish()V

    .line 1909
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$14;->val$act:Landroid/app/Activity;

    invoke-virtual {v1, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1910
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1911
    return-void
.end method
