.class public Lcom/reactnativecommunity/webview/NMUpdateManager;
.super Ljava/lang/Object;
.source "NMUpdateManager.java"


# static fields
.field private static final API_RELEASES:Ljava/lang/String; = "https://api.github.com/repos/smartworldarafath/Netmirror/releases?per_page=10"

.field private static final CHANNEL_ID:Ljava/lang/String; = "nm_updates"

.field private static final KEY_LAST_JSON:Ljava/lang/String; = "last_release_json"

.field private static final KEY_LAST_TS:Ljava/lang/String; = "last_check_ms"

.field private static final NOTIF_ID:I = 0x16df0

.field private static final PREFS_NAME:Ljava/lang/String; = "nm_update_prefs"

.field private static final REPO_BASE:Ljava/lang/String; = "https://github.com/smartworldarafath/Netmirror"

.field private static final REQ_NOTIF_PERM:I = 0x2498

.field private static sActiveDialog:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Dialog;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPromptedThisSession:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 68
    const/4 v0, 0x0

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMUpdateManager;->sPromptedThisSession:Z

    .line 69
    const/4 v0, 0x0

    sput-object v0, Lcom/reactnativecommunity/webview/NMUpdateManager;->sActiveDialog:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->extractApkDownloadUrl(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lorg/json/JSONObject;)J
    .locals 2

    .line 58
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->extractApkSize(Lorg/json/JSONObject;)J

    move-result-wide v0

    return-wide v0
.end method

.method static synthetic access$1000(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/Button;[Z[Ljava/io/File;)V
    .locals 0

    .line 58
    invoke-static/range {p0 .. p7}, Lcom/reactnativecommunity/webview/NMUpdateManager;->startApkDownload(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/Button;[Z[Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2, p3, p4}, Lcom/reactnativecommunity/webview/NMUpdateManager;->postUpdateNotification(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZZ)V
    .locals 0

    .line 58
    invoke-static/range {p0 .. p9}, Lcom/reactnativecommunity/webview/NMUpdateManager;->maybeShowMiniPopup(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZZ)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->showToastOnUi(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 58
    sget-object v0, Lcom/reactnativecommunity/webview/NMUpdateManager;->sActiveDialog:Ljava/lang/ref/WeakReference;

