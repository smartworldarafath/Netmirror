.class public final Lcom/reactnativecommunity/webview/NMSettingsStore;
.super Ljava/lang/Object;
.source "NMSettingsStore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;
    }
.end annotation


# static fields
.field public static final APP_BUILD:I = 0x182

.field public static final APP_CHANNEL:Ljava/lang/String; = "Beta 2"

.field public static final APP_VERSION:Ljava/lang/String; = "3.8.6"

.field public static final DEF_BLUR_PX:I = 0xc

.field public static final DEF_DOCK_BLUR_PX:I = 0xc

.field public static final DEF_DOCK_TRANS_PCT:I = 0x40

.field public static final DEF_LG_BEND:F = 3.0f

.field public static final DEF_LG_DEPTH:F = 0.0f

.field public static final DEF_LG_DISP:F = 0.0f

.field public static final DEF_LG_FROST:F = 2.8f

.field public static final DEF_LG_SIZE:I = 0xa0

.field public static final DEF_LG_ZOOM:F = 0.88f

.field public static final DEF_TRANS_PCT:I = 0x40

.field private static final IMG_CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final IMG_POOL:Ljava/util/concurrent/ExecutorService;

.field public static final KEY_DEFAULTS_V375:Ljava/lang/String; = "nm_v375_lg_migrated"

.field public static final KEY_HISTORY:Ljava/lang/String; = "nm_history_v1"

.field public static final KEY_LIKES:Ljava/lang/String; = "nm_likes_v1"

.field public static final KEY_SAVED:Ljava/lang/String; = "nm_saved_v1"

.field public static final KEY_UI_PREFS:Ljava/lang/String; = "nm_ui_prefs"

.field private static final MAIN:Landroid/os/Handler;

