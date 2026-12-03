.class Lcom/reactnativecommunity/webview/NMDownloadManager$10;
.super Ljava/lang/Object;
.source "NMDownloadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDownloadManager;->showOfflineWebView(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$act:Landroid/app/Activity;

.field final synthetic val$base:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1547
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$act:Landroid/app/Activity;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$base:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 1551
    :try_start_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$900()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1552
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$900()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1553
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$900()Landroid/webkit/WebView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebView;->bringToFront()V

    .line 1554
    return-void

    .line 1556
    :cond_0
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$902(Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 1558
    :cond_1
    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$act:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    .line 1559
    const-string v1, "#121214"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 1560
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    .line 1561
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 1562
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 1563
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1565
    :try_start_1
    const-string v1, "com.reactnativecommunity.webview.NetMirrorBridge"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    const-class v3, Landroid/app/Activity;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    .line 1566
    invoke-virtual {v1, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$act:Landroid/app/Activity;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 1567
    const-string v3, "NetMirrorNative"

    invoke-virtual {v0, v1, v3}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1568
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 1570
    :try_start_2
    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$10$1;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDownloadManager$10$1;-><init>(Lcom/reactnativecommunity/webview/NMDownloadManager$10;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 1592
    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->setFocusableInTouchMode(Z)V

    .line 1593
    invoke-virtual {v0}, Landroid/webkit/WebView;->requestFocus()Z

    .line 1594
    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$10$2;

    invoke-direct {v1, p0, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager$10$2;-><init>(Lcom/reactnativecommunity/webview/NMDownloadManager$10;Landroid/webkit/WebView;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 1605
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1609
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$act:Landroid/app/Activity;

    invoke-virtual {v2, v0, v1}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1610
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$902(Landroid/webkit/WebView;)Landroid/webkit/WebView;

    .line 1611
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$10;->val$base:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/offline.html"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 1612
    :catchall_1
    move-exception v0

    :goto_1
    nop

    .line 1613
    return-void
.end method
