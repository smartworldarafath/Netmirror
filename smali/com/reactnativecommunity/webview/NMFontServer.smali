.class public final Lcom/reactnativecommunity/webview/NMFontServer;
.super Ljava/lang/Object;
.source "NMFontServer.java"


# static fields
.field private static final FONT_PATH:Ljava/lang/String; = "/__nm__/ndot.ttf"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static intercept(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 2

    .line 15
    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 18
    :cond_0
    invoke-interface {p1}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 19
    if-eqz p1, :cond_2

    const-string v1, "/__nm__/ndot.ttf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 22
    :cond_1
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMFontServer;->serveFont(Landroid/content/Context;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0

    .line 20
    :cond_2
    :goto_0
    return-object v0

    .line 16
    :cond_3
    :goto_1
    return-object v0
.end method

.method public static interceptUrl(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 1

    .line 26
    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    const-string v0, "/__nm__/ndot.ttf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMFontServer;->serveFont(Landroid/content/Context;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0

    .line 27
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static serveFont(Landroid/content/Context;)Landroid/webkit/WebResourceResponse;
    .locals 9

    .line 33
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 35
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "fonts/ndot.ttf"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    .line 36
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 37
    const-string p0, "Access-Control-Allow-Origin"

    const-string v1, "*"

    invoke-interface {v7, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    const-string p0, "Cache-Control"

    const-string v1, "public, max-age=31536000, immutable"

    invoke-interface {v7, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    new-instance p0, Landroid/webkit/WebResourceResponse;

    const-string v3, "font/ttf"

    const-string v6, "OK"

    const/4 v4, 0x0

    const/16 v5, 0xc8

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 40
    :catch_0
    move-exception p0

    .line 41
    return-object v0
.end method
