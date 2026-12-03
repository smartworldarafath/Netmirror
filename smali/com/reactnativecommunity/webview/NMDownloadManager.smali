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
