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

.method static synthetic access$400(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 0

    .line 54
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/concurrent/ConcurrentHashMap;
    .locals 1

    .line 54
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    return-object v0
.end method

.method static synthetic access$600(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 0

    .line 54
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->runJob(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    return-void
.end method

.method static synthetic access$700(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[JZ)Z
    .locals 0

    .line 54
    invoke-static/range {p0 .. p14}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadSingleSegmentParallel(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[JZ)Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Ljava/lang/String;Ljava/io/File;JJJLorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J)Z
    .locals 1

    .line 54
    invoke-static/range {p0 .. p16}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadRangeSlice(Ljava/lang/String;Ljava/io/File;JJJLorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J)Z

    move-result v0

    return v0
.end method

.method static synthetic access$900()Landroid/webkit/WebView;
    .locals 1

    .line 54
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOfflineWv:Landroid/webkit/WebView;

    return-object v0
.end method

.method static synthetic access$902(Landroid/webkit/WebView;)Landroid/webkit/WebView;
    .locals 0

    .line 54
    sput-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOfflineWv:Landroid/webkit/WebView;

    return-object p0
.end method

.method public static checkGithubReleasesNative()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->fetchLatestReleaseJson(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkLaunchOffline(Landroid/app/Activity;)V
    .locals 4

    .line 1528
    if-nez p0, :cond_0

    return-void

    .line 1529
    :cond_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->init(Landroid/content/Context;)V

    .line 1530
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->isNetworkOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1531
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$9;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDownloadManager$9;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x15e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1540
    :cond_1
    return-void
.end method

.method private static checkNetworkBlockReason(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 175
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    if-nez v0, :cond_0

    .line 176
    const-string p0, "Enable Wi-Fi or Mobile Data in Download Settings"

    return-object p0

    .line 178
    :cond_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getActiveTransport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 179
    const-string v0, "wifi"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    if-nez v0, :cond_1

    .line 180
    const-string p0, "Waiting for Mobile Data (Wi-Fi downloads off)"

    return-object p0

    .line 182
    :cond_1
    const-string v0, "cellular"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    if-nez v0, :cond_2

    .line 183
    const-string p0, "Waiting for Wi-Fi (Mobile Data downloads off)"

    return-object p0

    .line 185
    :cond_2
    const-string v0, "offline"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 186
    const-string p0, "Waiting for internet connection"

    return-object p0

    .line 188
    :cond_3
    const-string p0, ""

    return-object p0
.end method

.method public static deleteDownloads(Ljava/lang/String;)V
    .locals 4

    .line 666
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 667
    const-string v1, "ALL"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 668
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 669
    :try_start_1
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 670
    monitor-exit p0

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 672
    :cond_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 673
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge p0, v2, :cond_2

    .line 674
    const-string v2, ""

    invoke-virtual {v1, p0, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 675
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 673
    :cond_1
    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    .line 678
    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 679
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    .line 680
    if-eqz v1, :cond_3

    .line 681
    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 682
    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 683
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 685
    :cond_3
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 686
    :try_start_3
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 687
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 688
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 689
    :try_start_4
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-eqz v1, :cond_4

    .line 690
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->deleteRecursive(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 692
    :cond_4
    goto :goto_2

    .line 688
    :catchall_1
    move-exception p0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    throw p0

    .line 693
    :cond_5
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 694
    :try_start_7
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V

    .line 695
    monitor-exit p0

    goto :goto_3

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 696
    :catchall_3
    move-exception p0

    :goto_3
    nop

    .line 697
    return-void
.end method

.method private static deleteRecursive(Ljava/io/File;)V
    .locals 4

    .line 1460
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1461
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 1462
    if-eqz v0, :cond_1

    .line 1463
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->deleteRecursive(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1465
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 1466
    return-void

    .line 1460
    :cond_2
    :goto_1
    return-void
.end method

.method private static downloadMp4MultiRange(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J)Z
    .locals 35

    .line 1071
    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v15, p7

    .line 1072
    nop

    .line 1073
    nop

    .line 1075
    const-wide/16 v7, 0x0

    const/4 v14, 0x1

    const-wide/16 v9, -0x1

    move-object/from16 v3, p0

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    :try_start_0
    invoke-static/range {v3 .. v8}, Lcom/reactnativecommunity/webview/NMDownloadManager;->openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 1076
    :try_start_1
    const-string v0, "Range"

    const-string v4, "bytes=0-0"

    invoke-virtual {v3, v0, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1077
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1078
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 1079
    const-string v4, "Content-Range"

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1080
    const/16 v5, 0xce

    if-ne v0, v5, :cond_1

    if-eqz v4, :cond_1

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_1

    .line 1081
    nop

    .line 1083
    const/16 v0, 0x2f

    :try_start_2
    invoke-virtual {v4, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    add-int/2addr v0, v14

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 1084
    const-string v4, "*"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-wide v9, v4

    goto :goto_0

    .line 1085
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    move v4, v14

    goto :goto_2

    .line 1086
    :cond_1
    const/16 v4, 0xc8

    if-lt v0, v4, :cond_3

    const/16 v4, 0x12c

    if-ge v0, v4, :cond_3

    .line 1087
    :try_start_3
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v9

    .line 1088
    const-string v0, "Accept-Ranges"

    invoke-virtual {v3, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1089
    if-eqz v0, :cond_2

    const-string v4, "bytes"

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_2

    move v0, v14

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    move v4, v0

    goto :goto_2

    .line 1093
    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-eqz v3, :cond_4

    .line 1094
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1095
    :try_start_4
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 1099
    :cond_4
    :goto_3
    move-wide v11, v9

    goto :goto_6

    .line 1091
    :catchall_2
    move-exception v0

    goto :goto_4

    :catchall_3
    move-exception v0

    const/4 v3, 0x0

    .line 1093
    :goto_4
    if-eqz v3, :cond_5

    .line 1094
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1095
    :try_start_5
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    .line 1099
    :cond_5
    :goto_5
    move-wide v11, v9

    const/4 v4, 0x0

    :goto_6
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_6

    const/4 v2, 0x0

    goto/16 :goto_1b

    .line 1101
    :cond_6
    if-eqz v4, :cond_15

    const-wide/32 v3, 0x200000

    cmp-long v0, v11, v3

    if-ltz v0, :cond_15

    .line 1103
    :try_start_6
    const-string v0, "estTotalBytes"

    move-object/from16 v8, p3

    invoke-virtual {v8, v0, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1104
    new-instance v7, Ljava/io/File;

    const-string v0, "chunks.meta"

    invoke-direct {v7, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1105
    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_16

    const-string v3, "media.p"

    const/4 v6, 0x4

    if-eqz v0, :cond_8

    .line 1107
    :try_start_7
    invoke-static {v7}, Lcom/reactnativecommunity/webview/NMDownloadManager;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 1108
    cmp-long v0, v4, v11

    if-eqz v0, :cond_7

    .line 1109
    const/4 v0, 0x0

    :goto_7
    if-ge v0, v6, :cond_7

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v1, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    .line 1111
    :catchall_5
    move-exception v0

    :cond_7
    nop

    .line 1113
    :cond_8
    :try_start_8
    invoke-static {v11, v12}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 1116
    const-wide/16 v4, 0x4

    div-long v4, v11, v4

    .line 1117
    nop

    .line 1118
    new-array v0, v6, [Ljava/io/File;

    .line 1119
    new-array v13, v6, [J

    .line 1120
    new-array v9, v6, [J
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_16

    .line 1121
    const/4 v10, 0x0

    const-wide/16 v14, 0x0

    :goto_8
    if-ge v10, v6, :cond_b

    .line 1122
    move-object/from16 v20, v7

    int-to-long v6, v10

    mul-long/2addr v6, v4

    :try_start_9
    aput-wide v6, v13, v10

    .line 1123
    const/4 v6, 0x3

    const-wide/16 v22, 0x1

    if-ne v10, v6, :cond_9

    sub-long v6, v11, v22

    goto :goto_9

    :cond_9
    add-int/lit8 v6, v10, 0x1

    int-to-long v6, v6

    mul-long/2addr v6, v4

    sub-long v6, v6, v22

    :goto_9
    aput-wide v6, v9, v10

    .line 1124
    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    aput-object v6, v0, v10

    .line 1125
    aget-object v6, v0, v10

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_a

    .line 1126
    aget-object v6, v0, v10

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v6

    aget-wide v24, v9, v10

    aget-wide v26, v13, v10

    sub-long v24, v24, v26

    move-object/from16 v26, v3

    move-wide/from16 v27, v4

    add-long v3, v24, v22

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    .line 1127
    add-long/2addr v14, v3

    goto :goto_a

    .line 1125
    :cond_a
    move-object/from16 v26, v3

    move-wide/from16 v27, v4

    .line 1121
    :goto_a
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v7, v20

    move-object/from16 v3, v26

    move-wide/from16 v4, v27

    const/4 v6, 0x4

    goto :goto_8

    .line 1131
    :cond_b
    move-object/from16 v20, v7

    new-instance v10, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v10, v14, v15}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 1132
    new-instance v15, Ljava/util/concurrent/atomic/AtomicLong;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_15

    const-wide/16 v6, 0x0

    :try_start_a
    invoke-direct {v15, v6, v7}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 1133
    new-instance v14, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-direct {v14, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 1134
    new-instance v5, Ljava/util/concurrent/atomic/AtomicBoolean;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_14

    const/4 v4, 0x0

    :try_start_b
    invoke-direct {v5, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 1135
    nop

    .line 1137
    new-instance v3, Ljava/util/concurrent/CountDownLatch;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_13

    const/4 v6, 0x4

    :try_start_c
    invoke-direct {v3, v6}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 1138
    invoke-static {v6}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v7
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_12

    .line 1139
    move v2, v4

    :goto_b
    if-ge v2, v6, :cond_c

    .line 1140
    nop

    .line 1141
    :try_start_d
    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$6;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    move-object/from16 v22, v3

    move-object v3, v1

    move/from16 v16, v4

    move-object/from16 v4, p0

    move-object/from16 v23, v5

    move-object v5, v0

    const-wide/16 v17, 0x0

    move v6, v2

    move-object/from16 v25, v0

    move-object v0, v7

    move-object/from16 v24, v20

    move-object v7, v13

    move-object v8, v9

    move-object/from16 v26, v9

    move-object/from16 v27, v10

    move-wide/from16 v29, v17

    move-wide v9, v11

    move-wide/from16 v31, v11

    move-object/from16 v11, p3

    move-object/from16 v12, v27

    move-object/from16 v28, v13

    move-object v13, v15

    move-object/from16 v33, v14

    move-object/from16 v34, v15

    move-object/from16 v15, p4

    move-object/from16 v16, p5

    move-object/from16 v17, p6

    move-object/from16 v18, p7

    move-object/from16 v19, p8

    move-object/from16 v20, v23

    move-object/from16 v21, v22

    :try_start_e
    invoke-direct/range {v3 .. v21}, Lcom/reactnativecommunity/webview/NMDownloadManager$6;-><init>(Ljava/lang/String;[Ljava/io/File;I[J[JJLorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[JLjava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/CountDownLatch;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1139
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, p1

    move-object/from16 v8, p3

    move-object v7, v0

    move-object/from16 v3, v22

    move-object/from16 v5, v23

    move-object/from16 v20, v24

    move-object/from16 v0, v25

    move-object/from16 v9, v26

    move-object/from16 v10, v27

    move-object/from16 v13, v28

    move-wide/from16 v11, v31

    move-object/from16 v14, v33

    move-object/from16 v15, v34

    const/4 v4, 0x0

    const/4 v6, 0x4

    goto :goto_b

    .line 1183
    :catchall_6
    move-exception v0

    const-wide/16 v29, 0x0

    goto/16 :goto_14

    .line 1159
    :cond_c
    move-object/from16 v25, v0

    move-object/from16 v22, v3

    move-object/from16 v23, v5

    move-object v0, v7

    move-object/from16 v24, v20

    const-wide/16 v29, 0x0

    invoke-virtual/range {v22 .. v22}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 1160
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_11

    .line 1162
    move-object/from16 v1, p7

    :try_start_f
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_d

    const/4 v2, 0x0

    goto/16 :goto_13

    .line 1163
    :cond_d
    invoke-virtual/range {v23 .. v23}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_10

    if-eqz v0, :cond_e

    const/4 v2, 0x0

    return v2

    .line 1165
    :cond_e
    const/4 v2, 0x0

    :try_start_10
    new-instance v0, Ljava/io/File;

    const-string v3, "media.mp4.assembling"
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    move-object/from16 v4, p1

    :try_start_11
    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1166
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/high16 v6, 0x10000

    invoke-direct {v3, v5, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_e

    .line 1167
    :try_start_12
    new-array v5, v6, [B
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    .line 1168
    move v13, v2

    :goto_c
    const/4 v7, 0x4

    if-ge v13, v7, :cond_10

    .line 1169
    :try_start_13
    new-instance v8, Ljava/io/BufferedInputStream;

    new-instance v9, Ljava/io/FileInputStream;

    aget-object v10, v25, v13

    invoke-direct {v9, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v8, v9, v6}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 1171
    :goto_d
    :try_start_14
    invoke-virtual {v8, v5}, Ljava/io/InputStream;->read([B)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_f

    .line 1172
    invoke-virtual {v3, v5, v2, v9}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_7

    goto :goto_d

    .line 1174
    :cond_f
    :try_start_15
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    .line 1168
    add-int/lit8 v13, v13, 0x1

    goto :goto_c

    .line 1169
    :catchall_7
    move-exception v0

    move-object v5, v0

    :try_start_16
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    move-object v6, v0

    :try_start_17
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v5
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_9

    .line 1166
    :catchall_9
    move-exception v0

    move-object/from16 v13, p2

    move-object v6, v0

    const/4 v5, 0x1

    goto :goto_10

    .line 1176
    :cond_10
    :try_start_18
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_b

    .line 1177
    :try_start_19
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    .line 1178
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_e

    .line 1179
    :cond_11
    move-object/from16 v13, p2

    :try_start_1a
    invoke-virtual {v0, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_12

    return v2

    .line 1180
    :cond_12
    move v0, v2

    :goto_f
    if-ge v0, v7, :cond_13

    aget-object v3, v25, v0

    invoke-virtual {v3}, Ljava/io/File;->delete()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_f

    .line 1181
    :cond_13
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->delete()Z
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_a

    .line 1182
    const/4 v5, 0x1

    return v5

    .line 1183
    :catchall_a
    move-exception v0

    goto :goto_16

    .line 1166
    :catchall_b
    move-exception v0

    move-object/from16 v13, p2

    const/4 v5, 0x1

    move-object v6, v0

    :goto_10
    :try_start_1b
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_c

    goto :goto_11

    :catchall_c
    move-exception v0

    move-object v3, v0

    :try_start_1c
    invoke-virtual {v6, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v6
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_d

    .line 1183
    :catchall_d
    move-exception v0

    goto/16 :goto_19

    :catchall_e
    move-exception v0

    goto :goto_12

    :catchall_f
    move-exception v0

    move-object/from16 v4, p1

    :goto_12
    move-object/from16 v13, p2

    goto :goto_16

    .line 1162
    :cond_14
    const/4 v2, 0x0

    :goto_13
    return v2

    .line 1183
    :catchall_10
    move-exception v0

    move-object/from16 v4, p1

    move-object/from16 v13, p2

    goto :goto_15

    :catchall_11
    move-exception v0

    :goto_14
    move-object/from16 v4, p1

    move-object/from16 v13, p2

    move-object/from16 v1, p7

    :goto_15
    const/4 v2, 0x0

    :goto_16
    const/4 v5, 0x1

    goto :goto_19

    :catchall_12
    move-exception v0

    move-object v13, v2

    move v2, v4

    const/4 v5, 0x1

    const-wide/16 v29, 0x0

    goto :goto_17

    :catchall_13
    move-exception v0

    move-object v13, v2

    move v2, v4

    move-wide/from16 v29, v6

    const/4 v5, 0x1

    :goto_17
    move-object v4, v1

    goto :goto_18

    :catchall_14
    move-exception v0

    move-object v4, v1

    move-object v13, v2

    move-wide/from16 v29, v6

    const/4 v2, 0x0

    const/4 v5, 0x1

    goto :goto_18

    :catchall_15
    move-exception v0

    move-object v4, v1

    move-object v13, v2

    const/4 v2, 0x0

    const/4 v5, 0x1

    const-wide/16 v29, 0x0

    :goto_18
    move-object/from16 v1, p7

    goto :goto_19

    :catchall_16
    move-exception v0

    move-object v4, v1

    move-object v13, v2

    move v5, v14

    move-object v1, v15

    const/4 v2, 0x0

    const-wide/16 v29, 0x0

    goto :goto_19

    .line 1101
    :cond_15
    move-object v4, v1

    move-object v13, v2

    move v5, v14

    move-object v1, v15

    const/4 v2, 0x0

    const-wide/16 v29, 0x0

    .line 1187
    :goto_19
    new-instance v0, Ljava/io/File;

    const-string v3, "media.mp4.part"

    invoke-direct {v0, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1188
    new-array v10, v5, [J

    aput-wide v29, v10, v2

    .line 1189
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    new-array v11, v5, [J

    aput-wide v3, v11, v2

    .line 1190
    move-object/from16 v3, p0

    move-object v4, v0

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v12, p8

    invoke-static/range {v3 .. v12}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadResumableFile(Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J[J[J)Z

    move-result v3

    .line 1191
    if-eqz v3, :cond_18

    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_18

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_1a

    .line 1192
    :cond_16
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    .line 1193
    :cond_17
    invoke-virtual {v0, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    return v0

    .line 1191
    :cond_18
    :goto_1a
    return v2

    .line 1099
    :cond_19
    const/4 v2, 0x0

    :goto_1b
    return v2
.end method

.method private static downloadRangeSlice(Ljava/lang/String;Ljava/io/File;JJJLorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J)Z
    .locals 29

    .line 1201
    move-wide/from16 v1, p4

    move-object/from16 v14, p8

    move-object/from16 v15, p10

    move-object/from16 v13, p15

    sub-long v3, v1, p2

    const-wide/16 v10, 0x1

    add-long v16, v3, v10

    .line 1202
    const/4 v8, 0x0

    :goto_0
    const/4 v0, 0x4

    if-ge v8, v0, :cond_18

    .line 1203
    iget-object v0, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v19, 0x0

    goto/16 :goto_1a

    .line 1204
    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v0

    const-wide/16 v6, 0x0

    if-eqz v0, :cond_1

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v3

    goto :goto_1

    :cond_1
    move-wide v3, v6

    .line 1205
    :goto_1
    cmp-long v0, v3, v16

    const/16 v18, 0x1

    if-ltz v0, :cond_2

    return v18

    .line 1206
    :cond_2
    nop

    .line 1208
    const-wide/16 v23, 0x0

    move-object/from16 v19, p0

    move-object/from16 v20, p12

    move-object/from16 v21, p13

    move-object/from16 v22, p14

    :try_start_0
    invoke-static/range {v19 .. v24}, Lcom/reactnativecommunity/webview/NMDownloadManager;->openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_15

    .line 1209
    :try_start_1
    const-string v0, "Range"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_14

    :try_start_2
    const-string v10, "bytes="

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    add-long v10, p2, v3

    invoke-virtual {v5, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, "-"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v0, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1210
    const/16 v0, 0x2710

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1211
    const/16 v0, 0x4e20

    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1212
    iget-object v0, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1213
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_13

    .line 1214
    const/16 v5, 0x1a0

    if-ne v0, v5, :cond_4

    .line 1249
    if-eqz v9, :cond_3

    .line 1250
    iget-object v0, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_3
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    .line 1214
    :cond_3
    :goto_2
    return v18

    .line 1215
    :cond_4
    const/16 v5, 0xce

    if-eq v0, v5, :cond_6

    const/16 v10, 0xc8

    if-eq v0, v10, :cond_6

    .line 1216
    :try_start_4
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    .line 1249
    :goto_3
    if-eqz v9, :cond_5

    .line 1250
    iget-object v0, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_5
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_4
    move/from16 v25, v8

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    goto/16 :goto_16

    :catchall_2
    move-exception v0

    goto :goto_4

    .line 1249
    :cond_5
    move/from16 v25, v8

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    goto/16 :goto_16

    .line 1219
    :cond_6
    :try_start_6
    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    const/high16 v12, 0x10000

    invoke-direct {v10, v11, v12}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_13

    .line 1220
    :try_start_7
    new-instance v11, Ljava/io/BufferedOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    if-ne v0, v5, :cond_7

    cmp-long v0, v3, v6

    if-lez v0, :cond_7

    move/from16 v0, v18

    goto :goto_5

    :cond_7
    const/4 v0, 0x0

    :goto_5
    move-object/from16 v4, p1

    invoke-direct {v12, v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/high16 v0, 0x10000

    invoke-direct {v11, v12, v0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_10

    .line 1221
    :try_start_8
    new-array v0, v0, [B

    .line 1223
    :goto_6
    invoke-virtual {v10, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, -0x1

    if-eq v3, v5, :cond_f

    .line 1224
    iget-object v5, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5

    if-nez v5, :cond_d

    iget-object v5, v13, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_d

    if-eqz v5, :cond_8

    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    goto/16 :goto_a

    .line 1225
    :cond_8
    const/4 v12, 0x0

    :try_start_9
    invoke-virtual {v11, v0, v12, v3}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 1226
    int-to-long v12, v3

    move-object/from16 v5, p9

    :try_start_a
    invoke-virtual {v5, v12, v13}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v22

    .line 1227
    invoke-virtual {v15, v12, v13}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 1228
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 1229
    invoke-virtual/range {p11 .. p11}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    .line 1230
    move-object v2, v0

    sub-long v0, v12, v6

    .line 1231
    const-string v3, "speedBps"

    move-object/from16 v26, v2

    const-wide/16 v4, 0x0

    invoke-virtual {v14, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 1232
    const-wide/16 v4, 0x226

    cmp-long v4, v0, v4

    if-ltz v4, :cond_9

    move-object/from16 v4, p11

    :try_start_b
    invoke-virtual {v4, v6, v7, v12, v13}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v5

    if-eqz v5, :cond_a

    .line 1233
    const-wide/16 v5, 0x0

    invoke-virtual {v15, v5, v6}, Ljava/util/concurrent/atomic/AtomicLong;->getAndSet(J)J

    move-result-wide v12
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 1234
    const-wide/16 v24, 0x3e8

    mul-long v12, v12, v24

    move/from16 v27, v8

    const-wide/16 v7, 0x1

    :try_start_c
    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    div-long/2addr v12, v0

    .line 1235
    cmp-long v0, v2, v5

    if-lez v0, :cond_b

    long-to-double v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v0, v2

    long-to-double v5, v12

    mul-double/2addr v5, v2

    add-double/2addr v0, v5

    double-to-long v12, v0

    goto :goto_8

    .line 1219
    :catchall_3
    move-exception v0

    move/from16 v27, v8

    const-wide/16 v7, 0x1

    :goto_7
    move-object/from16 v1, p15

    move-object v3, v0

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move/from16 v25, v27

    const/16 v19, 0x0

    move-wide/from16 v27, v7

    goto/16 :goto_10

    .line 1232
    :cond_9
    move-object/from16 v4, p11

    :cond_a
    move/from16 v27, v8

    const-wide/16 v7, 0x1

    .line 1237
    move-wide v12, v2

    :cond_b
    :goto_8
    const-wide/16 v0, 0x0

    cmp-long v2, v12, v0

    if-lez v2, :cond_c

    cmp-long v2, p6, v22

    if-lez v2, :cond_c

    sub-long v2, p6, v22

    div-long/2addr v2, v12
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    move-wide/from16 v19, v2

    goto :goto_9

    .line 1219
    :catchall_4
    move-exception v0

    goto :goto_7

    .line 1237
    :cond_c
    move-wide/from16 v19, v0

    .line 1238
    :goto_9
    :try_start_d
    monitor-enter p8
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 1239
    const/4 v2, 0x1

    const/16 v24, 0x0

    const/4 v6, 0x0

    move-object/from16 v3, p8

    move-wide/from16 v4, v22

    move-wide/from16 v22, v7

    move v7, v2

    move-object v2, v9

    move/from16 v25, v27

    move-wide v8, v12

    move-wide/from16 v27, v22

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-wide/from16 v10, v19

    const/16 v19, 0x0

    move-object/from16 v12, p16

    move-object/from16 v1, p15

    move/from16 v13, v24

    :try_start_e
    invoke-static/range {v3 .. v13}, Lcom/reactnativecommunity/webview/NMDownloadManager;->updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V

    .line 1240
    monitor-exit p8

    .line 1241
    move-object/from16 v4, p1

    move-object v13, v1

    move-object v9, v2

    move-object/from16 v10, v22

    move-object/from16 v11, v23

    move/from16 v8, v25

    move-object/from16 v0, v26

    const-wide/16 v6, 0x0

    move-wide/from16 v1, p4

    goto/16 :goto_6

    .line 1240
    :catchall_5
    move-exception v0

    monitor-exit p8
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :try_start_f
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_c

    .line 1219
    :catchall_6
    move-exception v0

    move-object/from16 v1, p15

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move/from16 v25, v27

    const/16 v19, 0x0

    move-wide/from16 v27, v7

    goto/16 :goto_f

    :catchall_7
    move-exception v0

    move-object/from16 v1, p15

    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    goto/16 :goto_d

    :catchall_8
    move-exception v0

    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move/from16 v19, v12

    move-object v1, v13

    goto/16 :goto_e

    .line 1224
    :cond_d
    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    .line 1243
    :goto_a
    :try_start_10
    invoke-virtual/range {v23 .. v23}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_f

    :try_start_11
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_12

    .line 1249
    if-eqz v2, :cond_e

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_12
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    goto :goto_b

    :catchall_9
    move-exception v0

    .line 1224
    :cond_e
    :goto_b
    return v19

    .line 1242
    :cond_f
    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    :try_start_13
    invoke-virtual/range {v23 .. v23}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    .line 1243
    :try_start_14
    invoke-virtual/range {v23 .. v23}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    :try_start_15
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V

    .line 1244
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v3
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_12

    cmp-long v0, v3, v16

    if-ltz v0, :cond_11

    .line 1249
    if-eqz v2, :cond_10

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_16
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_a

    goto :goto_c

    :catchall_a
    move-exception v0

    .line 1244
    :cond_10
    :goto_c
    return v18

    .line 1249
    :cond_11
    if-eqz v2, :cond_13

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_17
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    goto/16 :goto_16

    :catchall_b
    move-exception v0

    goto/16 :goto_16

    .line 1219
    :catchall_c
    move-exception v0

    goto :goto_f

    :catchall_d
    move-exception v0

    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object/from16 v23, v11

    move-object v1, v13

    :goto_d
    const/16 v19, 0x0

    :goto_e
    const-wide/16 v27, 0x1

    :goto_f
    move-object v3, v0

    :goto_10
    :try_start_18
    invoke-virtual/range {v23 .. v23}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_e

    goto :goto_11

    :catchall_e
    move-exception v0

    move-object v4, v0

    :try_start_19
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v3
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_f

    :catchall_f
    move-exception v0

    goto :goto_12

    :catchall_10
    move-exception v0

    move/from16 v25, v8

    move-object v2, v9

    move-object/from16 v22, v10

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    :goto_12
    move-object v3, v0

    :try_start_1a
    invoke-virtual/range {v22 .. v22}, Ljava/io/InputStream;->close()V
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_11

    goto :goto_13

    :catchall_11
    move-exception v0

    move-object v4, v0

    :try_start_1b
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_13
    throw v3
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_12

    .line 1245
    :catchall_12
    move-exception v0

    move-object v9, v2

    goto :goto_14

    :catchall_13
    move-exception v0

    move/from16 v25, v8

    move-object v2, v9

    move-object v1, v13

    const/16 v19, 0x0

    const-wide/16 v27, 0x1

    goto :goto_14

    :catchall_14
    move-exception v0

    move/from16 v25, v8

    move-object v2, v9

    move-wide/from16 v27, v10

    move-object v1, v13

    const/16 v19, 0x0

    goto :goto_14

    :catchall_15
    move-exception v0

    move/from16 v25, v8

    move-wide/from16 v27, v10

    move-object v1, v13

    const/16 v19, 0x0

    const/4 v9, 0x0

    .line 1246
    :goto_14
    :try_start_1c
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_14

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_18

    if-eqz v0, :cond_12

    goto :goto_17

    .line 1247
    :cond_12
    const-wide/16 v2, 0xc8

    :try_start_1d
    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_16

    goto :goto_15

    :catchall_16
    move-exception v0

    .line 1249
    :goto_15
    if-eqz v9, :cond_13

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_1e
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_b

    .line 1202
    :cond_13
    :goto_16
    add-int/lit8 v8, v25, 0x1

    move-object v13, v1

    move-wide/from16 v10, v27

    move-wide/from16 v1, p4

    goto/16 :goto_0

    .line 1249
    :cond_14
    :goto_17
    if-eqz v9, :cond_15

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_1f
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_17

    goto :goto_18

    :catchall_17
    move-exception v0

    .line 1246
    :cond_15
    :goto_18
    return v19

    .line 1249
    :catchall_18
    move-exception v0

    move-object v2, v0

    if-eqz v9, :cond_16

    .line 1250
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1251
    :try_start_20
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_19

    goto :goto_19

    :catchall_19
    move-exception v0

    .line 1253
    :cond_16
    :goto_19
    throw v2

    .line 1203
    :cond_17
    const/16 v19, 0x0

    :goto_1a
    return v19

    .line 1255
    :cond_18
    const/16 v19, 0x0

    return v19
.end method

.method private static downloadResumableFile(Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J[J[J)Z
    .locals 26

    .line 1259
    move-object/from16 v0, p2

    move-object/from16 v12, p6

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/16 v13, 0x0

    if-eqz v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v1

    goto :goto_0

    :cond_0
    move-wide v1, v13

    .line 1260
    :goto_0
    nop

    .line 1262
    const/4 v15, 0x0

    move-object/from16 v3, p0

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-wide v7, v1

    :try_start_0
    invoke-static/range {v3 .. v8}, Lcom/reactnativecommunity/webview/NMDownloadManager;->openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    .line 1263
    :try_start_1
    iget-object v3, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v3, v11}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1264
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    .line 1265
    const/16 v4, 0x1a0

    const/16 v16, 0x1

    if-ne v3, v4, :cond_2

    .line 1300
    if-eqz v11, :cond_1

    .line 1301
    iget-object v0, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v11}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1302
    :try_start_2
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 1265
    :cond_1
    :goto_1
    return v16

    .line 1266
    :cond_2
    const/16 v4, 0xc8

    if-lt v3, v4, :cond_10

    const/16 v4, 0x12c

    if-lt v3, v4, :cond_3

    move-object v15, v11

    goto/16 :goto_12

    .line 1267
    :cond_3
    const/16 v4, 0xce

    if-ne v3, v4, :cond_4

    cmp-long v3, v1, v13

    if-lez v3, :cond_4

    move/from16 v3, v16

    goto :goto_2

    :cond_4
    move v3, v15

    .line 1268
    :goto_2
    if-nez v3, :cond_5

    move-wide v1, v13

    .line 1269
    :cond_5
    :try_start_3
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_e

    .line 1270
    cmp-long v6, v4, v13

    const-string v7, "estTotalBytes"

    if-lez v6, :cond_6

    add-long/2addr v4, v1

    :goto_3
    move-wide v8, v4

    goto :goto_4

    :cond_6
    :try_start_4
    invoke-virtual {v0, v7, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_e

    goto :goto_3

    .line 1271
    :goto_4
    cmp-long v4, v8, v13

    if-lez v4, :cond_7

    :try_start_5
    invoke-virtual {v0, v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_5

    .line 1297
    :catchall_1
    move-exception v0

    goto/16 :goto_14

    .line 1272
    :cond_7
    :goto_5
    nop

    .line 1273
    :try_start_6
    new-instance v10, Ljava/io/BufferedInputStream;

    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v4

    const/high16 v5, 0x10000

    invoke-direct {v10, v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_e

    .line 1274
    :try_start_7
    new-instance v6, Ljava/io/BufferedOutputStream;

    new-instance v4, Ljava/io/FileOutputStream;

    move-object/from16 v7, p1

    invoke-direct {v4, v7, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {v6, v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    .line 1275
    :try_start_8
    new-array v7, v5, [B

    .line 1277
    :goto_6
    invoke-virtual {v10, v7}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_e

    .line 1278
    iget-object v4, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-nez v4, :cond_c

    iget-object v4, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_8

    move-object/from16 v24, v6

    move-object/from16 v21, v10

    move-object v15, v11

    goto/16 :goto_9

    .line 1279
    :cond_8
    invoke-virtual {v6, v7, v15, v3}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 1280
    int-to-long v3, v3

    add-long v17, v1, v3

    .line 1281
    aget-wide v1, p7, v15

    add-long/2addr v1, v3

    aput-wide v1, p7, v15

    .line 1282
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 1283
    aget-wide v3, p8, v15

    sub-long v3, v1, v3

    .line 1284
    const-string v5, "speedBps"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    move-object/from16 p0, v6

    :try_start_9
    invoke-virtual {v0, v5, v13, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 1285
    const-wide/16 v19, 0x226

    cmp-long v19, v3, v19

    if-ltz v19, :cond_a

    .line 1286
    :try_start_a
    aget-wide v19, p7, v15

    const-wide/16 v21, 0x3e8

    mul-long v19, v19, v21

    const-wide/16 v13, 0x1

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    div-long v3, v19, v3

    .line 1287
    const-wide/16 v13, 0x0

    cmp-long v19, v5, v13

    if-lez v19, :cond_9

    long-to-double v5, v5

    const-wide/high16 v13, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v5, v13

    long-to-double v3, v3

    mul-double/2addr v3, v13

    add-double/2addr v5, v3

    double-to-long v3, v5

    .line 1288
    :cond_9
    const-wide/16 v5, 0x0

    aput-wide v5, p7, v15

    .line 1289
    aput-wide v1, p8, v15

    move-wide v13, v3

    goto :goto_7

    .line 1273
    :catchall_2
    move-exception v0

    move-object/from16 v24, p0

    move-object v1, v0

    move-object/from16 v21, v10

    move-object v15, v11

    goto/16 :goto_e

    .line 1285
    :cond_a
    move-wide v13, v5

    .line 1291
    :goto_7
    const-wide/16 v19, 0x0

    cmp-long v1, v13, v19

    if-lez v1, :cond_b

    cmp-long v1, v8, v17

    if-lez v1, :cond_b

    sub-long v1, v8, v17

    div-long/2addr v1, v13
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    move-wide/from16 v21, v1

    goto :goto_8

    :cond_b
    move-wide/from16 v21, v19

    .line 1292
    :goto_8
    const/4 v5, 0x1

    const/16 v23, 0x0

    const/4 v4, 0x0

    move-object/from16 v1, p2

    move-wide/from16 v2, v17

    move-object/from16 v24, p0

    move-object/from16 v25, v7

    move-wide v6, v13

    move-wide v13, v8

    move-wide/from16 v8, v21

    move-object/from16 v21, v10

    move-object/from16 v10, p9

    move-object v15, v11

    move/from16 v11, v23

    :try_start_b
    invoke-static/range {v1 .. v11}, Lcom/reactnativecommunity/webview/NMDownloadManager;->updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 1293
    move-wide v8, v13

    move-object v11, v15

    move-wide/from16 v1, v17

    move-wide/from16 v13, v19

    move-object/from16 v10, v21

    move-object/from16 v6, v24

    move-object/from16 v7, v25

    const/4 v15, 0x0

    goto/16 :goto_6

    .line 1273
    :catchall_3
    move-exception v0

    move-object/from16 v24, p0

    goto :goto_c

    .line 1278
    :cond_c
    move-object/from16 v24, v6

    move-object/from16 v21, v10

    move-object v15, v11

    .line 1295
    :goto_9
    :try_start_c
    invoke-virtual/range {v24 .. v24}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    :try_start_d
    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_c

    .line 1300
    if-eqz v15, :cond_d

    .line 1301
    iget-object v0, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1302
    :try_start_e
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    goto :goto_a

    :catchall_4
    move-exception v0

    .line 1278
    :cond_d
    :goto_a
    const/4 v1, 0x0

    return v1

    .line 1294
    :cond_e
    move-object/from16 v24, v6

    move-object/from16 v21, v10

    move-object v15, v11

    :try_start_f
    invoke-virtual/range {v24 .. v24}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 1295
    :try_start_10
    invoke-virtual/range {v24 .. v24}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    :try_start_11
    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 1296
    nop

    .line 1300
    if-eqz v15, :cond_f

    .line 1301
    iget-object v0, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1302
    :try_start_12
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    goto :goto_b

    :catchall_5
    move-exception v0

    .line 1296
    :cond_f
    :goto_b
    return v16

    .line 1273
    :catchall_6
    move-exception v0

    goto :goto_d

    :catchall_7
    move-exception v0

    move-object/from16 v24, v6

    :goto_c
    move-object/from16 v21, v10

    move-object v15, v11

    :goto_d
    move-object v1, v0

    :goto_e
    :try_start_13
    invoke-virtual/range {v24 .. v24}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    goto :goto_f

    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_14
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_f
    throw v1
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_10

    :catchall_a
    move-exception v0

    move-object/from16 v21, v10

    move-object v15, v11

    :goto_10
    move-object v1, v0

    :try_start_15
    invoke-virtual/range {v21 .. v21}, Ljava/io/InputStream;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_11

    :catchall_b
    move-exception v0

    move-object v2, v0

    :try_start_16
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v1
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_c

    .line 1297
    :catchall_c
    move-exception v0

    move-object v11, v15

    goto :goto_14

    .line 1266
    :cond_10
    move-object v15, v11

    .line 1300
    :goto_12
    if-eqz v15, :cond_11

    .line 1301
    iget-object v0, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1302
    :try_start_17
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_d

    goto :goto_13

    :catchall_d
    move-exception v0

    .line 1266
    :cond_11
    :goto_13
    const/4 v1, 0x0

    return v1

    .line 1297
    :catchall_e
    move-exception v0

    move-object v15, v11

    goto :goto_14

    :catchall_f
    move-exception v0

    const/4 v11, 0x0

    .line 1298
    :goto_14
    nop

    .line 1300
    if-eqz v11, :cond_12

    .line 1301
    iget-object v0, v12, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v11}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1302
    :try_start_18
    invoke-virtual {v11}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_10

    goto :goto_15

    :catchall_10
    move-exception v0

    .line 1298
    :cond_12
    :goto_15
    const/4 v1, 0x0

    return v1
.end method

.method private static downloadSimpleFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 6

    .line 1308
    nop

    .line 1310
    const-wide/16 v4, 0x0

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    :try_start_0
    invoke-static/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMDownloadManager;->openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 1311
    if-eqz p5, :cond_0

    :try_start_1
    iget-object p2, p5, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p2, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 1312
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p2

    .line 1313
    const/16 p3, 0xc8

    if-lt p2, p3, :cond_3

    const/16 p3, 0x12c

    if-ge p2, p3, :cond_3

    .line 1314
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    :try_start_2
    new-instance p3, Ljava/io/FileOutputStream;

    const/4 p4, 0x0

    invoke-direct {p3, p1, p4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1315
    const/16 p1, 0x4000

    :try_start_3
    new-array p1, p1, [B

    .line 1317
    :goto_0
    invoke-virtual {p2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p3, p1, p4, v0}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 1318
    :cond_1
    :try_start_4
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz p2, :cond_3

    :try_start_5
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_3

    .line 1314
    :catchall_0
    move-exception p1

    :try_start_6
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p3

    :try_start_7
    invoke-virtual {p1, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p1

    if-eqz p2, :cond_2

    :try_start_8
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p2

    :try_start_9
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .line 1322
    :cond_3
    :goto_3
    if-eqz p0, :cond_6

    .line 1323
    if-eqz p5, :cond_4

    iget-object p1, p5, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1324
    :cond_4
    :try_start_a
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    goto :goto_5

    .line 1320
    :catchall_5
    move-exception p1

    goto :goto_4

    :catchall_6
    move-exception p0

    const/4 p0, 0x0

    .line 1322
    :goto_4
    if-eqz p0, :cond_6

    .line 1323
    if-eqz p5, :cond_5

    iget-object p1, p5, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1324
    :cond_5
    :try_start_b
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 1327
    :cond_6
    :goto_5
    return-void
.end method

.method private static downloadSingleSegmentParallel(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[JZ)Z
    .locals 28

    .line 988
    move-object/from16 v12, p3

    move-object/from16 v13, p4

    move/from16 v14, p6

    move-object/from16 v15, p10

    move-object/from16 v11, p11

    const/4 v10, 0x0

    move v8, v10

    :goto_0
    const/4 v0, 0x4

    if-ge v8, v0, :cond_20

    .line 989
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    move/from16 v16, v10

    goto/16 :goto_26

    .line 990
    :cond_0
    nop

    .line 991
    nop

    .line 992
    nop

    .line 994
    const-wide/16 v5, 0x0

    const-wide/16 v3, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p7

    move-object/from16 v3, p8

    move-object/from16 v4, p9

    :try_start_0
    invoke-static/range {v1 .. v6}, Lcom/reactnativecommunity/webview/NMDownloadManager;->openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_21

    .line 995
    if-eqz p14, :cond_1

    const/16 v0, 0x1194

    goto :goto_1

    :cond_1
    const/16 v0, 0x1d4c

    :goto_1
    :try_start_1
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 996
    if-eqz p14, :cond_2

    const/16 v0, 0x1964

    goto :goto_2

    :cond_2
    const/16 v0, 0x2ee0

    :goto_2
    invoke-virtual {v9, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 997
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 998
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 999
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_18

    const/16 v1, 0x12c

    if-lt v0, v1, :cond_3

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    move-object v13, v9

    goto/16 :goto_1d

    .line 1003
    :cond_3
    new-instance v6, Ljava/io/BufferedInputStream;

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    const/high16 v1, 0x10000

    invoke-direct {v6, v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_20

    .line 1004
    :try_start_2
    new-instance v7, Ljava/io/BufferedOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    move-object/from16 v5, p1

    invoke-direct {v0, v5, v10}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {v7, v0, v1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1b

    .line 1005
    :try_start_3
    new-array v0, v1, [B
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_18

    const-wide/16 v2, 0x0

    .line 1007
    :goto_3
    :try_start_4
    invoke-virtual {v6, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_17

    const/4 v4, -0x1

    if-eq v1, v4, :cond_f

    .line 1008
    :try_start_5
    iget-object v4, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_c

    if-nez v4, :cond_c

    :try_start_6
    iget-object v4, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v4

    if-eqz v4, :cond_4

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move-object v13, v9

    move/from16 v16, v10

    goto/16 :goto_a

    .line 1012
    :cond_4
    invoke-virtual {v7, v0, v10, v1}, Ljava/io/BufferedOutputStream;->write([BII)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    .line 1013
    int-to-long v10, v1

    add-long v19, v2, v10

    .line 1014
    :try_start_7
    invoke-virtual {v13, v10, v11}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    move-result-wide v2

    .line 1015
    move-object/from16 v21, v0

    move-wide v0, v10

    move-object/from16 v11, p11

    invoke-virtual {v11, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 1016
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1017
    invoke-virtual/range {p12 .. p12}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 1018
    move-object v10, v6

    move-object/from16 v22, v7

    sub-long v6, v0, v4

    .line 1019
    move/from16 v23, v8

    :try_start_8
    const-string v8, "speedBps"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    move-object/from16 v24, v9

    move-object/from16 v25, v10

    const-wide/16 v9, 0x0

    :try_start_9
    invoke-virtual {v12, v8, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 1020
    const-wide/16 v16, 0x226

    cmp-long v8, v6, v16

    if-ltz v8, :cond_6

    move-object/from16 v8, p12

    :try_start_a
    invoke-virtual {v8, v4, v5, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1021
    invoke-virtual {v11, v9, v10}, Ljava/util/concurrent/atomic/AtomicLong;->getAndSet(J)J

    move-result-wide v0

    .line 1022
    const-wide/16 v4, 0x3e8

    mul-long/2addr v0, v4

    const-wide/16 v4, 0x1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    div-long/2addr v0, v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 1023
    cmp-long v4, v13, v9

    if-lez v4, :cond_5

    long-to-double v4, v13

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    long-to-double v0, v0

    mul-double/2addr v0, v6

    add-double/2addr v4, v0

    double-to-long v0, v4

    :cond_5
    move-wide v6, v0

    goto :goto_4

    .line 1003
    :catchall_0
    move-exception v0

    move-object/from16 v5, p4

    move-object v1, v0

    move-wide/from16 v17, v9

    move-wide/from16 v3, v19

    move-object/from16 v13, v24

    move-object/from16 v14, v25

    const/16 v16, 0x0

    goto/16 :goto_17

    .line 1020
    :cond_6
    move-object/from16 v8, p12

    .line 1025
    :cond_7
    move-wide v6, v13

    :goto_4
    :try_start_b
    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    .line 1026
    const-string v0, "estTotalBytes"

    invoke-virtual {v12, v0, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 1027
    cmp-long v5, v0, v9

    if-lez v5, :cond_8

    :try_start_c
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    move/from16 v13, p6

    goto :goto_5

    :cond_8
    const/4 v0, 0x6

    if-lt v4, v0, :cond_9

    move/from16 v13, p6

    if-le v13, v4, :cond_a

    int-to-long v0, v4

    :try_start_d
    div-long v0, v2, v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    int-to-long v9, v13

    mul-long/2addr v0, v9

    goto :goto_5

    .line 1003
    :catchall_1
    move-exception v0

    move-object/from16 v5, p4

    move-object v1, v0

    move-wide/from16 v3, v19

    move-object/from16 v13, v24

    move-object/from16 v14, v25

    const/16 v16, 0x0

    goto/16 :goto_9

    .line 1027
    :cond_9
    move/from16 v13, p6

    :cond_a
    move-wide v0, v2

    .line 1028
    :goto_5
    const-wide/16 v9, 0x0

    cmp-long v5, v6, v9

    if-lez v5, :cond_b

    sub-long/2addr v0, v2

    :try_start_e
    div-long/2addr v0, v6

    invoke-static {v9, v10, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    move-wide/from16 v16, v0

    goto :goto_6

    :cond_b
    move-wide/from16 v16, v9

    .line 1029
    :goto_6
    :try_start_f
    monitor-enter p3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    .line 1030
    const/4 v0, 0x0

    move-object/from16 v1, p3

    move/from16 v5, p6

    move-object/from16 v14, v25

    move-object/from16 v10, v24

    move-wide/from16 v8, v16

    move-object v13, v10

    const/16 v16, 0x0

    move-object/from16 v10, p13

    move v11, v0

    :try_start_10
    invoke-static/range {v1 .. v11}, Lcom/reactnativecommunity/webview/NMDownloadManager;->updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V

    .line 1031
    monitor-exit p3

    .line 1032
    move-object/from16 v5, p1

    move-object/from16 v11, p11

    move-object v9, v13

    move-object v6, v14

    move/from16 v10, v16

    move-wide/from16 v2, v19

    move-object/from16 v0, v21

    move-object/from16 v7, v22

    move/from16 v8, v23

    move-object/from16 v13, p4

    move/from16 v14, p6

    goto/16 :goto_3

    .line 1031
    :catchall_2
    move-exception v0

    monitor-exit p3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    :try_start_11
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    .line 1003
    :catchall_3
    move-exception v0

    goto :goto_8

    :catchall_4
    move-exception v0

    move-object/from16 v13, v24

    move-object/from16 v14, v25

    goto :goto_7

    :catchall_5
    move-exception v0

    move-object v13, v9

    move-object v14, v10

    goto :goto_7

    :catchall_6
    move-exception v0

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move-object v13, v9

    :goto_7
    const/16 v16, 0x0

    :goto_8
    move-object/from16 v5, p4

    move-object v1, v0

    move-wide/from16 v3, v19

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move-object v13, v9

    move/from16 v16, v10

    move-object/from16 v5, p4

    move-object v1, v0

    move-wide v3, v2

    :goto_9
    const-wide/16 v17, 0x0

    goto/16 :goto_17

    .line 1008
    :cond_c
    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move-object v13, v9

    move/from16 v16, v10

    .line 1009
    :goto_a
    const-wide/16 v10, 0x0

    cmp-long v0, v2, v10

    if-lez v0, :cond_d

    neg-long v0, v2

    move-object/from16 v8, p4

    :try_start_12
    invoke-virtual {v8, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    goto :goto_b

    .line 1003
    :catchall_8
    move-exception v0

    goto :goto_d

    .line 1009
    :cond_d
    move-object/from16 v8, p4

    .line 1010
    :goto_b
    nop

    .line 1034
    :try_start_13
    invoke-virtual/range {v22 .. v22}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    :try_start_14
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 1058
    if-eqz v13, :cond_e

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    :try_start_15
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    goto :goto_c

    :catchall_9
    move-exception v0

    .line 1010
    :cond_e
    :goto_c
    return v16

    .line 1053
    :catchall_a
    move-exception v0

    move-wide v3, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto/16 :goto_1c

    .line 1003
    :catchall_b
    move-exception v0

    move-object v1, v0

    move-wide v3, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto/16 :goto_1a

    :catchall_c
    move-exception v0

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v8, v13

    const-wide/16 v10, 0x0

    move-object v13, v9

    :goto_d
    move-object v1, v0

    move-wide v3, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto/16 :goto_17

    .line 1033
    :cond_f
    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v8, v13

    const-wide/16 v10, 0x0

    move-object v13, v9

    :try_start_16
    invoke-virtual/range {v22 .. v22}, Ljava/io/BufferedOutputStream;->flush()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_16

    .line 1034
    :try_start_17
    invoke-virtual/range {v22 .. v22}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_15

    :try_start_18
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_14

    .line 1035
    nop

    .line 1036
    const/4 v14, 0x1

    :try_start_19
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_10

    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto/16 :goto_12

    .line 1040
    :cond_10
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_13

    if-eqz v0, :cond_11

    :try_start_1a
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_d

    goto :goto_e

    .line 1053
    :catchall_d
    move-exception v0

    move-wide v3, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto/16 :goto_15

    .line 1041
    :cond_11
    :goto_e
    :try_start_1b
    invoke-virtual/range {p1 .. p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_13

    if-eqz v0, :cond_14

    .line 1042
    :try_start_1c
    invoke-virtual/range {p5 .. p5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v4

    .line 1043
    invoke-virtual/range {p4 .. p4}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v5

    .line 1044
    monitor-enter p3
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_11

    .line 1045
    :try_start_1d
    const-string v0, "estTotalBytes"

    invoke-virtual {v12, v0, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v5, v6, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 1046
    const-string v7, "speedBps"

    invoke-virtual {v12, v7, v10, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v17

    .line 1047
    cmp-long v7, v17, v10

    if-lez v7, :cond_12

    sub-long/2addr v0, v5

    div-long v0, v0, v17

    invoke-static {v10, v11, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_e

    move-wide/from16 v19, v0

    goto :goto_f

    :cond_12
    move-wide/from16 v19, v10

    .line 1048
    :goto_f
    const/4 v0, 0x0

    move-object/from16 v1, p3

    move-wide/from16 v26, v2

    move-wide v2, v5

    move/from16 v5, p6

    move-wide/from16 v6, v17

    move-wide/from16 v8, v19

    move-wide/from16 v17, v10

    move-object/from16 v10, p13

    move v11, v0

    :try_start_1e
    invoke-static/range {v1 .. v11}, Lcom/reactnativecommunity/webview/NMDownloadManager;->updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V

    .line 1049
    monitor-exit p3
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_10

    .line 1050
    nop

    .line 1058
    if-eqz v13, :cond_13

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    nop

    .line 1050
    :cond_13
    return v14

    .line 1049
    :catchall_e
    move-exception v0

    move-wide/from16 v26, v2

    move-wide/from16 v17, v10

    :goto_10
    :try_start_1f
    monitor-exit p3
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_10

    :try_start_20
    throw v0
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_f

    .line 1053
    :catchall_f
    move-exception v0

    goto :goto_11

    .line 1049
    :catchall_10
    move-exception v0

    goto :goto_10

    .line 1053
    :catchall_11
    move-exception v0

    move-wide/from16 v26, v2

    move-wide/from16 v17, v10

    :goto_11
    move-object/from16 v5, p4

    move-object v9, v13

    move v10, v14

    move-wide/from16 v3, v26

    goto/16 :goto_20

    .line 1052
    :cond_14
    move-wide/from16 v26, v2

    move-wide/from16 v17, v10

    move-wide/from16 v1, v26

    neg-long v3, v1

    move-object/from16 v5, p4

    :try_start_21
    invoke-virtual {v5, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_12

    .line 1058
    if-eqz v13, :cond_1b

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    goto/16 :goto_22

    .line 1036
    :cond_15
    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    .line 1037
    :goto_12
    cmp-long v0, v1, v17

    if-lez v0, :cond_16

    neg-long v3, v1

    :try_start_22
    invoke-virtual {v5, v3, v4}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_12

    goto :goto_13

    .line 1053
    :catchall_12
    move-exception v0

    goto :goto_14

    .line 1038
    :cond_16
    :goto_13
    nop

    .line 1058
    if-eqz v13, :cond_17

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    nop

    .line 1038
    :cond_17
    return v16

    .line 1053
    :catchall_13
    move-exception v0

    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    :goto_14
    move-wide v3, v1

    :goto_15
    move-object v9, v13

    move v10, v14

    goto/16 :goto_20

    :catchall_14
    move-exception v0

    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    move-wide v3, v1

    goto/16 :goto_1c

    .line 1003
    :catchall_15
    move-exception v0

    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    move-wide v3, v1

    goto :goto_19

    :catchall_16
    move-exception v0

    move-wide v1, v2

    move-object v5, v8

    move-wide/from16 v17, v10

    goto :goto_16

    :catchall_17
    move-exception v0

    move-wide v1, v2

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    const-wide/16 v17, 0x0

    move-object v13, v9

    :goto_16
    move-wide v3, v1

    move-object v1, v0

    goto :goto_17

    :catchall_18
    move-exception v0

    move-object v14, v6

    move-object/from16 v22, v7

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    const-wide/16 v17, 0x0

    move-object v13, v9

    move-object v1, v0

    move-wide/from16 v3, v17

    :goto_17
    :try_start_23
    invoke-virtual/range {v22 .. v22}, Ljava/io/BufferedOutputStream;->close()V
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_19

    goto :goto_18

    :catchall_19
    move-exception v0

    move-object v2, v0

    :try_start_24
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_18
    throw v1
    :try_end_24
    .catchall {:try_start_24 .. :try_end_24} :catchall_1a

    :catchall_1a
    move-exception v0

    :goto_19
    move-object v1, v0

    goto :goto_1a

    :catchall_1b
    move-exception v0

    move-object v14, v6

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    const-wide/16 v17, 0x0

    move-object v13, v9

    move-object v1, v0

    move-wide/from16 v3, v17

    :goto_1a
    :try_start_25
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_25
    .catchall {:try_start_25 .. :try_end_25} :catchall_1c

    goto :goto_1b

    :catchall_1c
    move-exception v0

    move-object v2, v0

    :try_start_26
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1b
    throw v1
    :try_end_26
    .catchall {:try_start_26 .. :try_end_26} :catchall_1d

    .line 1053
    :catchall_1d
    move-exception v0

    :goto_1c
    move-object v9, v13

    move/from16 v10, v16

    goto :goto_20

    .line 999
    :cond_18
    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    move-object v13, v9

    .line 1000
    :goto_1d
    :try_start_27
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_27
    .catchall {:try_start_27 .. :try_end_27} :catchall_1e

    goto :goto_1e

    :catchall_1e
    move-exception v0

    .line 1058
    :goto_1e
    if-eqz v13, :cond_1b

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v13}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    :try_start_28
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_28
    .catchall {:try_start_28 .. :try_end_28} :catchall_1f

    goto :goto_22

    :catchall_1f
    move-exception v0

    goto :goto_22

    .line 1053
    :catchall_20
    move-exception v0

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    const-wide/16 v17, 0x0

    move-object v13, v9

    goto :goto_1f

    :catchall_21
    move-exception v0

    move/from16 v23, v8

    move/from16 v16, v10

    move-object v5, v13

    const-wide/16 v17, 0x0

    const/4 v9, 0x0

    :goto_1f
    move-wide/from16 v3, v17

    .line 1054
    :goto_20
    cmp-long v0, v3, v17

    if-lez v0, :cond_19

    neg-long v0, v3

    :try_start_29
    invoke-virtual {v5, v0, v1}, Ljava/util/concurrent/atomic/AtomicLong;->addAndGet(J)J

    .line 1055
    :cond_19
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_29
    .catchall {:try_start_29 .. :try_end_29} :catchall_24

    if-eqz v0, :cond_1a

    goto :goto_23

    .line 1056
    :cond_1a
    const-wide/16 v0, 0x96

    :try_start_2a
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_22

    goto :goto_21

    :catchall_22
    move-exception v0

    .line 1058
    :goto_21
    if-eqz v9, :cond_1b

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    if-nez v10, :cond_1b

    :try_start_2b
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2b
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1f

    .line 988
    :cond_1b
    :goto_22
    add-int/lit8 v8, v23, 0x1

    move/from16 v14, p6

    move-object/from16 v11, p11

    move-object v13, v5

    move/from16 v10, v16

    goto/16 :goto_0

    .line 1058
    :cond_1c
    :goto_23
    if-eqz v9, :cond_1d

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    if-nez v10, :cond_1d

    :try_start_2c
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2c
    .catchall {:try_start_2c .. :try_end_2c} :catchall_23

    goto :goto_24

    :catchall_23
    move-exception v0

    .line 1055
    :cond_1d
    :goto_24
    return v16

    .line 1058
    :catchall_24
    move-exception v0

    move-object v1, v0

    if-eqz v9, :cond_1e

    .line 1059
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->activeConns:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 1060
    if-nez v10, :cond_1e

    :try_start_2d
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_2d
    .catchall {:try_start_2d .. :try_end_2d} :catchall_25

    goto :goto_25

    :catchall_25
    move-exception v0

    .line 1062
    :cond_1e
    :goto_25
    throw v1

    .line 989
    :cond_1f
    move/from16 v16, v10

    :goto_26
    return v16

    .line 1064
    :cond_20
    move/from16 v16, v10

    return v16
.end method

.method public static enforceNetworkPolicyAll()V
    .locals 10

    .line 222
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->checkNetworkBlockReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 223
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 224
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 226
    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v3

    .line 227
    :try_start_0
    sget-object v4, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 228
    sget-object v6, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 229
    if-nez v6, :cond_0

    goto :goto_0

    .line 230
    :cond_0
    const-string v7, "status"

    const-string v8, ""

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 231
    const-string v8, "completed"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto :goto_0

    .line 233
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    const/4 v9, 0x0

    if-nez v8, :cond_3

    .line 234
    const-string v8, "downloading"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 235
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 236
    :cond_2
    const-string v5, "paused"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const-string v5, "waitingNetwork"

    invoke-virtual {v6, v5, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v5, :cond_4

    .line 238
    :try_start_1
    const-string v5, "errorMsg"

    invoke-virtual {v6, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 239
    :catchall_0
    move-exception v5

    :goto_1
    goto :goto_2

    .line 242
    :cond_3
    :try_start_2
    const-string v8, "paused"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "waitingNetwork"

    invoke-virtual {v6, v7, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 243
    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 246
    :cond_4
    :goto_2
    goto :goto_0

    .line 247
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_7

    .line 248
    :cond_6
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V

    .line 250
    :cond_7
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 252
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 253
    invoke-static {v3, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->pauseForNetworkPolicy(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    goto :goto_3

    .line 255
    :cond_8
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 256
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->resumeDownload(Ljava/lang/String;)V

    .line 257
    goto :goto_4

    .line 258
    :cond_9
    return-void

    .line 250
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method private static declared-synchronized ensureServer()V
    .locals 5

    const-class v0, Lcom/reactnativecommunity/webview/NMDownloadManager;

    monitor-enter v0

    .line 288
    :try_start_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sServer:Ljava/net/ServerSocket;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sServer:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->isClosed()Z

    move-result v1

    if-nez v1, :cond_0

    sget v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sPort:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-lez v1, :cond_0

    monitor-exit v0

    return-void

    .line 290
    :cond_0
    :try_start_1
    new-instance v1, Ljava/net/ServerSocket;

    const-string v2, "127.0.0.1"

    invoke-static {v2}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object v2

    const/4 v3, 0x0

    const/16 v4, 0x40

    invoke-direct {v1, v3, v4, v2}, Ljava/net/ServerSocket;-><init>(IILjava/net/InetAddress;)V

    sput-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sServer:Ljava/net/ServerSocket;

    .line 291
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sServer:Ljava/net/ServerSocket;

    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    move-result v1

    sput v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sPort:I

    .line 292
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/reactnativecommunity/webview/NMDownloadManager$2;

    invoke-direct {v2}, Lcom/reactnativecommunity/webview/NMDownloadManager$2;-><init>()V

    const-string v3, "NMHttpServer"

    invoke-direct {v1, v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 312
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 313
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 314
    :catchall_0
    move-exception v1

    :goto_0
    nop

    .line 315
    monitor-exit v0

    return-void

    .line 287
    :catchall_1
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method private static finalizeMetaSuccess(Ljava/lang/String;J)V
    .locals 3

    .line 1384
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1385
    :try_start_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 1386
    if-nez p0, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 1388
    :cond_0
    :try_start_1
    const-string v1, "status"

    const-string v2, "completed"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1389
    const-string v1, "waitingNetwork"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1390
    const-string v1, "downloadedBytes"

    invoke-virtual {p0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1391
    const-string v1, "estTotalBytes"

    invoke-virtual {p0, v1, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1392
    const-string p1, "completedSegs"

    const-string p2, "totalSegs"

    const/4 v1, 0x1

    invoke-virtual {p0, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1393
    const-string p1, "speedBps"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1394
    const-string p1, "etaSec"

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1395
    const-string p1, "errorMsg"

    const-string p2, ""

    invoke-virtual {p0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1396
    const-string p1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1397
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 1398
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 1399
    :try_start_2
    monitor-exit v0

    .line 1400
    return-void

    .line 1399
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method public static getActiveTransport(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 143
    const-string v0, "offline"

    const-string v1, "wifi"

    if-nez p0, :cond_0

    return-object v1

    .line 145
    :cond_0
    :try_start_0
    const-string v2, "connectivity"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 146
    if-nez p0, :cond_1

    return-object v0

    .line 147
    :cond_1
    nop

    .line 148
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v2

    .line 149
    if-nez v2, :cond_2

    return-object v0

    .line 150
    :cond_2
    invoke-virtual {p0, v2}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    .line 151
    if-eqz p0, :cond_7

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_1

    .line 154
    :cond_3
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-nez v2, :cond_6

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    .line 157
    :cond_4
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result p0

    if-eqz p0, :cond_5

    .line 158
    const-string p0, "cellular"

    return-object p0

    .line 160
    :cond_5
    const-string p0, "other"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 155
    :cond_6
    :goto_0
    return-object v1

    .line 152
    :cond_7
    :goto_1
    return-object v0

    .line 169
    :catchall_0
    move-exception p0

    .line 170
    return-object v0
.end method

.method public static getDownloadNetworkPrefsJson()Ljava/lang/String;
    .locals 3

    .line 192
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->loadNetworkPrefsLocked()V

    .line 194
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 195
    const-string v1, "allowWifi"

    sget-boolean v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 196
    const-string v1, "allowCellular"

    sget-boolean v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 197
    const-string v1, "transport"

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getActiveTransport(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 198
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 199
    :catchall_0
    move-exception v0

    .line 200
    const-string v0, "{\"allowWifi\":true,\"allowCellular\":true,\"transport\":\"wifi\"}"

    return-object v0
.end method

.method public static getDownloadsJson()Ljava/lang/String;
    .locals 6

    .line 700
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->ensureServer()V

    .line 702
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 703
    const-string v1, "serverUrl"

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getServerUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 704
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 705
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 706
    :try_start_1
    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 707
    sget-object v5, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    .line 708
    if-eqz v4, :cond_0

    new-instance v5, Lorg/json/JSONObject;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 709
    :cond_0
    goto :goto_0

    .line 710
    :cond_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 711
    :try_start_2
    const-string v2, "items"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 712
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-object v0

    .line 710
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 713
    :catchall_1
    move-exception v0

    .line 714
    const-string v0, "{\"serverUrl\":\"\",\"items\":[]}"

    return-object v0
.end method

.method public static getServerUrl()Ljava/lang/String;
    .locals 2

    .line 283
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->ensureServer()V

    .line 284
    sget v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sPort:I

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://127.0.0.1:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sPort:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static getSubtitleVtt(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 720
    const-string v0, ""

    :try_start_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 721
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez v1, :cond_0

    goto :goto_0

    .line 722
    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-direct {v2, v3, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "sub.vtt"

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 723
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    return-object v0

    .line 724
    :cond_1
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 721
    :cond_2
    :goto_0
    return-object v0

    .line 725
    :catchall_0
    move-exception p0

    .line 726
    return-object v0
.end method

.method private static guessMime(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 486
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 487
    const-string v0, ".m3u8"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "application/vnd.apple.mpegurl"

    return-object p0

    .line 488
    :cond_0
    const-string v0, ".ts"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "video/mp2t"

    return-object p0

    .line 489
    :cond_1
    const-string v0, ".m4s"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p0, "video/iso.segment"

    return-object p0

    .line 490
    :cond_2
    const-string v0, ".vtt"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "text/vtt; charset=utf-8"

    return-object p0

    .line 491
    :cond_3
    const-string v0, ".mp4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string p0, "video/mp4"

    return-object p0

    .line 492
    :cond_4
    const-string v0, ".jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, ".jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 493
    :cond_5
    const-string v0, ".webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    const-string p0, "image/webp"

    return-object p0

    .line 494
    :cond_6
    const-string p0, "application/octet-stream"

    return-object p0

    .line 492
    :cond_7
    :goto_0
    const-string p0, "image/jpeg"

    return-object p0
.end method

.method private static handleHttpClient(Ljava/net/Socket;)V
    .locals 11

    .line 319
    const/16 v0, 0x3a98

    :try_start_0
    invoke-virtual {p0, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 320
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 321
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    .line 322
    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_d

    .line 323
    :cond_0
    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 324
    array-length v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    const/4 v3, 0x2

    if-ge v2, v3, :cond_1

    .line 393
    :try_start_1
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 324
    :goto_0
    return-void

    .line 325
    :cond_1
    const/4 v2, 0x0

    :try_start_2
    aget-object v3, v1, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 326
    const/4 v4, 0x1

    aget-object v1, v1, v4

    .line 327
    const/16 v5, 0x3f

    invoke-virtual {v1, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 328
    if-ltz v5, :cond_2

    invoke-virtual {v1, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 330
    :cond_2
    const/4 v5, 0x0

    .line 332
    :goto_1
    invoke-virtual {v0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 333
    const/16 v7, 0x3a

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    .line 334
    if-lez v7, :cond_3

    .line 335
    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 336
    const-string v9, "range"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    .line 337
    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 340
    :cond_3
    goto :goto_1

    .line 342
    :cond_4
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0

    .line 343
    const-string v6, "OPTIONS"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 344
    const-string v1, "HTTP/1.1 204 No Content\r\nAccess-Control-Allow-Origin: *\r\nAccess-Control-Allow-Methods: GET, HEAD, OPTIONS\r\nAccess-Control-Allow-Headers: Range, Content-Type, Origin, Accept\r\nAccess-Control-Max-Age: 86400\r\nConnection: close\r\n\r\n"

    .line 350
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 351
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_a

    .line 393
    :try_start_3
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    .line 352
    :goto_2
    return-void

    .line 355
    :cond_5
    :try_start_4
    const-string v6, "/offline.html"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_a

    const-string v7, "HEAD"

    if-eqz v6, :cond_6

    .line 356
    :try_start_5
    const-string v1, "offline.html"

    const-string v2, "text/html; charset=utf-8"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->serveAsset(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    .line 393
    :try_start_6
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception p0

    .line 357
    :goto_3
    return-void

    .line 359
    :cond_6
    :try_start_7
    const-string v6, "/assets/hls.min.js"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    .line 360
    const-string v1, "hls.min.js"

    const-string v2, "application/javascript; charset=utf-8"

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->serveAsset(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    .line 393
    :try_start_8
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    .line 361
    :goto_4
    return-void

    .line 363
    :cond_7
    :try_start_9
    const-string v6, "/dl/"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_a

    const-string v8, "Not found"

    const-string v9, "404 Not Found"

    if-eqz v6, :cond_f

    .line 364
    const/4 v6, 0x4

    :try_start_a
    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 365
    const/16 v6, 0x2f

    invoke-virtual {v1, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    .line 366
    if-lez v6, :cond_e

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v4

    if-lt v6, v10, :cond_8

    goto/16 :goto_b

    .line 370
    :cond_8
    invoke-virtual {v1, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 371
    add-int/2addr v6, v4

    invoke-virtual {v1, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 372
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    sget-object v4, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez v4, :cond_9

    goto :goto_9

    .line 376
    :cond_9
    new-instance v4, Ljava/io/File;

    sget-object v6, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-direct {v4, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 377
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 378
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_7

    .line 382
    :cond_a
    invoke-virtual {v2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 383
    const-string v1, "403 Forbidden"

    const-string v2, "Forbidden"

    invoke-static {v0, v1, v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    .line 393
    :try_start_b
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception p0

    .line 384
    :goto_5
    return-void

    .line 386
    :cond_b
    :try_start_c
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->guessMime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v0, v2, v1, v5, v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->serveFile(Ljava/io/OutputStream;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    .line 393
    :try_start_d
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception p0

    .line 387
    :goto_6
    return-void

    .line 379
    :cond_c
    :goto_7
    :try_start_e
    const-string v1, "Missing file"

    invoke-static {v0, v9, v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    .line 393
    :try_start_f
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception p0

    .line 380
    :goto_8
    return-void

    .line 373
    :cond_d
    :goto_9
    :try_start_10
    invoke-static {v0, v9, v8}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_a

    .line 393
    :try_start_11
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_a

    :catchall_7
    move-exception p0

    .line 374
    :goto_a
    return-void

    .line 367
    :cond_e
    :goto_b
    :try_start_12
    invoke-static {v0, v9, v8}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 393
    :try_start_13
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception p0

    .line 368
    :goto_c
    return-void

    .line 390
    :cond_f
    :try_start_14
    invoke-static {v0, v9, v8}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 393
    :try_start_15
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_b

    goto :goto_f

    :cond_10
    :goto_d
    :try_start_16
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_9

    goto :goto_e

    :catchall_9
    move-exception p0

    .line 322
    :goto_e
    return-void

    .line 391
    :catchall_a
    move-exception v0

    .line 393
    :try_start_17
    invoke-virtual {p0}, Ljava/net/Socket;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception p0

    .line 394
    nop

    .line 395
    :goto_f
    return-void
.end method

.method public static handleOfflineError(Landroid/webkit/WebView;ILjava/lang/String;)Z
    .locals 2

    .line 1485
    const/4 v0, 0x0

    if-eqz p0, :cond_a

    if-nez p2, :cond_0

    goto :goto_3

    .line 1486
    :cond_0
    const-string v1, "http://127.0.0.1:"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "file://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    .line 1487
    :cond_1
    const-string v1, "http://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "https://"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 1488
    :cond_2
    const-string v1, "userver."

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "doubleclick"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    .line 1489
    :cond_3
    if-ltz p1, :cond_4

    return v0

    .line 1490
    :cond_4
    sget-object p1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-nez p1, :cond_5

    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->init(Landroid/content/Context;)V

    .line 1491
    :cond_5
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getServerUrl()Ljava/lang/String;

    move-result-object p1

    .line 1492
    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_0

    .line 1493
    :cond_6
    new-instance p2, Lcom/reactnativecommunity/webview/NMDownloadManager$8;

    invoke-direct {p2, p0, p1}, Lcom/reactnativecommunity/webview/NMDownloadManager$8;-><init>(Landroid/webkit/WebView;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 1503
    const/4 p0, 0x1

    return p0

    .line 1492
    :cond_7
    :goto_0
    return v0

    .line 1488
    :cond_8
    :goto_1
    return v0

    .line 1486
    :cond_9
    :goto_2
    return v0

    .line 1485
    :cond_a
    :goto_3
    return v0
.end method

.method private static httpGetText(Ljava/lang/String;I)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1647
    nop

    .line 1649
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1650
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 1651
    const/4 v0, 0x1

    :try_start_1
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1652
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1653
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1654
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1655
    const-string p1, "User-Agent"

    const-string v1, "Mozilla/5.0 (Linux; Android 15) AppleWebKit/537.36 Chrome/131.0 Mobile Safari/537.36"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1656
    const-string p1, "Accept"

    const-string v1, "application/atom+xml,text/html,application/xhtml+xml,*/*"

    invoke-virtual {p0, p1, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1657
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    .line 1658
    const/16 v1, 0xc8

    if-lt p1, v1, :cond_2

    const/16 v1, 0x12c

    if-ge p1, v1, :cond_2

    .line 1661
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1662
    new-instance v1, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/16 v3, 0x4000

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 1663
    :try_start_2
    new-array v2, v3, [B

    .line 1665
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    invoke-virtual {p1, v2, v0, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    .line 1666
    :cond_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 1667
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p1, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 1669
    if-eqz p0, :cond_1

    :try_start_4
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 1667
    :cond_1
    :goto_1
    return-object v0

    .line 1662
    :catchall_1
    move-exception p1

    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :try_start_6
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    .line 1659
    :cond_2
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1669
    :catchall_3
    move-exception p1

    move-object v0, p0

    goto :goto_3

    :catchall_4
    move-exception p1

    :goto_3
    if-eqz v0, :cond_3

    :try_start_7
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception p0

    .line 1670
    :cond_3
    :goto_4
    throw p1
.end method

.method public static declared-synchronized init(Landroid/content/Context;)V
    .locals 3

    const-class v0, Lcom/reactnativecommunity/webview/NMDownloadManager;

    monitor-enter v0

    .line 93
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 94
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    .line 95
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->loadNetworkPrefsLocked()V

    .line 96
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez p0, :cond_1

    .line 97
    new-instance p0, Ljava/io/File;

    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "nm_downloads"

    invoke-direct {p0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    .line 98
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 100
    :cond_1
    sget-boolean p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sInitialized:Z

    if-nez p0, :cond_2

    .line 101
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->loadIndexLocked()V

    .line 102
    const/4 p0, 0x1

    sput-boolean p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sInitialized:Z

    .line 104
    :cond_2
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->registerNetworkCallbackOnce()V

    .line 105
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->ensureServer()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    monitor-exit v0

    return-void

    .line 92
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static isNetworkOnline(Landroid/content/Context;)Z
    .locals 3

    .line 1509
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 1511
    :cond_0
    :try_start_0
    const-string v1, "connectivity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/ConnectivityManager;

    .line 1512
    if-nez p0, :cond_1

    return v0

    .line 1513
    :cond_1
    nop

    .line 1514
    invoke-virtual {p0}, Landroid/net/ConnectivityManager;->getActiveNetwork()Landroid/net/Network;

    move-result-object v1

    .line 1515
    const/4 v2, 0x0

    if-nez v1, :cond_2

    return v2

    .line 1516
    :cond_2
    invoke-virtual {p0, v1}, Landroid/net/ConnectivityManager;->getNetworkCapabilities(Landroid/net/Network;)Landroid/net/NetworkCapabilities;

    move-result-object p0

    .line 1517
    if-eqz p0, :cond_3

    const/16 v1, 0xc

    invoke-virtual {p0, v1}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move v0, v2

    :goto_0
    return v0

    .line 1522
    :catchall_0
    move-exception p0

    .line 1523
    return v0
.end method

.method private static launchWorker(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 4

    .line 731
    new-instance v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;-><init>(Lcom/reactnativecommunity/webview/NMDownloadManager$1;)V

    .line 732
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/reactnativecommunity/webview/NMDownloadManager$4;

    invoke-direct {v2, p1, v0, p0}, Lcom/reactnativecommunity/webview/NMDownloadManager$4;-><init>(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "NMDownload-"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 750
    iput-object v1, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->workerThread:Ljava/lang/Thread;

    .line 751
    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 752
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 753
    return-void
.end method

.method private static loadIndexLocked()V
    .locals 8

    .line 1419
    const-string v0, "status"

    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez v1, :cond_0

    return-void

    .line 1420
    :cond_0
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    const-string v3, "index.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1421
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    .line 1423
    :cond_1
    :try_start_0
    new-instance v2, Lorg/json/JSONArray;

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1424
    nop

    .line 1425
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_5

    .line 1426
    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1427
    if-nez v4, :cond_2

    goto :goto_1

    .line 1428
    :cond_2
    const-string v5, "id"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1429
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_1

    .line 1430
    :cond_3
    const-string v6, "downloading"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1431
    const-string v3, "paused"

    invoke-virtual {v4, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1432
    const-string v3, "speedBps"

    const-wide/16 v6, 0x0

    invoke-virtual {v4, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1433
    const-string v3, "etaSec"

    invoke-virtual {v4, v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1434
    const/4 v3, 0x1

    .line 1436
    :cond_4
    sget-object v6, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v6, v5, v4}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1437
    sget-object v4, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1425
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1439
    :cond_5
    if-eqz v3, :cond_6

    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 1440
    :catchall_0
    move-exception v0

    :cond_6
    :goto_2
    nop

    .line 1441
    return-void
.end method

.method private static loadNetworkPrefsLocked()V
    .locals 3

    .line 110
    :try_start_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 111
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    const-string v1, "nm_dl_network_prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 112
    const-string v1, "allow_wifi"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    .line 113
    const-string v1, "allow_cellular"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 114
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 115
    return-void
.end method

.method private static markError(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1403
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 1404
    :try_start_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 1405
    if-nez p0, :cond_0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 1407
    :cond_0
    :try_start_1
    const-string v1, "status"

    const-string v2, "error"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1408
    const-string v1, "waitingNetwork"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1409
    const-string v1, "speedBps"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1410
    const-string v1, "etaSec"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1411
    const-string v1, "errorMsg"

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "Download failed"

    :goto_0
    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1412
    const-string p1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1413
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 1414
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 1415
    :try_start_2
    monitor-exit v0

    .line 1416
    return-void

    .line 1415
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static openConn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1330
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 1331
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    .line 1332
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 1333
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1334
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 1335
    const/16 v0, 0x4e20

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1336
    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1337
    const-string v0, "Connection"

    const-string v1, "keep-alive"

    invoke-virtual {p0, v0, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1338
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "User-Agent"

    invoke-virtual {p0, v0, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1339
    :cond_0
    if-eqz p3, :cond_1

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "Referer"

    invoke-virtual {p0, p1, p3}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1340
    :cond_1
    if-eqz p2, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "Cookie"

    invoke-virtual {p0, p1, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1341
    :cond_2
    const-wide/16 p1, 0x0

    cmp-long p1, p4, p1

    if-lez p1, :cond_3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "bytes="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Range"

    invoke-virtual {p0, p2, p1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1342
    :cond_3
    return-object p0
.end method

.method public static pauseDownload(Ljava/lang/String;)V
    .locals 4

    .line 594
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 595
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    .line 596
    if-eqz v0, :cond_0

    .line 597
    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 598
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 600
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 601
    :try_start_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 602
    if-eqz p0, :cond_1

    const-string v1, "completed"

    const-string v2, "status"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v1, :cond_1

    .line 604
    :try_start_1
    const-string v1, "status"

    const-string v2, "paused"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 605
    const-string v1, "waitingNetwork"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 606
    const-string v1, "errorMsg"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 607
    const-string v1, "speedBps"

    const-wide/16 v2, 0x0

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 608
    const-string v1, "etaSec"

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 609
    const-string v1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 610
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 611
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 613
    :cond_1
    :try_start_2
    monitor-exit v0

    .line 614
    return-void

    .line 613
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static pauseForNetworkPolicy(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 261
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    .line 262
    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 263
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 264
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 266
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 267
    :try_start_0
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lorg/json/JSONObject;

    .line 268
    if-eqz p0, :cond_1

    const-string v2, "completed"

    const-string v3, "status"

    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v2, :cond_1

    .line 270
    :try_start_1
    const-string v2, "status"

    const-string v3, "paused"

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 271
    const-string v2, "waitingNetwork"

    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 272
    const-string v1, "errorMsg"

    invoke-virtual {p0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 273
    const-string p1, "speedBps"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 274
    const-string p1, "etaSec"

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 275
    const-string p1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 276
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 277
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 279
    :cond_1
    :try_start_2
    monitor-exit v0

    .line 280
    return-void

    .line 279
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0
.end method

.method private static readUtf8(Ljava/io/File;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1475
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1476
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 1477
    const/16 p0, 0x4000

    :try_start_0
    new-array p0, p0, [B

    .line 1479
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/FileInputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 1480
    :cond_0
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 1481
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object p0

    .line 1476
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method private static registerNetworkCallbackOnce()V
    .locals 2

    .line 118
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sNetCallbackRegistered:Z

    if-nez v0, :cond_1

    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 120
    :try_start_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 121
    if-nez v0, :cond_0

    return-void

    .line 122
    :cond_0
    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$1;

    invoke-direct {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager$1;-><init>()V

    invoke-virtual {v0, v1}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;)V

    .line 138
    const/4 v0, 0x1

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sNetCallbackRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 139
    :catchall_0
    move-exception v0

    :goto_0
    nop

    .line 140
    return-void

    .line 118
    :cond_1
    return-void
.end method

.method public static resumeDownload(Ljava/lang/String;)V
    .locals 7

    .line 617
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 618
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 619
    if-nez v0, :cond_0

    return-void

    .line 620
    :cond_0
    const-string v1, "completed"

    const-string v2, "status"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 622
    :cond_1
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->checkNetworkBlockReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 623
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-nez v2, :cond_3

    .line 624
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 626
    :try_start_0
    const-string p0, "status"

    const-string v5, "paused"

    invoke-virtual {v0, p0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 627
    const-string p0, "waitingNetwork"

    const/4 v5, 0x1

    invoke-virtual {v0, p0, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 628
    const-string p0, "errorMsg"

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 629
    const-string p0, "speedBps"

    invoke-virtual {v0, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 630
    const-string p0, "etaSec"

    invoke-virtual {v0, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 631
    const-string p0, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, p0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 632
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 633
    :catchall_0
    move-exception p0

    :goto_0
    nop

    .line 634
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 635
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-eqz p0, :cond_2

    .line 636
    nop

    .line 637
    new-instance p0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v0, Lcom/reactnativecommunity/webview/NMDownloadManager$3;

    invoke-direct {v0, v1}, Lcom/reactnativecommunity/webview/NMDownloadManager$3;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 644
    :cond_2
    return-void

    .line 634
    :catchall_1
    move-exception p0

    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    .line 647
    :cond_3
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    .line 648
    if-eqz v1, :cond_4

    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_4

    return-void

    .line 650
    :cond_4
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v2

    .line 652
    :try_start_3
    const-string v5, "status"

    const-string v6, "downloading"

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 653
    const-string v5, "waitingNetwork"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 654
    const-string v5, "errorMsg"

    const-string v6, ""

    invoke-virtual {v0, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 655
    const-string v5, "speedBps"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 656
    const-string v5, "etaSec"

    invoke-virtual {v0, v5, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 657
    const-string v3, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 658
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_1

    .line 659
    :catchall_2
    move-exception v0

    :goto_1
    nop

    .line 660
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 661
    invoke-static {p0, v1}, Lcom/reactnativecommunity/webview/NMDownloadManager;->launchWorker(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 662
    return-void

    .line 660
    :catchall_3
    move-exception p0

    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    throw p0
.end method

.method private static runJob(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    .locals 47

    .line 757
    move-object/from16 v1, p0

    move-object/from16 v15, p1

    const-string v0, ""

    :try_start_0
    new-instance v14, Ljava/io/File;

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-direct {v14, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 758
    new-instance v2, Ljava/io/File;

    const-string v3, "job.json"

    invoke-direct {v2, v14, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 759
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    .line 760
    const-string v0, "Missing job configuration"

    invoke-static {v1, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 761
    return-void

    .line 763
    :cond_0
    :try_start_1
    new-instance v13, Lorg/json/JSONObject;

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->readUtf8(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 764
    const-string v2, "userAgent"

    const-string v3, "Mozilla/5.0"

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    .line 765
    const-string v2, "cookies"

    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    .line 766
    const-string v2, "referer"

    const-string v3, "https://net89.cc/"

    invoke-virtual {v13, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    .line 768
    const-string v2, "poster"

    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 769
    new-instance v3, Ljava/io/File;

    const-string v4, "poster.jpg"

    invoke-direct {v3, v14, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 770
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const-wide/16 v8, 0x0

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v4, v4, v8

    if-nez v4, :cond_2

    .line 771
    :cond_1
    const-string v5, ""

    move-object/from16 v4, v18

    move-object/from16 v6, v20

    move-object/from16 v7, p1

    invoke-static/range {v2 .. v7}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadSimpleFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 774
    :cond_2
    iget-object v2, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_26

    iget-object v2, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v2, v1

    move-object v1, v15

    goto/16 :goto_14

    .line 776
    :cond_3
    const-string v2, "isMp4"

    const/4 v12, 0x0

    invoke-virtual {v13, v2, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 777
    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    move-object/from16 v32, v3

    check-cast v32, Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 778
    if-nez v32, :cond_4

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 778
    return-void

    .line 780
    :cond_4
    :try_start_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x1

    new-array v11, v5, [J

    aput-wide v3, v11, v12

    .line 782
    if-eqz v2, :cond_9

    .line 783
    const-string v2, "mp4Url"

    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 784
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 785
    const-string v0, "Empty media URL"

    invoke-static {v1, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 786
    return-void

    .line 788
    :cond_5
    :try_start_3
    new-instance v0, Ljava/io/File;

    const-string v3, "media.mp4"

    invoke-direct {v0, v14, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 789
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_8

    .line 790
    move-object v3, v14

    move-object v4, v0

    move-object/from16 v5, v32

    move-object/from16 v6, v18

    move-object/from16 v7, v19

    move-object/from16 v8, v20

    move-object/from16 v9, p1

    move-object v10, v11

    invoke-static/range {v2 .. v10}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadMp4MultiRange(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;[J)Z

    move-result v2

    .line 791
    iget-object v3, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_0

    .line 792
    :cond_6
    if-nez v2, :cond_8

    .line 793
    const-string v0, "MP4 download failed"

    invoke-static {v1, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 794
    return-void

    .line 942
    :cond_7
    :goto_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 791
    return-void

    .line 797
    :cond_8
    :try_start_4
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->finalizeMetaSuccess(Ljava/lang/String;J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v1, v15}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 798
    return-void

    .line 802
    :cond_9
    :try_start_5
    const-string v2, "videoSegUrls"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 803
    const-string v2, "videoDurations"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v33

    .line 804
    const-string v2, "audioSegUrls"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 805
    const-string v2, "audioDurations"

    invoke-virtual {v13, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v34

    .line 806
    const-string v2, "videoKeyUrl"

    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v35

    .line 807
    const-string v2, "audioKeyUrl"

    invoke-virtual {v13, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v36

    .line 809
    if-eqz v10, :cond_25

    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-nez v2, :cond_a

    move-object v2, v1

    move-object v1, v15

    goto/16 :goto_13

    .line 814
    :cond_a
    invoke-virtual/range {v35 .. v35}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    const-string v6, "v_key.bin"

    if-nez v2, :cond_d

    .line 815
    :try_start_6
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v14, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 816
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v2, v4, v8

    if-nez v2, :cond_b

    goto :goto_1

    :cond_b
    move-object/from16 v37, v6

    move-object v12, v7

    goto :goto_2

    .line 817
    :cond_c
    :goto_1
    move-object/from16 v2, v35

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v37, v6

    move-object/from16 v6, v20

    move-object v12, v7

    move-object/from16 v7, p1

    invoke-static/range {v2 .. v7}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadSimpleFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    goto :goto_2

    .line 814
    :cond_d
    move-object/from16 v37, v6

    move-object v12, v7

    .line 820
    :goto_2
    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    const-string v7, "a_key.bin"

    if-nez v2, :cond_10

    .line 821
    :try_start_7
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v14, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 822
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v2, v4, v8

    if-nez v2, :cond_e

    goto :goto_3

    :cond_e
    move-object/from16 v38, v7

    goto :goto_4

    .line 823
    :cond_f
    :goto_3
    move-object/from16 v2, v36

    move-object/from16 v4, v18

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object/from16 v38, v7

    move-object/from16 v7, p1

    invoke-static/range {v2 .. v7}, Lcom/reactnativecommunity/webview/NMDownloadManager;->downloadSimpleFile(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    goto :goto_4

    .line 820
    :cond_10
    move-object/from16 v38, v7

    .line 827
    :goto_4
    iget-object v2, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-nez v2, :cond_24

    iget-object v2, v15, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_11

    move-object v2, v1

    move-object v1, v15

    goto/16 :goto_12

    .line 829
    :cond_11
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v7

    .line 830
    if-eqz v12, :cond_12

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v2

    move v6, v2

    goto :goto_5

    :cond_12
    const/4 v6, 0x0

    .line 831
    :goto_5
    add-int v39, v7, v6

    .line 833
    nop

    .line 834
    nop

    .line 835
    new-instance v5, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    .line 837
    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 838
    move-wide/from16 v40, v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_6
    if-ge v3, v2, :cond_17

    .line 839
    if-ge v3, v7, :cond_14

    .line 840
    :try_start_8
    new-instance v8, Ljava/io/File;

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    move/from16 v17, v2

    const-string v2, "v_%05d.ts"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    move/from16 v44, v7

    filled-new-array/range {v21 .. v21}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v9, v2, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v8, v14, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 841
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    if-eqz v2, :cond_13

    :try_start_9
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v21

    const-wide/16 v23, 0x0

    cmp-long v2, v21, v23

    if-lez v2, :cond_13

    .line 842
    invoke-virtual {v8}, Ljava/io/File;->length()J

    move-result-wide v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    move-wide/from16 v1, v40

    add-long v40, v1, v7

    .line 843
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v21, v10

    move-wide/from16 v1, v40

    move-object/from16 v41, v0

    move-object/from16 v40, v13

    goto :goto_7

    .line 937
    :catchall_0
    move-exception v0

    move-object/from16 v2, p0

    goto/16 :goto_15

    .line 841
    :cond_13
    move-wide/from16 v1, v40

    .line 845
    :try_start_a
    new-instance v7, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;

    invoke-virtual {v10, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v21, v10

    new-instance v10, Ljava/io/File;

    move-object/from16 v40, v13

    sget-object v13, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v15, "v_%05d.part"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    move-object/from16 v41, v0

    filled-new-array/range {v22 .. v22}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v13, v15, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v10, v14, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v9, v10, v8}, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;-><init>(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v5, v7}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 839
    :cond_14
    move/from16 v17, v2

    move/from16 v44, v7

    move-object/from16 v21, v10

    move-wide/from16 v1, v40

    move-object/from16 v41, v0

    move-object/from16 v40, v13

    .line 848
    :goto_7
    if-ge v3, v6, :cond_16

    .line 849
    new-instance v0, Ljava/io/File;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "a_%05d.ts"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v14, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 850
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_15

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-lez v7, :cond_15

    .line 851
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v7

    add-long/2addr v1, v7

    .line 852
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 854
    :cond_15
    new-instance v7, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;

    invoke-virtual {v12, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/io/File;

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v13, "a_%05d.part"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    filled-new-array {v15}, [Ljava/lang/Object;

    move-result-object v15

    invoke-static {v10, v13, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v14, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v7, v8, v9, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;-><init>(Ljava/lang/String;Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v5, v7}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    .line 838
    :cond_16
    :goto_8
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v15, p1

    move-object/from16 v10, v21

    move-object/from16 v13, v40

    move-object/from16 v0, v41

    move/from16 v7, v44

    const-wide/16 v8, 0x0

    move-wide/from16 v40, v1

    move/from16 v2, v17

    move-object/from16 v1, p0

    goto/16 :goto_6

    .line 858
    :cond_17
    move/from16 v44, v7

    move-wide/from16 v1, v40

    move-object/from16 v41, v0

    move-object/from16 v40, v13

    const-wide/16 v28, 0x0

    const/16 v31, 0x1

    const-wide/16 v26, 0x0

    move-object/from16 v21, v32

    move-wide/from16 v22, v1

    move/from16 v24, v4

    move/from16 v25, v39

    move-object/from16 v30, v11

    invoke-static/range {v21 .. v31}, Lcom/reactnativecommunity/webview/NMDownloadManager;->updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V

    .line 860
    invoke-virtual {v5}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    .line 861
    if-lez v0, :cond_1d

    .line 862
    new-instance v15, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v15, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 863
    new-instance v1, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v1, v4}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 864
    new-instance v13, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v2, 0x0

    invoke-direct {v13, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 865
    new-instance v12, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v12, v2, v3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    .line 866
    new-instance v10, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v9, 0x0

    invoke-direct {v10, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 867
    filled-new-array/range {v41 .. v41}, [Ljava/lang/String;

    move-result-object v21

    .line 869
    const/16 v2, 0xa

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 870
    new-instance v8, Ljava/util/concurrent/CountDownLatch;

    invoke-direct {v8, v0}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 871
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v7
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 872
    move v4, v9

    :goto_9
    if-ge v4, v0, :cond_18

    .line 873
    :try_start_b
    new-instance v3, Lcom/reactnativecommunity/webview/NMDownloadManager$5;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    move-object v2, v3

    move/from16 v22, v0

    move-object v0, v3

    move-object/from16 v3, p1

    move/from16 v23, v4

    move-object v4, v10

    move-object/from16 v24, v5

    move/from16 v28, v6

    move/from16 v6, v39

    move-object/from16 v45, v7

    move/from16 v25, v44

    move-object v7, v1

    move-object/from16 v26, v8

    move-object/from16 v8, v32

    move/from16 v16, v9

    move-object v9, v15

    move-object/from16 v27, v10

    move-object/from16 v10, v18

    move-object/from16 v29, v11

    move-object/from16 v11, v19

    move-object/from16 v30, v12

    move/from16 v31, v16

    move-object/from16 v12, v20

    move-object/from16 v42, v1

    move-object/from16 v1, v40

    move-object/from16 v40, v13

    move-object/from16 v43, v1

    move-object v1, v14

    move-object/from16 v14, v30

    move-object/from16 v44, v1

    move-object/from16 v46, v15

    move-object/from16 v1, p1

    move-object/from16 v15, v29

    move-object/from16 v16, v21

    move-object/from16 v17, v26

    :try_start_c
    invoke-direct/range {v2 .. v17}, Lcom/reactnativecommunity/webview/NMDownloadManager$5;-><init>(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/ConcurrentLinkedQueue;ILjava/util/concurrent/atomic/AtomicInteger;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[J[Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V

    move-object/from16 v2, v45

    invoke-interface {v2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 872
    add-int/lit8 v4, v23, 0x1

    move-object v7, v2

    move/from16 v0, v22

    move-object/from16 v5, v24

    move-object/from16 v8, v26

    move-object/from16 v10, v27

    move/from16 v6, v28

    move-object/from16 v11, v29

    move-object/from16 v12, v30

    move/from16 v9, v31

    move-object/from16 v13, v40

    move-object/from16 v1, v42

    move-object/from16 v40, v43

    move-object/from16 v14, v44

    move-object/from16 v15, v46

    move/from16 v44, v25

    goto :goto_9

    .line 937
    :catchall_1
    move-exception v0

    move-object/from16 v1, p1

    goto :goto_c

    .line 906
    :cond_18
    move-object/from16 v1, p1

    move/from16 v28, v6

    move-object v2, v7

    move-object/from16 v26, v8

    move/from16 v31, v9

    move-object/from16 v27, v10

    move-object/from16 v46, v15

    move-object/from16 v43, v40

    move/from16 v25, v44

    move-object/from16 v44, v14

    invoke-virtual/range {v26 .. v26}, Ljava/util/concurrent/CountDownLatch;->await()V

    .line 907
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 909
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_19

    move-object/from16 v2, p0

    goto :goto_b

    .line 910
    :cond_19
    invoke-virtual/range {v27 .. v27}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 911
    aget-object v0, v21, v31

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "Download interrupted"

    goto :goto_a

    :cond_1a
    aget-object v0, v21, v31
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    :goto_a
    move-object/from16 v2, p0

    :try_start_d
    invoke-static {v2, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 912
    return-void

    .line 914
    :cond_1b
    move-object/from16 v2, p0

    :try_start_e
    invoke-virtual/range {v46 .. v46}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    goto :goto_d

    .line 909
    :cond_1c
    move-object/from16 v2, p0

    .line 942
    :goto_b
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 909
    return-void

    .line 937
    :catchall_2
    move-exception v0

    :goto_c
    move-object/from16 v2, p0

    goto/16 :goto_16

    .line 861
    :cond_1d
    move-wide v8, v1

    move/from16 v28, v6

    move-object/from16 v43, v40

    move/from16 v25, v44

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    move-object/from16 v44, v14

    move-wide v3, v8

    .line 917
    :goto_d
    :try_start_f
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1e

    goto/16 :goto_11

    .line 919
    :cond_1e
    new-instance v0, Ljava/io/File;

    const-string v5, "video.m3u8"

    move-object/from16 v6, v44

    invoke-direct {v0, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v22, "v_"

    invoke-virtual/range {v35 .. v35}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1f

    goto :goto_e

    :cond_1f
    move-object/from16 v37, v41

    :goto_e
    const-string v5, "videoKeyMethod"

    move-object/from16 v8, v41

    move-object/from16 v7, v43

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v5, "videoKeyIv"

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v21, v0

    move/from16 v23, v25

    move-object/from16 v24, v33

    move-object/from16 v25, v37

    invoke-static/range {v21 .. v27}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writePlaylistM3u8(Ljava/io/File;Ljava/lang/String;ILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 920
    if-lez v28, :cond_21

    .line 921
    new-instance v0, Ljava/io/File;

    const-string v5, "audio.m3u8"

    invoke-direct {v0, v6, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v22, "a_"

    invoke-virtual/range {v36 .. v36}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_20

    move-object/from16 v25, v38

    goto :goto_f

    :cond_20
    move-object/from16 v25, v8

    :goto_f
    const-string v5, "audioKeyMethod"

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v5, "audioKeyIv"

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v21, v0

    move/from16 v23, v28

    move-object/from16 v24, v34

    invoke-static/range {v21 .. v27}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writePlaylistM3u8(Ljava/io/File;Ljava/lang/String;ILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 923
    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 924
    const-string v5, "#EXTM3U\n#EXT-X-VERSION:3\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 925
    if-lez v28, :cond_22

    .line 926
    const-string v5, "audioLang"

    const-string v8, "und"

    invoke-virtual {v7, v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 927
    const-string v8, "audioLabel"

    const-string v9, "Audio"

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 928
    const-string v8, "#EXT-X-MEDIA:TYPE=AUDIO,GROUP-ID=\"aac\",LANGUAGE=\""

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "\",NAME=\""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\",AUTOSELECT=YES,DEFAULT=YES,URI=\"audio.m3u8\"\n"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 929
    const-string v5, "#EXT-X-STREAM-INF:BANDWIDTH=1200000,AUDIO=\"aac\"\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 930
    goto :goto_10

    .line 931
    :cond_22
    const-string v5, "#EXT-X-STREAM-INF:BANDWIDTH=1200000\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 933
    :goto_10
    const-string v5, "video.m3u8\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 934
    new-instance v5, Ljava/io/File;

    const-string v7, "master.m3u8"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 936
    invoke-static {v2, v3, v4}, Lcom/reactnativecommunity/webview/NMDownloadManager;->finalizeMetaSuccess(Ljava/lang/String;J)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    goto :goto_18

    .line 942
    :cond_23
    :goto_11
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 917
    return-void

    .line 937
    :catchall_3
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v1, p1

    goto :goto_16

    .line 827
    :cond_24
    move-object v2, v1

    move-object v1, v15

    .line 942
    :goto_12
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 827
    return-void

    .line 809
    :cond_25
    move-object v2, v1

    move-object v1, v15

    .line 810
    :goto_13
    :try_start_10
    const-string v0, "No stream segments found"

    invoke-static {v2, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_4

    .line 942
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 811
    return-void

    .line 937
    :catchall_4
    move-exception v0

    goto :goto_16

    .line 774
    :cond_26
    move-object v2, v1

    move-object v1, v15

    .line 942
    :goto_14
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 774
    return-void

    .line 937
    :catchall_5
    move-exception v0

    move-object v2, v1

    :goto_15
    move-object v1, v15

    .line 938
    :goto_16
    :try_start_11
    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_28

    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_28

    .line 939
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_27

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_17

    :cond_27
    const-string v0, "Download failed"

    :goto_17
    invoke-static {v2, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->markError(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 942
    :cond_28
    :goto_18
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 943
    nop

    .line 944
    return-void

    .line 942
    :catchall_6
    move-exception v0

    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 943
    throw v0
.end method

.method private static sanitizeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 498
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 499
    :cond_0
    const-string v1, "[^A-Za-z0-9_.-]"

    const-string v2, "_"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 500
    const-string v1, ".."

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    .line 501
    :cond_1
    return-object p0
.end method

.method private static saveIndexLocked()V
    .locals 5

    .line 1444
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez v0, :cond_0

    return-void

    .line 1446
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 1447
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1448
    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 1449
    if-eqz v2, :cond_1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 1450
    :cond_1
    goto :goto_0

    .line 1451
    :cond_2
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    const-string v3, "index.json.tmp"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1452
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    const-string v4, "index.json"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1453
    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 1454
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1455
    :cond_3
    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 1456
    :catchall_0
    move-exception v0

    :goto_1
    nop

    .line 1457
    return-void
.end method

.method private static sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 478
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nContent-Type: text/plain\r\nContent-Length: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length v0, p2

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\r\nAccess-Control-Allow-Origin: *\r\nConnection: close\r\n\r\n"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 480
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 481
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 482
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 483
    return-void
.end method

.method private static serveAsset(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 398
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    .line 399
    const-string p1, "404 Not Found"

    const-string p2, "No context"

    invoke-static {p0, p1, p2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sendSimple(Ljava/io/OutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    return-void

    .line 402
    :cond_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 403
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 404
    const/16 v1, 0x4000

    :try_start_0
    new-array v1, v1, [B

    .line 406
    :goto_0
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 407
    :cond_1
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 408
    :cond_2
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    .line 409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "HTTP/1.1 200 OK\r\nContent-Type: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\r\nContent-Length: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    array-length v0, p1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "\r\nAccess-Control-Allow-Origin: *\r\nCache-Control: no-cache\r\nConnection: close\r\n\r\n"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 415
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 416
    if-nez p3, :cond_3

    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 417
    :cond_3
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 418
    return-void

    .line 403
    :catchall_0
    move-exception p0

    if-eqz p1, :cond_4

    :try_start_1
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p0
.end method

.method private static serveFile(Ljava/io/OutputStream;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 421
    move-object/from16 v1, p0

    move-object/from16 v0, p3

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v2

    .line 422
    nop

    .line 423
    const-wide/16 v4, 0x1

    sub-long v6, v2, v4

    .line 424
    nop

    .line 425
    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    if-eqz v0, :cond_4

    const-string v11, "bytes="

    invoke-virtual {v0, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    cmp-long v11, v2, v8

    if-lez v11, :cond_4

    .line 426
    const/4 v11, 0x6

    invoke-virtual {v0, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 427
    const/16 v11, 0x2d

    invoke-virtual {v0, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    .line 428
    if-ltz v11, :cond_4

    .line 430
    :try_start_0
    invoke-virtual {v0, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    .line 431
    const/4 v13, 0x1

    add-int/2addr v11, v13

    invoke-virtual {v0, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 432
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1

    .line 433
    invoke-static {v12}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    invoke-static {v8, v9, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    .line 434
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    goto :goto_0

    .line 435
    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2

    .line 436
    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    .line 437
    sub-long v11, v2, v11

    invoke-static {v8, v9, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 438
    goto :goto_1

    .line 435
    :cond_2
    move-wide v11, v8

    .line 440
    :goto_1
    cmp-long v0, v11, v6

    if-gtz v0, :cond_3

    cmp-long v0, v11, v2

    if-gez v0, :cond_3

    goto :goto_2

    .line 445
    :cond_3
    move v13, v10

    :goto_2
    goto :goto_3

    .line 441
    :catchall_0
    move-exception v0

    .line 442
    nop

    .line 443
    nop

    .line 444
    move-wide v11, v8

    move v13, v10

    goto :goto_3

    .line 448
    :cond_4
    move-wide v11, v8

    move v13, v10

    :goto_3
    cmp-long v0, v6, v11

    if-ltz v0, :cond_5

    cmp-long v0, v2, v8

    if-lez v0, :cond_5

    sub-long v14, v6, v11

    add-long/2addr v14, v4

    goto :goto_4

    :cond_5
    move-wide v14, v8

    .line 449
    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 450
    if-eqz v13, :cond_6

    const-string v4, "HTTP/1.1 206 Partial Content\r\n"

    goto :goto_5

    :cond_6
    const-string v4, "HTTP/1.1 200 OK\r\n"

    :goto_5
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 451
    const-string v4, "Content-Type: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object/from16 v5, p2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\r\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 452
    const-string v4, "Accept-Ranges: bytes\r\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    const-string v4, "Access-Control-Allow-Origin: *\r\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 454
    const-string v4, "Access-Control-Expose-Headers: Content-Length, Content-Range, Accept-Ranges\r\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 455
    const-string v4, "Content-Length: "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    if-eqz v13, :cond_7

    .line 457
    const-string v4, "Content-Range: bytes "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v13, "-"

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 459
    :cond_7
    const-string v2, "Connection: close\r\n\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 460
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/io/OutputStream;->write([B)V

    .line 461
    if-nez p4, :cond_a

    cmp-long v0, v14, v8

    if-lez v0, :cond_a

    .line 462
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v3, p1

    invoke-direct {v2, v3, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 463
    :try_start_1
    invoke-virtual {v2, v11, v12}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 464
    const v0, 0x8000

    new-array v3, v0, [B

    .line 465
    nop

    .line 466
    :goto_6
    cmp-long v4, v14, v8

    if-lez v4, :cond_9

    .line 467
    int-to-long v4, v0

    invoke-static {v4, v5, v14, v15}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v2, v3, v10, v4}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v4

    .line 468
    if-gtz v4, :cond_8

    goto :goto_7

    .line 469
    :cond_8
    invoke-virtual {v1, v3, v10, v4}, Ljava/io/OutputStream;->write([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 470
    int-to-long v4, v4

    sub-long/2addr v14, v4

    .line 471
    goto :goto_6

    .line 472
    :cond_9
    :goto_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    goto :goto_9

    .line 462
    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_8
    throw v1

    .line 474
    :cond_a
    :goto_9
    invoke-virtual/range {p0 .. p0}, Ljava/io/OutputStream;->flush()V

    .line 475
    return-void
.end method

.method public static setDownloadNetworkPrefsJson(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 206
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "{}"

    :goto_0
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 207
    const-string p0, "allowWifi"

    sget-boolean v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    .line 208
    const-string p0, "allowCellular"

    sget-boolean v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    .line 209
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-eqz p0, :cond_1

    .line 210
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    const-string v0, "nm_dl_network_prefs"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 211
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "allow_wifi"

    sget-boolean v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowWifi:Z

    .line 212
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "allow_cellular"

    sget-boolean v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->sAllowCellular:Z

    .line 213
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 214
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 216
    :cond_1
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->enforceNetworkPolicyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 217
    :catchall_0
    move-exception p0

    :goto_1
    nop

    .line 218
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getDownloadNetworkPrefsJson()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static showOfflineWebView(Landroid/app/Activity;)V
    .locals 2

    .line 1543
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1544
    :cond_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->init(Landroid/content/Context;)V

    .line 1545
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getServerUrl()Ljava/lang/String;

    move-result-object v0

    .line 1546
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 1547
    :cond_1
    new-instance v1, Lcom/reactnativecommunity/webview/NMDownloadManager$10;

    invoke-direct {v1, p0, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager$10;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1615
    return-void

    .line 1546
    :cond_2
    :goto_0
    return-void

    .line 1543
    :cond_3
    :goto_1
    return-void
.end method

.method public static startDownload(Ljava/lang/String;)Ljava/lang/String;
    .locals 13

    .line 506
    :try_start_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    if-nez v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->init(Landroid/content/Context;)V

    .line 507
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 508
    const-string p0, "id"

    const-string v1, ""

    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 509
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "ERR:missing_id"

    return-object p0

    .line 511
    :cond_1
    new-instance v1, Ljava/io/File;

    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sRootDir:Ljava/io/File;

    invoke-direct {v1, v2, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 512
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 514
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "job.json"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 516
    const-string v2, "vttText"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 517
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    move v5, v3

    goto :goto_0

    :cond_3
    move v5, v4

    .line 518
    :goto_0
    if-eqz v5, :cond_4

    .line 519
    new-instance v6, Ljava/io/File;

    const-string v7, "sub.vtt"

    invoke-direct {v6, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6, v2}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 522
    :cond_4
    const-string v1, "videoSegUrls"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 523
    const-string v2, "audioSegUrls"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 524
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    goto :goto_1

    :cond_5
    move v1, v4

    :goto_1
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    goto :goto_2

    :cond_6
    move v6, v4

    :goto_2
    add-int/2addr v1, v6

    .line 525
    const-string v6, "isMp4"

    invoke-virtual {v0, v6, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_7

    if-nez v1, :cond_7

    move v1, v3

    .line 527
    :cond_7
    sget-object v6, Lcom/reactnativecommunity/webview/NMDownloadManager;->sContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/reactnativecommunity/webview/NMDownloadManager;->checkNetworkBlockReason(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 528
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    move v7, v3

    goto :goto_3

    :cond_8
    move v7, v4

    .line 530
    :goto_3
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 531
    const-string v9, "id"

    invoke-virtual {v8, v9, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 532
    const-string v9, "postId"

    const-string v10, "postId"

    invoke-virtual {v0, v10, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 533
    const-string v9, "epId"

    const-string v10, "epId"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 534
    const-string v9, "type"

    const-string v10, "type"

    const-string v11, "movie"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 535
    const-string v9, "title"

    const-string v10, "title"

    const-string v11, "Video"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 536
    const-string v9, "seriesTitle"

    const-string v10, "seriesTitle"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 537
    const-string v9, "season"

    const-string v10, "season"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 538
    const-string v9, "epNum"

    const-string v10, "epNum"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 539
    const-string v9, "epTitle"

    const-string v10, "epTitle"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 540
    const-string v9, "year"

    const-string v10, "year"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 541
    const-string v9, "runtime"

    const-string v10, "runtime"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 542
    const-string v9, "match"

    const-string v10, "match"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 543
    const-string v9, "ua"

    const-string v10, "ua"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 544
    const-string v9, "desc"

    const-string v10, "desc"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 545
    const-string v9, "cast"

    const-string v10, "cast"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 546
    const-string v9, "poster"

    const-string v10, "poster"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 547
    const-string v9, "vPoster"

    const-string v10, "vPoster"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 548
    const-string v9, "ott"

    const-string v10, "ott"

    const-string v11, "nf"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 549
    const-string v9, "qualityLabel"

    const-string v10, "qualityLabel"

    const-string v11, "HD"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 550
    const-string v9, "audioLabel"

    const-string v10, "audioLabel"

    const-string v11, "Original"

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 551
    const-string v9, "subLabel"

    const-string v10, "subLabel"

    const-string v11, ""

    invoke-virtual {v0, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 552
    const-string v9, "hasAudioTrack"

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_9

    move v2, v3

    goto :goto_4

    :cond_9
    move v2, v4

    :goto_4
    invoke-virtual {v8, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 553
    const-string v2, "hasSubtitle"

    invoke-virtual {v8, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 554
    const-string v2, "isMp4"

    const-string v5, "isMp4"

    invoke-virtual {v0, v5, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    invoke-virtual {v8, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 555
    const-string v2, "status"

    if-eqz v7, :cond_a

    const-string v5, "paused"

    goto :goto_5

    :cond_a
    const-string v5, "downloading"

    :goto_5
    invoke-virtual {v8, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 556
    const-string v2, "waitingNetwork"

    invoke-virtual {v8, v2, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 557
    const-string v2, "downloadedBytes"

    const-wide/16 v9, 0x0

    invoke-virtual {v8, v2, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 558
    const-string v2, "estTotalBytes"

    const-string v5, "estBytes"

    invoke-virtual {v0, v5, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v11

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v11

    invoke-virtual {v8, v2, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 559
    const-string v0, "completedSegs"

    invoke-virtual {v8, v0, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 560
    const-string v0, "totalSegs"

    invoke-virtual {v8, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 561
    const-string v0, "speedBps"

    invoke-virtual {v8, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 562
    const-string v0, "etaSec"

    invoke-virtual {v8, v0, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 563
    const-string v0, "errorMsg"

    invoke-virtual {v8, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 564
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 565
    const-string v2, "createdAt"

    invoke-virtual {v8, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 566
    const-string v2, "updatedAt"

    invoke-virtual {v8, v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 568
    sget-object v0, Lcom/reactnativecommunity/webview/NMDownloadManager;->sActiveJobs:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    .line 569
    if-eqz v0, :cond_b

    .line 570
    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 571
    iget-object v1, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 572
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->abortConn(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V

    .line 575
    :cond_b
    sget-object v1, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 576
    :try_start_1
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sItems:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0, v8}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 577
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v2, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 578
    sget-object v2, Lcom/reactnativecommunity/webview/NMDownloadManager;->sOrder:Ljava/util/ArrayList;

    invoke-virtual {v2, v4, p0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 579
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V

    .line 580
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 582
    if-eqz v7, :cond_c

    .line 583
    :try_start_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "WAIT:"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 586
    :cond_c
    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->launchWorker(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 587
    return-object p0

    .line 580
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 588
    :catchall_1
    move-exception p0

    .line 589
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ERR:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tryGoOnline(Landroid/app/Activity;)V
    .locals 1

    .line 1618
    if-nez p0, :cond_0

    return-void

    .line 1619
    :cond_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->isNetworkOnline(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1620
    new-instance v0, Lcom/reactnativecommunity/webview/NMDownloadManager$11;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMDownloadManager$11;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1626
    return-void

    .line 1628
    :cond_1
    new-instance v0, Lcom/reactnativecommunity/webview/NMDownloadManager$12;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMDownloadManager$12;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1644
    return-void
.end method

.method private static unescapeBasicHtml(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1674
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 1675
    :cond_0
    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1676
    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1677
    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1678
    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1679
    const-string v0, "&#39;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1680
    const-string v0, "&apos;"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 1675
    return-object p0
.end method

.method private static updateProgress(Lorg/json/JSONObject;JIIJJ[JZ)V
    .locals 1

    .line 1364
    :try_start_0
    const-string v0, "downloadedBytes"

    invoke-virtual {p0, v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1365
    const-string v0, "completedSegs"

    invoke-virtual {p0, v0, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1366
    const-string p3, "totalSegs"

    invoke-virtual {p0, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1367
    const-string p3, "speedBps"

    invoke-virtual {p0, p3, p5, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1368
    const-string p3, "etaSec"

    invoke-virtual {p0, p3, p7, p8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1369
    const-string p3, "estTotalBytes"

    const-wide/16 p4, 0x0

    invoke-virtual {p0, p3, p4, p5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p3

    cmp-long p3, p3, p1

    if-gez p3, :cond_0

    .line 1370
    const-string p3, "estTotalBytes"

    invoke-virtual {p0, p3, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1372
    :cond_0
    const-string p1, "updatedAt"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    invoke-virtual {p0, p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1373
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    .line 1374
    const/4 p2, 0x0

    if-nez p10, :cond_1

    aget-wide p3, p9, p2

    sub-long p3, p0, p3

    const-wide/16 p5, 0x4b0

    cmp-long p3, p3, p5

    if-ltz p3, :cond_2

    .line 1375
    :cond_1
    aput-wide p0, p9, p2

    .line 1376
    sget-object p0, Lcom/reactnativecommunity/webview/NMDownloadManager;->INDEX_LOCK:Ljava/lang/Object;

    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1377
    :try_start_1
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->saveIndexLocked()V

    .line 1378
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 1380
    :catchall_1
    move-exception p0

    :cond_2
    :goto_0
    nop

    .line 1381
    return-void
.end method

.method private static writePlaylistM3u8(Ljava/io/File;Ljava/lang/String;ILorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 958
    move v0, p2

    move-object v1, p3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 959
    const-string v3, "#EXTM3U\n#EXT-X-VERSION:3\n#EXT-X-PLAYLIST-TYPE:VOD\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 960
    nop

    .line 961
    const/4 v3, 0x0

    const-wide/high16 v4, 0x4018000000000000L    # 6.0

    const-wide/high16 v6, 0x4024000000000000L    # 10.0

    if-eqz v1, :cond_1

    .line 962
    move v8, v3

    :goto_0
    if-ge v8, v0, :cond_1

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_1

    .line 963
    invoke-virtual {p3, v8, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v9

    .line 964
    cmpl-double v11, v9, v6

    if-lez v11, :cond_0

    move-wide v6, v9

    .line 962
    :cond_0
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 967
    :cond_1
    const-string v8, "#EXT-X-TARGETDURATION:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\n#EXT-X-MEDIA-SEQUENCE:0\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    invoke-virtual/range {p4 .. p4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    .line 969
    const-string v6, "#EXT-X-KEY:METHOD="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    const-string v7, "AES-128"

    goto :goto_1

    :cond_2
    move-object/from16 v7, p5

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ",URI=\""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v7, p4

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "\""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 970
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, ",IV="

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    move-object/from16 v7, p6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 971
    :cond_3
    const-string v6, "\n"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 973
    :cond_4
    nop

    :goto_2
    if-ge v3, v0, :cond_6

    .line 974
    if-eqz v1, :cond_5

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v3, v6, :cond_5

    invoke-virtual {p3, v3, v4, v5}, Lorg/json/JSONArray;->optDouble(ID)D

    move-result-wide v6

    goto :goto_3

    :cond_5
    move-wide v6, v4

    .line 975
    :goto_3
    const-string v8, "#EXTINF:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.6f"

    invoke-static {v9, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ",\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 976
    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    move-object v8, p1

    filled-new-array {p1, v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v9, "%s%05d.ts\n"

    invoke-static {v6, v9, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 973
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 978
    :cond_6
    const-string v0, "#EXT-X-ENDLIST\n"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 979
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, p0

    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->writeUtf8(Ljava/io/File;Ljava/lang/String;)V

    .line 980
    return-void
.end method

.method private static writeUtf8(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1469
    new-instance v0, Ljava/io/FileOutputStream;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 1470
    :try_start_0
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1471
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    .line 1472
    return-void

    .line 1469
    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method