.field public static final PREFS_NAME:Ljava/lang/String; = "NetMirrorSettings"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 55
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsStore;->MAIN:Landroid/os/Handler;

    .line 56
    const/4 v0, 0x4

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_POOL:Ljava/util/concurrent/ExecutorService;

    .line 57
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsStore$1;

    const/high16 v1, 0x800000

    invoke-direct {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore$1;-><init>(I)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_CACHE:Landroid/util/LruCache;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 30
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->decodeBitmapSource(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100()Landroid/util/LruCache;
    .locals 1

    .line 30
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_CACHE:Landroid/util/LruCache;

    return-object v0
.end method

.method static synthetic access$200()Landroid/os/Handler;
    .locals 1

    .line 30
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsStore;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method public static clampFloat(FFF)F
    .locals 1

    .line 397
    invoke-static {p0}, Ljava/lang/Float;->isNaN(F)Z

    move-result v0

    if-eqz v0, :cond_0

    return p1

    .line 398
    :cond_0
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static clampInt(III)I
    .locals 0

    .line 393
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method private static decodeBitmapSource(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 2

    .line 345
    const/4 v0, 0x0

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 346
    :cond_0
    nop

    .line 348
    :try_start_0
    const-string v1, "asset://"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 349
    if-nez p0, :cond_1

    .line 373
    nop

    .line 349
    return-object v0

    .line 350
    :cond_1
    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 351
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 352
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 353
    if-eqz p0, :cond_2

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    .line 373
    :cond_2
    nop

    .line 352
    return-object p1

    .line 351
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_3

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p1

    .line 354
    :cond_4
    const-string p0, "file://"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 355
    const/4 p0, 0x7

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 373
    nop

    .line 355
    return-object p0

    .line 356
    :cond_5
    const-string p0, "http://"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    const-string p0, "https://"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_1

    :cond_6
    move-object p0, v0

    goto :goto_4

    .line 357
    :cond_7
    :goto_1
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 358
    const/16 p1, 0x1770

    :try_start_5
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 359
    const/16 p1, 0x1f40

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 360
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 361
    const-string p1, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0.0.0 Mobile Safari/537.36"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    const-string p1, "Referer"

    const-string v1, "https://net89.cc/"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 364
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 365
    const/16 v1, 0xc8

    if-lt p1, v1, :cond_b

    const/16 v1, 0x12c

    if-ge p1, v1, :cond_b

    .line 366
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 367
    :try_start_6
    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 368
    if-eqz p1, :cond_8

    :try_start_7
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 373
    :cond_8
    if-eqz p0, :cond_9

    :try_start_8
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    .line 367
    :cond_9
    :goto_2
    return-object v1

    .line 366
    :catchall_3
    move-exception v1

    if-eqz p1, :cond_a

    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception p1

    :try_start_a
    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_3
    throw v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 373
    :cond_b
    :goto_4
    if-eqz p0, :cond_c

    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    goto :goto_6

    :catchall_5
    move-exception p0

    goto :goto_6

    .line 371
    :catchall_6
    move-exception p1

    goto :goto_5

    :catchall_7
    move-exception p0

    move-object p0, v0

    .line 373
    :goto_5
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 375
    :cond_c
    :goto_6
    return-object v0

    .line 345
    :cond_d
    :goto_7
    return-object v0
.end method

.method public static isHdCookieEnabled()Z
    .locals 7

    .line 197
    const/4 v0, 0x1

    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v1

    .line 198
    const-string v2, "https://net89.cc"

    invoke-virtual {v1, v2}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 199
    const-string v3, "hd=on"

    if-eqz v2, :cond_0

    :try_start_1
    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v4, :cond_0

    return v0

    .line 200
    :cond_0
    const/4 v4, 0x0

    const-string v5, "hd=off"

    if-eqz v2, :cond_1

    :try_start_2
    invoke-virtual {v2, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v4

    .line 201
    :cond_1
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->getWebView()Landroid/webkit/WebView;

    move-result-object v2

    .line 202
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 203
    invoke-virtual {v2}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/CookieManager;->getCookie(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 204
    if-eqz v1, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v0

    .line 205
    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_3

    return v4

    .line 207
    :catchall_0
    move-exception v1

    :cond_3
    nop

    .line 208
    return v0
.end method

.method public static load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;
    .locals 14

    .line 90
    const-string v0, "depth"

    const-string v1, "nm_v375_lg_migrated"

    const-string v2, "nothing"

    const-string v3, "default"

    const-string v4, "hd1080"

    const-string v5, "high"

    const-string v6, "dark"

    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-direct {v7}, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;-><init>()V

    .line 91
    if-nez p0, :cond_0

    return-object v7

    .line 93
    :cond_0
    :try_start_0
    const-string v8, "NetMirrorSettings"

    const/4 v9, 0x0

    invoke-virtual {p0, v8, v9}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v8

    .line 94
    const-string v10, "nm_ui_prefs"

    const-string v11, ""

    invoke-interface {v8, v10, v11}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 95
    if-eqz v10, :cond_1

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11, v10}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 97
    :goto_0
    const-string v10, "theme"

    invoke-virtual {v11, v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    .line 98
    const-string v10, "light"

    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    iput-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    .line 99
    :cond_2
    const-string v6, "followSystem"

    invoke-virtual {v11, v6, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    .line 100
    const-string v6, "amoled"

    invoke-virtual {v11, v6, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    iput-boolean v6, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    .line 101
    const-string v6, "quality"

    invoke-virtual {v11, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    .line 102
    const-string v6, "low"

    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "medium"

    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    invoke-virtual {v6, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    iput-object v5, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    .line 105
    :cond_3
    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_4

    .line 106
    invoke-virtual {v11, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    goto :goto_1

    .line 108
    :cond_4
    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsStore;->isHdCookieEnabled()Z

    move-result v4

    iput-boolean v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    .line 111
    :goto_1
    const-string v4, "blurPx"

    const/16 v5, 0xc

    invoke-virtual {v11, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v10, 0x28

    invoke-static {v4, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampInt(III)I

    move-result v4

    iput v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    .line 112
    const-string v4, "transPct"

    const/16 v12, 0x40

    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const/16 v13, 0x64

    invoke-static {v4, v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampInt(III)I

    move-result v4

    iput v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    .line 113
    const-string v4, "dockBlurPx"

    invoke-virtual {v11, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampInt(III)I

    move-result v4

    iput v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    .line 114
    const-string v4, "dockTransPct"

    invoke-virtual {v11, v4, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v4, v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampInt(III)I

    move-result v4

    iput v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    .line 115
    const-string v4, "betaEnabled"

    invoke-virtual {v11, v4, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    iput-boolean v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    .line 116
    const-string v4, "appUiStyle"

    invoke-virtual {v11, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 117
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_2

    :cond_5
    move-object v2, v3

    :goto_2
    iput-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    .line 119
    const-string v2, "lg"

    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 120
    invoke-interface {v8, v1, v9}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    const-string v4, "selected"

    const-string v5, "scope"

    const-string v11, "enabled"

    const-string v12, "all"

    if-eqz v2, :cond_8

    if-eqz v3, :cond_8

    .line 122
    :try_start_1
    invoke-virtual {v2, v11, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    iput-boolean p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    .line 123
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v12, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    move-object v4, v12

    :cond_6
    iput-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    .line 124
    const-string p0, "size"

    const/16 v1, 0xa0

    invoke-virtual {v2, p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p0

    const/16 v1, 0x140

    invoke-static {p0, v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampInt(III)I

    move-result p0

    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    .line 126
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    const/high16 v1, 0x3f800000    # 1.0f

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {v2, v0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float p0, v8

    invoke-static {p0, v5, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampFloat(FFF)F

    move-result p0

    goto :goto_3

    :cond_7
    const/4 p0, 0x0

    :goto_3
    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    .line 127
    const-string p0, "bend"

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    invoke-virtual {v2, p0, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    double-to-float p0, v8

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {p0, v5, v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampFloat(FFF)F

    move-result p0

    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    .line 128
    const-string p0, "dispersion"

    invoke-virtual {v2, p0, v3, v4}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v3

    double-to-float p0, v3

    invoke-static {p0, v5, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampFloat(FFF)F

    move-result p0

    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    .line 129
    const-string p0, "zoom"

    const-wide v0, 0x3fec28f5c0000000L    # 0.8799999952316284

    invoke-virtual {v2, p0, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float p0, v0

    const v0, 0x3f4ccccd    # 0.8f

    const/high16 v1, 0x40200000    # 2.5f

    invoke-static {p0, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampFloat(FFF)F

    move-result p0

    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    .line 130
    const-string p0, "frost"

    const-wide v0, 0x4006666660000000L    # 2.799999952316284

    invoke-virtual {v2, p0, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v5, v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->clampFloat(FFF)F

    move-result p0

    iput p0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    goto :goto_4

    .line 133
    :cond_8
    if-eqz v2, :cond_a

    .line 134
    invoke-virtual {v2, v11, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    .line 135
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    move-object v4, v12

    :cond_9
    iput-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    .line 137
    :cond_a
    invoke-static {v7}, Lcom/reactnativecommunity/webview/NMSettingsStore;->resetLgDefaults(Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)V

    .line 138
    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 139
    invoke-static {p0, v7, v9}, Lcom/reactnativecommunity/webview/NMSettingsStore;->save(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    .line 141
    :catchall_0
    move-exception p0

    :goto_4
    nop

    .line 142
    return-object v7
.end method

.method public static loadAssetBitmap(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    .line 379
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 380
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "asset://"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 381
    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_CACHE:Landroid/util/LruCache;

    invoke-virtual {v2, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 382
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_1

    return-object v2

    .line 383
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 384
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 385
    if-eqz p1, :cond_2

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_CACHE:Landroid/util/LruCache;

    invoke-virtual {v2, v1, p1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 386
    :cond_2
    nop

    .line 387
    if-eqz p0, :cond_3

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 386
    :cond_3
    return-object p1

    .line 383
    :catchall_0
    move-exception p1

    if-eqz p0, :cond_4

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_0
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 387
    :catchall_2
    move-exception p0

    .line 388
    return-object v0
.end method

.method public static varargs loadImageAsync(Landroid/widget/ImageView;[Ljava/lang/String;)V
    .locals 6

    .line 288
    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    array-length v0, p1

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 289
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 290
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p1, v3

    .line 291
    if-nez v4, :cond_1

    goto :goto_1

    .line 292
    :cond_1
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 293
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v0, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 294
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 290
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 297
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 298
    :cond_4
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 299
    invoke-virtual {p0, p1}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    .line 300
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 301
    sget-object v3, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_CACHE:Landroid/util/LruCache;

    invoke-virtual {v3, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 302
    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v3

    if-nez v3, :cond_5

    .line 303
    invoke-virtual {p0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 304
    return-void

    .line 306
    :cond_5
    goto :goto_2

    .line 307
    :cond_6
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 308
    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-virtual {p0}, Landroid/widget/ImageView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 309
    :cond_7
    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 310
    sget-object p0, Lcom/reactnativecommunity/webview/NMSettingsStore;->IMG_POOL:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsStore$3;

    invoke-direct {v3, v0, v1, p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsStore$3;-><init>(Ljava/util/List;Landroid/content/Context;Ljava/lang/String;Ljava/lang/ref/WeakReference;)V

    invoke-interface {p0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 342
    return-void

    .line 288
    :cond_8
    :goto_3
    return-void
.end method

.method public static loadImageAsync(Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 280
    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->loadImageAsync(Landroid/widget/ImageView;[Ljava/lang/String;)V

    .line 281
    return-void
.end method

.method public static loadImageAsync(Ljava/lang/String;Ljava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 284
    filled-new-array {p0, p1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->loadImageAsync(Landroid/widget/ImageView;[Ljava/lang/String;)V

    .line 285
    return-void
.end method

.method public static pushJsToWebView(Ljava/lang/String;)V
    .locals 3

    .line 267
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    .line 268
    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    goto :goto_0

    .line 269
    :cond_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsStore;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsStore$2;

    invoke-direct {v2, v0, p0}, Lcom/reactnativecommunity/webview/NMSettingsStore$2;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 277
    return-void

    .line 268
    :cond_1
    :goto_0
    return-void
.end method

.method public static readLibraryArray(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 226
    const-string v0, "[]"

    if-nez p0, :cond_0

    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0

    .line 228
    :cond_0
    :try_start_0
    const-string v1, "NetMirrorSettings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 229
    new-instance p1, Lorg/json/JSONArray;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    move-object v0, p0

    :cond_1
    invoke-direct {p1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    .line 230
    :catchall_0
    move-exception p0

    .line 231
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static readLibraryString(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 256
    const-string v0, "[]"

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 257
    :cond_0
    const-string v1, "nm_history_v1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "nm_likes_v1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "nm_saved_v1"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 259
    :cond_1
    :try_start_0
    const-string v1, "NetMirrorSettings"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 260
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0

    .line 261
    :catchall_0
    move-exception p0

    .line 262
    return-object v0

    .line 256
    :cond_3
    :goto_0
    return-object v0
.end method

.method public static resetLgDefaults(Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)V
    .locals 2

    .line 146
    const/16 v0, 0xa0

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    .line 147
    const/4 v0, 0x0

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    .line 148
    const/high16 v1, 0x40400000    # 3.0f

    iput v1, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    .line 149
    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    .line 150
    const v0, 0x3f6147ae    # 0.88f

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    .line 151
    const v0, 0x40333333    # 2.8f

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    .line 152
    return-void
.end method

.method public static save(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;Z)V
    .locals 9

    .line 155
    const-string v0, "nothing"

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_3

    .line 157
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 158
    const-string v2, "theme"

    iget-object v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 159
    const-string v2, "followSystem"

    iget-boolean v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 160
    const-string v2, "amoled"

    iget-boolean v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 161
    const-string v2, "quality"

    iget-object v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 162
    const-string v2, "hd1080"

    iget-boolean v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 163
    const-string v2, "blurPx"

    iget v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 164
    const-string v2, "transPct"

    iget v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 165
    const-string v2, "dockBlurPx"

    iget v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 166
    const-string v2, "dockTransPct"

    iget v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 167
    const-string v2, "betaEnabled"

    iget-boolean v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 168
    const-string v2, "appUiStyle"

    iget-object v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v4, "default"

    if-eqz v3, :cond_1

    move-object v3, v0

    goto :goto_0

    :cond_1
    move-object v3, v4

    :goto_0
    :try_start_1
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 170
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 171
    const-string v3, "v"

    const/16 v5, 0x177

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 172
    const-string v3, "enabled"

    iget-boolean v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 173
    const-string v3, "scope"

    iget-object v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v3, "size"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    invoke-virtual {v2, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 175
    const-string v3, "depth"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    float-to-double v5, v5

    const-wide/high16 v7, 0x4059000000000000L    # 100.0

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v7

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 176
    const-string v3, "bend"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    float-to-double v5, v5

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v7

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 177
    const-string v3, "dispersion"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    float-to-double v5, v5

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v7

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 178
    const-string v3, "zoom"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    float-to-double v5, v5

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v7

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 179
    const-string v3, "frost"

    iget v5, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    float-to-double v5, v5

    const-wide/high16 v7, 0x4024000000000000L    # 10.0

    mul-double v5, v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-double v5, v5

    div-double/2addr v5, v7

    invoke-virtual {v2, v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 180
    const-string v3, "lg"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 182
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    .line 183
    const-string v2, "NetMirrorSettings"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 184
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "nm_ui_prefs"

    invoke-interface {p0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v2, "nm_v375_lg_migrated"

    const/4 v3, 0x1

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 186
    if-eqz p2, :cond_3

    .line 187
    iget-boolean p0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->syncHdCookie(Z)V

    .line 188
    invoke-static {v1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 189
    iget-object p1, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move-object v0, v4

    :goto_1
    invoke-static {v0}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 190
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "try{window.__NM_APPLY_NATIVE_PREFS__&&window.__NM_APPLY_NATIVE_PREFS__("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, ");window.__NM_APPLY_APP_UI__&&window.__NM_APPLY_APP_UI__("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ");}catch(e){}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 192
    :catchall_0
    move-exception p0

    :cond_3
    :goto_2
    nop

    .line 193
    return-void

    .line 155
    :cond_4
    :goto_3
    return-void
.end method

.method public static syncFromJs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 248
    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    .line 249
    :cond_0
    const-string v0, "nm_history_v1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "nm_likes_v1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "nm_saved_v1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 251
    :cond_1
    :try_start_0
    const-string v0, "NetMirrorSettings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 252
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 253
    return-void

    .line 248
    :cond_2
    :goto_1
    return-void
.end method

.method public static syncHdCookie(Z)V
    .locals 4

    .line 213
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 214
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    .line 215
    if-eqz p0, :cond_0

    const-string p0, "hd=on; path=/; max-age=31536000"

    goto :goto_0

    :cond_0
    const-string p0, "hd=off; path=/; max-age=31536000"

    .line 216
    :goto_0
    const-string v1, "https://net89.cc"

    invoke-virtual {v0, v1, p0}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDisplayController;->getWebView()Landroid/webkit/WebView;

    move-result-object v1

    .line 218
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v2

    const-string v3, "http"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 219
    invoke-virtual {v1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Landroid/webkit/CookieManager;->setCookie(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    :cond_1
    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 222
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 223
    return-void
.end method

.method public static writeLibraryArray(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONArray;Z)V
    .locals 2

    .line 236
    if-eqz p0, :cond_2

    if-nez p2, :cond_0

    goto :goto_1

    .line 238
    :cond_0
    :try_start_0
    invoke-virtual {p2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p2

    .line 239
    const-string v0, "NetMirrorSettings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 240
    if-eqz p3, :cond_1

    .line 241
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "try{window.__NM_SYNC_LIBRARY_FROM_NATIVE__&&window.__NM_SYNC_LIBRARY_FROM_NATIVE__("

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 242
    invoke-static {p1}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ","

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p2}, Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ");}catch(e){}"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 241
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 244
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 245
    return-void

    .line 236
    :cond_2
    :goto_1
    return-void
.end method
