.class public Lcom/reactnativecommunity/webview/NMDownloadManager;
.super Ljava/lang/Object;
.source "NMDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;,
        Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;
    }
.end annotation


# static fields
.field private static final HLS_MAX_WORKERS:I = 0xa

.field private static final INDEX_LOCK:Ljava/lang/Object;

.field private static final IO_BUFFER_SIZE:I = 0x10000

.field private static final KEY_CELLULAR:Ljava/lang/String; = "allow_cellular"

.field private static final KEY_WIFI:Ljava/lang/String; = "allow_wifi"

.field private static final MP4_MAX_CHUNKS:I = 0x4

.field private static final PREFS_NAME:Ljava/lang/String; = "nm_dl_network_prefs"

.field private static final sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sAllowCellular:Z

.field private static volatile sAllowWifi:Z

.field private static volatile sContext:Landroid/content/Context;

.field private static volatile sInitialized:Z

.field private static final sItems:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sNetCallbackRegistered:Z

.field private static volatile sOfflineWv:Landroid/webkit/WebView;

.field private static final sOrder:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPort:I

.field private static volatile sRootDir:Ljava/io/File;

.field private static volatile sServer:Ljava/net/ServerSocket;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 58
    const/4 v0, 0x0

    sput v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sPort:I

    .line 59
    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sInitialized:Z

    .line 60
    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sNetCallbackRegistered:Z

    .line 62
    const/4 v0, 0x1

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    .line 63
    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    .line 73
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    .line 74
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    .line 76
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    .line 87
    :try_start_0
    const-string v0, "http.keepAlive"

    const-string v1, "true"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 88
    const-string v0, "http.maxConnections"

    const-string v1, "48"

    invoke-static {v0, v1}, Ljava/lang/System;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 89
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 1506
    const/4 v0, 0x0

    sput-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOfflineWv:Landroid/webkit/WebView;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 2

    .line 1346
    if-nez p0, :cond_0

    return-void

    .line 1347
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1348
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_1

    .line 1349
    new-instance p0, Ljava/lang/Thread;

    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$7;

    invoke-direct {v1, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager$7;-><init>(Ljava/util/List;)V

    const-string v0, "NMAbortConns"

    invoke-direct {p0, v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1357
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 1358
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 1360
    :cond_1
    return-void
.end method

.method static synthetic access$000()Ljava/net/ServerSocket;
    .locals 1

    .line 54
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sServer:Ljava/net/ServerSocket;

    return-object v0
.end method

.method static synthetic access$100(Ljava/net/Socket;)V
    .locals 0

    .line 54
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->handleHttpClient(Ljava/net/Socket;)V

    return-void
.end method

.method static synthetic access$200()Landroid/content/Context;
    .locals 1

    .line 54
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    return-object v0
.end method
