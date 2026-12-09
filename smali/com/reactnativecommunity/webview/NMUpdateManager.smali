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

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 58
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMUpdateManager;->sPromptedThisSession:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Lcom/reactnativecommunity/webview/NMUpdateManager;->sPromptedThisSession:Z

    return p0
.end method

.method static synthetic access$700(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZ)V
    .locals 0

    .line 58
    invoke-static/range {p0 .. p8}, Lcom/reactnativecommunity/webview/NMUpdateManager;->showMiniDialogInternal(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZ)V

    return-void
.end method

.method static synthetic access$800(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2}, Lcom/reactnativecommunity/webview/NMUpdateManager;->installApkFile(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->openExternalUrl(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method public static checkNowAndPrompt(Landroid/app/Activity;Z)V
    .locals 2

    .line 120
    if-nez p0, :cond_0

    return-void

    .line 121
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/reactnativecommunity/webview/NMUpdateManager$2;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMUpdateManager$2;-><init>(Landroid/app/Activity;Z)V

    const-string p0, "nm-update-manual"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 163
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 164
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 165
    return-void
.end method

.method private static cleanHtmlNotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 979
    const-string v0, ""

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 980
    :cond_0
    const-string v1, "(?i)<li[^>]*>"

    const-string v2, "\n- "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 981
    const-string v1, "(?i)</?(h[1-6]|p|div|ul|ol|tr|br\\s*/?)>"

    const-string v2, "\n"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 982
    const-string v1, "<[^>]+>"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 983
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->unescapeHtml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n{3,}"

    const-string v1, "\n\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 984
    return-object p0

    .line 979
    :cond_1
    :goto_0
    return-object v0
.end method

.method public static compareSemver(Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    .line 901
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->parseSemver(Ljava/lang/String;)[I

    move-result-object p0

    .line 902
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->parseSemver(Ljava/lang/String;)[I

    move-result-object p1

    .line 903
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_2

    .line 904
    aget v2, p0, v1

    aget v3, p1, v1

    if-le v2, v3, :cond_0

    const/4 p0, 0x1

    return p0

    .line 905
    :cond_0
    aget v2, p0, v1

    aget v3, p1, v1

    if-ge v2, v3, :cond_1

    const/4 p0, -0x1

    return p0

    .line 903
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 907
    :cond_2
    return v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 1

    .line 315
    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private static ensureNotificationChannel(Landroid/content/Context;)V
    .locals 4

    .line 213
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_1

    .line 214
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 215
