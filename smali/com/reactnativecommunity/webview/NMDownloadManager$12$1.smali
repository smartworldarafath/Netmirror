.class Lcom/reactnativecommunity/webview/NMDownloadManager$12$1;
.super Landroid/webkit/WebViewClient;
.source "NMDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDownloadManager$12;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMDownloadManager$12;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMDownloadManager$12;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1839
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$12$1;->this$0:Lcom/reactnativecommunity/webview/NMDownloadManager$12;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 7

    .line 1852
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V

    .line 1854
    :try_start_0
    const-string v0, "com.reactnativecommunity.webview.UIEnhancer"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "inject"

    const/4 v2, 0x2

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Landroid/webkit/WebView;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-class v4, Ljava/lang/String;

    const/4 v6, 0x1

    aput-object v4, v3, v6

    .line 1855
    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v5

    aput-object p2, v1, v6

    .line 1856
    const/4 p1, 0x0

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1857
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 1858
    return-void
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    .line 1842
    const/4 p1, 0x0

    if-eqz p2, :cond_0

    const-string v0, "http://127.0.0.1:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 1843
    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "https://"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 1844
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$12$1;->this$0:Lcom/reactnativecommunity/webview/NMDownloadManager$12;

    iget-object p1, p1, Lcom/reactnativecommunity/webview/NMDownloadManager$12;->val$act:Landroid/app/Activity;

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->tryGoOnline(Landroid/app/Activity;)V

    .line 1845
    const/4 p1, 0x1

    return p1

    .line 1847
    :cond_1
    return p1
.end method
