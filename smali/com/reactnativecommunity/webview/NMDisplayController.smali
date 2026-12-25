.class public Lcom/reactnativecommunity/webview/NMDisplayController;
.super Ljava/lang/Object;
.source "NMDisplayController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/reactnativecommunity/webview/NMDisplayController$NMIntroBridge;
    }
.end annotation


# static fields
.field private static final DEFAULT_REFRESH_RATE:I = 0x5a

.field private static final IDLE_DROP_DELAY_MS:J = 0x5dcL

.field private static final KEY_ASSISTIVE_SBUTTON:Ljava/lang/String; = "assistive_s_button"

.field private static final KEY_REFRESH_RATE:Ljava/lang/String; = "display_refresh_rate"

.field private static final PREFS_NAME:Ljava/lang/String; = "NetMirrorSettings"

.field private static sActivityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private static sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private static volatile sAssistiveListenerAttached:Z

.field private static volatile sCurrentAppliedHz:I

.field private static sFloatingBtnRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final sHandler:Landroid/os/Handler;

.field private static sIdleRunnable:Ljava/lang/Runnable;

.field private static volatile sIntroShownThisProcess:Z

.field private static sIntroTimeoutRunnable:Ljava/lang/Runnable;

.field private static sIntroWebViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastAssistiveSyncMs:J

.field private static volatile sMaxHz:I

.field private static volatile sMaxModeId:I

.field private static volatile sMinHz:I

.field private static volatile sMinModeId:I

.field private static volatile sPreferredRate:I

.field private static volatile sVideoPlaybackActive:Z

.field private static sWebViewRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/webkit/WebView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    .line 36
    const/16 v0, 0x5a

    sput v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    .line 37
    const/16 v0, 0x3c

    sput v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    .line 38
    const/4 v1, 0x0

    sput v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxModeId:I

    .line 39
    sput v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    .line 40
    sput v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    .line 41
    const/4 v0, -0x1

    sput v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sCurrentAppliedHz:I

    .line 42
    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sVideoPlaybackActive:Z

    .line 43
    const/4 v0, 0x0

    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    .line 44
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 45
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    .line 46
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sFloatingBtnRef:Ljava/lang/ref/WeakReference;

    .line 47
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;

    .line 48
    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroShownThisProcess:Z

    .line 49
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroTimeoutRunnable:Ljava/lang/Runnable;

    .line 50
    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    .line 51
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 52
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sLastAssistiveSyncMs:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$002(I)I
    .locals 0

    .line 28
    sput p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sCurrentAppliedHz:I

    return p0
.end method

.method static synthetic access$100()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 28
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$1000()Ljava/lang/Runnable;
    .locals 1

    .line 28
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroTimeoutRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic access$1002(Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 28
    sput-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroTimeoutRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1100()Landroid/os/Handler;
    .locals 1

    .line 28
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$1200()J
    .locals 2

    .line 28
    sget-wide v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sLastAssistiveSyncMs:J

    return-wide v0
.end method

.method static synthetic access$1202(J)J
    .locals 0

    .line 28
    sput-wide p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sLastAssistiveSyncMs:J

    return-wide p0
.end method

.method static synthetic access$200()I
    .locals 1

    .line 28
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    return v0
.end method

.method static synthetic access$300()Z
    .locals 1

    .line 28
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sVideoPlaybackActive:Z

    return v0
.end method

.method static synthetic access$400()I
    .locals 1

    .line 28
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    return v0
.end method

.method static synthetic access$500()I
    .locals 1

    .line 28
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    return v0
.end method

.method static synthetic access$600()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 28
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sFloatingBtnRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 28
    sput-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sFloatingBtnRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$700(Landroid/view/View;Z)V
    .locals 0

    .line 28
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyAssistiveState(Landroid/view/View;Z)V

    return-void
.end method

.method static synthetic access$800(Landroid/view/View;ZIIIII)V
    .locals 0

    .line 28
    invoke-static/range {p0 .. p6}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyAssistiveRecursive(Landroid/view/View;ZIIIII)V

    return-void
.end method

.method static synthetic access$900()Ljava/lang/ref/WeakReference;
    .locals 1

    .line 28
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$902(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 28
    sput-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method private static applyAssistiveRecursive(Landroid/view/View;ZIIIII)V
    .locals 15

    .line 595
    move-object v0, p0

    move/from16 v7, p2

    move/from16 v8, p3

    move/from16 v9, p5

    move/from16 v10, p6

    if-eqz v0, :cond_8

    instance-of v1, v0, Landroid/webkit/WebView;

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 596
    :cond_0
    instance-of v1, v0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_7

    .line 597
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    .line 598
    move-object v11, v0

    check-cast v11, Landroid/view/ViewGroup;

    .line 599
    const-string v2, "android."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_5

    .line 600
    const-string v2, "androidx."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 601
    const-string v2, "webview"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 602
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x4

    if-gt v1, v2, :cond_2

    .line 603
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    .line 604
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v2

    .line 605
    if-lt v1, v7, :cond_1

    if-gt v1, v8, :cond_1

    if-lt v2, v7, :cond_1

    if-gt v2, v8, :cond_1

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    move/from16 v12, p4

    if-gt v1, v12, :cond_6

    .line 606
    const/4 v1, 0x2

    new-array v1, v1, [I

    .line 607
    invoke-virtual {p0, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 608
    if-lez v9, :cond_6

    if-lez v10, :cond_6

    aget v2, v1, v3

    int-to-float v2, v2

    int-to-float v4, v9

    const v5, 0x3f266666    # 0.65f

    mul-float v4, v4, v5

    cmpl-float v2, v2, v4

    if-lez v2, :cond_6

    const/4 v2, 0x1

    aget v1, v1, v2

    int-to-float v1, v1

    int-to-float v2, v10

    const v4, 0x3f0ccccd    # 0.55f

    mul-float v2, v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_6

    .line 610
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sFloatingBtnRef:Ljava/lang/ref/WeakReference;

    .line 611
    invoke-static/range {p0 .. p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyAssistiveState(Landroid/view/View;Z)V

    .line 612
    return-void

    .line 605
    :cond_1
    move/from16 v12, p4

    goto :goto_0

    .line 602
    :cond_2
    move/from16 v12, p4

    goto :goto_0

    .line 601
    :cond_3
    move/from16 v12, p4

    goto :goto_0

    .line 600
    :cond_4
    move/from16 v12, p4

    goto :goto_0

    .line 599
    :cond_5
    move/from16 v12, p4

    .line 616
    :cond_6
    :goto_0
    invoke-virtual {v11}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    .line 617
    const/4 v14, 0x0

    :goto_1
    if-ge v14, v13, :cond_7

    .line 618
    invoke-virtual {v11, v14}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    invoke-static/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyAssistiveRecursive(Landroid/view/View;ZIIIII)V

    .line 617
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 621
    :cond_7
    return-void

    .line 595
    :cond_8
    :goto_2
    return-void
.end method

.method private static applyAssistiveState(Landroid/view/View;Z)V
    .locals 2

    .line 545
    if-nez p0, :cond_0

    return-void

    .line 546
    :cond_0
    if-eqz p1, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 547
    const/4 v0, 0x0

    if-eqz p1, :cond_2

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 548
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    const v0, 0x461c3c00    # 9999.0f

    :goto_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 549
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 550
    return-void
.end method

.method public static applyInitialRefreshRate(Landroid/app/Activity;)V
    .locals 5

    .line 220
    const-string v0, "nm_v375_hz_migrated"

    if-nez p0, :cond_0

    return-void

    .line 221
    :cond_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 222
    const/4 v1, 0x0

    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    .line 223
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->probeDisplayModes(Landroid/app/Activity;)V

    .line 224
    :try_start_0
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    .line 226
    :goto_0
    :try_start_1
    const-string v2, "NetMirrorSettings"

    invoke-virtual {p0, v2, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 228
    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-string v3, "display_refresh_rate"

    const/16 v4, 0x5a

    if-nez v1, :cond_2

    .line 229
    :try_start_2
    invoke-static {p0, v4}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result v1

    .line 230
    if-eqz v1, :cond_1

    :goto_1
    goto :goto_2

    :cond_1
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    goto :goto_1

    .line 231
    :goto_2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 232
    goto :goto_3

    .line 233
    :cond_2
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 235
    :goto_3
    sput v4, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    .line 236
    if-nez v4, :cond_3

    .line 237
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, v0, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_4

    .line 239
    :cond_3
    invoke-static {p0, v4}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result v0

    .line 240
    if-eqz v0, :cond_4

    .line 241
    invoke-static {p0, v4, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_4

    .line 243
    :cond_4
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, v0, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    .line 246
    :catchall_1
    move-exception v0

    :goto_4
    nop

    .line 249
    :try_start_3
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->installAssistiveObserver(Landroid/app/Activity;)V

    .line 250
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->syncAssistiveButton(Landroid/app/Activity;)V

    .line 251
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMDisplayController$2;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$2;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 255
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMDisplayController$3;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$3;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 259
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMDisplayController$4;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$4;-><init>(Landroid/app/Activity;)V

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    .line 263
    :catchall_2
    move-exception v0

    :goto_5
    nop

    .line 266
    :try_start_4
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->showIntroOverlay(Landroid/app/Activity;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 267
    :goto_6
    goto :goto_7

    :catchall_3
    move-exception p0

    goto :goto_6

    .line 268
    :goto_7
    return-void
.end method

.method public static applyRefreshRateNow(Landroid/app/Activity;II)V
    .locals 1

    .line 197
    if-nez p0, :cond_0

    return-void

    .line 198
    :cond_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$1;

    invoke-direct {v0, p0, p2, p1}, Lcom/reactnativecommunity/webview/NMDisplayController$1;-><init>(Landroid/app/Activity;II)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 217
    return-void
.end method

.method public static detachAssistiveObserver(Landroid/app/Activity;)V
    .locals 1

    .line 746
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    if-nez v0, :cond_0

    goto :goto_1

    .line 748
    :cond_0
    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 749
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    .line 750
    if-eqz p0, :cond_1

    .line 751
    invoke-virtual {p0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p0

    .line 752
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 753
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {p0, v0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 757
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 758
    const/4 p0, 0x0

    sput-boolean p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    .line 759
    const/4 p0, 0x0

    sput-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 760
    return-void

    .line 746
    :cond_2
    :goto_1
    return-void
.end method

.method public static dismissIntroOverlay(Landroid/app/Activity;Landroid/webkit/WebView;)V
    .locals 1

    .line 694
    if-nez p1, :cond_0

    return-void

    .line 695
    :cond_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$9;

    invoke-direct {v0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController$9;-><init>(Landroid/webkit/WebView;)V

    .line 738
    if-eqz p0, :cond_1

    .line 739
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 741
    :cond_1
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 743
    :goto_0
    return-void
.end method

.method public static findModeIdForRate(Landroid/app/Activity;I)I
    .locals 11

    .line 153
    const/4 v0, 0x0

    if-eqz p0, :cond_c

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_c

    if-gtz p1, :cond_0

    goto/16 :goto_7

    .line 155
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    .line 156
    if-nez p0, :cond_1

    return v0

    .line 157
    :cond_1
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    .line 158
    if-nez p0, :cond_2

    return v0

    .line 160
    :cond_2
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 161
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object p0

    .line 162
    if-eqz p0, :cond_b

    array-length v2, p0

    if-nez v2, :cond_3

    goto/16 :goto_6

    .line 164
    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v2

    goto :goto_0

    :cond_4
    const/4 v2, 0x0

    .line 165
    :goto_0
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    goto :goto_1

    :cond_5
    const/4 v1, 0x0

    .line 166
    :goto_1
    nop

    .line 167
    if-lez v2, :cond_7

    if-lez v1, :cond_7

    .line 168
    array-length v3, p0

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v3, :cond_7

    aget-object v5, p0, v4

    .line 169
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v6

    if-ne v6, v2, :cond_6

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    if-ne v5, v1, :cond_6

    .line 170
    nop

    .line 171
    const/4 v3, 0x1

    goto :goto_3

    .line 168
    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 176
    :cond_7
    const/4 v3, 0x0

    :goto_3
    nop

    .line 177
    nop

    .line 178
    array-length v4, p0

    const v5, 0x7fffffff

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_4
    if-ge v6, v4, :cond_a

    aget-object v8, p0, v6

    .line 179
    if-eqz v3, :cond_8

    .line 180
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v9, v2, :cond_9

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v9

    if-eq v9, v1, :cond_8

    .line 181
    goto :goto_5

    .line 183
    :cond_8
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 184
    sub-int/2addr v9, p1

    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    move-result v9

    .line 185
    const/4 v10, 0x2

    if-gt v9, v10, :cond_9

    if-ge v9, v5, :cond_9

    .line 186
    nop

    .line 187
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getModeId()I

    move-result v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v5, v9

    .line 178
    :cond_9
    :goto_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 190
    :cond_a
    return v7

    .line 162
    :cond_b
    :goto_6
    return v0

    .line 191
    :catchall_0
    move-exception p0

    .line 192
    return v0

    .line 153
    :cond_c
    :goto_7
    return v0
.end method

.method public static getActivity()Landroid/app/Activity;
    .locals 1

    .line 404
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static getPreferredRefreshRate(Landroid/app/Activity;)I
    .locals 2

    .line 304
    if-nez p0, :cond_0

    sget p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    return p0

    .line 306
    :cond_0
    :try_start_0
    const-string v0, "NetMirrorSettings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 307
    const-string v0, "display_refresh_rate"

    const/16 v1, 0x5a

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    .line 308
    sput p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 309
    return p0

    .line 310
    :catchall_0
    move-exception p0

    .line 311
    sget p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    return p0
.end method

.method public static getWebView()Landroid/webkit/WebView;
    .locals 1

    .line 400
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static installAssistiveObserver(Landroid/app/Activity;)V
    .locals 2

    .line 763
    if-eqz p0, :cond_4

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 765
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 766
    if-nez v0, :cond_1

    return-void

    .line 767
    :cond_1
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 768
    if-nez v0, :cond_2

    return-void

    .line 769
    :cond_2
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 770
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 771
    const/4 v1, 0x1

    sput-boolean v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveListenerAttached:Z

    .line 772
    new-instance v1, Lcom/reactnativecommunity/webview/NMDisplayController$10;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$10;-><init>(Landroid/app/Activity;)V

    sput-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 781
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sAssistiveLayoutListener:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 783
    :catchall_0
    move-exception p0

    :cond_3
    :goto_0
    nop

    .line 784
    return-void

    .line 763
    :cond_4
    :goto_1
    return-void
.end method

.method public static isAssistiveButtonEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 526
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 528
    :cond_0
    :try_start_0
    const-string v1, "NetMirrorSettings"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 529
    const-string v1, "assistive_s_button"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 530
    :catchall_0
    move-exception p0

    .line 531
    return v0
.end method

.method public static onAppDestroy(Landroid/app/Activity;)V
    .locals 4

    .line 477
    :try_start_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->closeIfOpen()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 478
    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 480
    :goto_1
    :try_start_1
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v0

    .line 481
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 482
    :catchall_1
    move-exception v0

    :cond_0
    :goto_2
    nop

    .line 484
    const/4 v0, 0x0

    :try_start_2
    sget-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 485
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    .line 486
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroTimeoutRunnable:Ljava/lang/Runnable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    .line 487
    :catchall_2
    move-exception v1

    :goto_3
    nop

    .line 489
    :try_start_3
    sget-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/webkit/WebView;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    goto :goto_4

    :cond_1
    move-object v1, v0

    .line 490
    :goto_4
    if-eqz v1, :cond_3

    .line 492
    :try_start_4
    invoke-virtual {v1}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 493
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 494
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_5

    .line 496
    :catchall_3
    move-exception v2

    :cond_2
    :goto_5
    nop

    .line 497
    :try_start_5
    invoke-virtual {v1}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception v2

    .line 498
    :goto_6
    :try_start_6
    invoke-virtual {v1}, Landroid/webkit/WebView;->destroy()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception v1

    .line 500
    :cond_3
    :goto_7
    :try_start_7
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroWebViewRef:Ljava/lang/ref/WeakReference;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    goto :goto_8

    .line 501
    :catchall_6
    move-exception v1

    :goto_8
    nop

    .line 503
    if-eqz p0, :cond_5

    :try_start_8
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p0

    if-eqz p0, :cond_4

    goto :goto_9

    :cond_4
    const/4 p0, 0x0

    goto :goto_a

    .line 522
    :catchall_7
    move-exception p0

    goto :goto_10

    .line 503
    :cond_5
    :goto_9
    const/4 p0, 0x1

    .line 504
    :goto_a
    if-eqz p0, :cond_8

    .line 505
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_6

    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/webkit/WebView;
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    goto :goto_b

    :cond_6
    move-object p0, v0

    .line 506
    :goto_b
    if-eqz p0, :cond_7

    .line 507
    :try_start_9
    invoke-virtual {p0}, Landroid/webkit/WebView;->stopLoading()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v1

    .line 508
    :goto_c
    :try_start_a
    invoke-virtual {p0}, Landroid/webkit/WebView;->onPause()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v1

    .line 509
    :goto_d
    :try_start_b
    invoke-virtual {p0}, Landroid/webkit/WebView;->pauseTimers()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_a

    goto :goto_e

    :catchall_a
    move-exception v1

    .line 510
    :goto_e
    :try_start_c
    invoke-virtual {p0}, Landroid/webkit/WebView;->destroy()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    goto :goto_f

    :catchall_b
    move-exception p0

    .line 512
    :cond_7
    :goto_f
    :try_start_d
    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    .line 513
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$6;

    invoke-direct {v0}, Lcom/reactnativecommunity/webview/NMDisplayController$6;-><init>()V

    const-wide/16 v1, 0x96

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 522
    :cond_8
    :goto_10
    nop

    .line 523
    return-void
.end method

.method public static onAppPause(Landroid/app/Activity;)V
    .locals 2

    .line 409
    :try_start_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p0

    .line 410
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 411
    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    .line 413
    :try_start_1
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_1

    .line 414
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    .line 416
    :catchall_1
    move-exception p0

    :cond_1
    :goto_1
    nop

    .line 418
    :try_start_2
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/webkit/WebView;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_2

    :cond_2
    move-object p0, v0

    .line 419
    :goto_2
    if-eqz p0, :cond_3

    .line 421
    :try_start_3
    const-string v1, "try{document.querySelectorAll(\'video,audio\').forEach(function(m){m.pause();});}catch(e){}"

    invoke-virtual {p0, v1, v0}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    .line 422
    :catchall_2
    move-exception v0

    :goto_3
    nop

    .line 423
    :try_start_4
    invoke-virtual {p0}, Landroid/webkit/WebView;->onPause()V

    .line 424
    invoke-virtual {p0}, Landroid/webkit/WebView;->pauseTimers()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_4

    .line 426
    :catchall_3
    move-exception p0

    :cond_3
    :goto_4
    nop

    .line 427
    return-void
.end method

.method public static onAppResume(Landroid/app/Activity;)V
    .locals 2

    .line 430
    if-eqz p0, :cond_0

    .line 431
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 434
    :cond_0
    :try_start_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 435
    :goto_0
    if-eqz v0, :cond_2

    .line 436
    invoke-virtual {v0}, Landroid/webkit/WebView;->onResume()V

    .line 437
    invoke-virtual {v0}, Landroid/webkit/WebView;->resumeTimers()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 439
    :catchall_0
    move-exception v0

    :cond_2
    :goto_1
    nop

    .line 441
    if-eqz p0, :cond_5

    .line 442
    :try_start_1
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->probeDisplayModes(Landroid/app/Activity;)V

    .line 443
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    if-nez v0, :cond_3

    .line 444
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, v0, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_2

    .line 446
    :cond_3
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result v0

    .line 447
    if-eqz v0, :cond_4

    .line 448
    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    invoke-static {p0, v1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_2

    .line 450
    :cond_4
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, v0, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    .line 453
    :goto_2
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->syncAssistiveButton(Landroid/app/Activity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    .line 455
    :catchall_1
    move-exception p0

    :cond_5
    :goto_3
    nop

    .line 456
    return-void
.end method

.method public static onAppStop(Landroid/app/Activity;)V
    .locals 1

    .line 460
    :try_start_0
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz p0, :cond_0

    .line 461
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 463
    :cond_0
    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object p0

    .line 464
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/webkit/CookieManager;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 465
    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    .line 467
    :try_start_1
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/webkit/WebView;

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    .line 468
    :goto_1
    if-eqz p0, :cond_3

    .line 469
    invoke-virtual {p0}, Landroid/webkit/WebView;->onPause()V

    .line 470
    invoke-virtual {p0}, Landroid/webkit/WebView;->pauseTimers()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 472
    :catchall_1
    move-exception p0

    :cond_3
    :goto_2
    nop

    .line 473
    return-void
.end method

.method public static onUserTouch(Landroid/app/Activity;Landroid/view/MotionEvent;)V
    .locals 1

    .line 365
    if-eqz p0, :cond_9

    if-nez p1, :cond_0

    goto :goto_3

    .line 366
    :cond_0
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sVideoPlaybackActive:Z

    if-eqz v0, :cond_1

    goto :goto_2

    .line 368
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    .line 369
    if-eqz p1, :cond_5

    const/4 v0, 0x5

    if-ne p1, v0, :cond_2

    goto :goto_0

    .line 376
    :cond_2
    const/4 v0, 0x2

    if-ne p1, v0, :cond_3

    .line 377
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sCurrentAppliedHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    if-eq p1, v0, :cond_7

    .line 378
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxModeId:I

    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_1

    .line 380
    :cond_3
    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-ne p1, v0, :cond_7

    .line 381
    :cond_4
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->scheduleIdleDrop(Landroid/app/Activity;)V

    goto :goto_1

    .line 370
    :cond_5
    :goto_0
    sget-object p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_6

    .line 371
    sget-object p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 373
    :cond_6
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sCurrentAppliedHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    if-eq p1, v0, :cond_7

    .line 374
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxModeId:I

    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    .line 383
    :catchall_0
    move-exception p0

    :cond_7
    :goto_1
    nop

    .line 384
    return-void

    .line 366
    :cond_8
    :goto_2
    return-void

    .line 365
    :cond_9
    :goto_3
    return-void
.end method

.method public static probeDisplayModes(Landroid/app/Activity;)V
    .locals 18

    .line 55
    if-nez p0, :cond_0

    return-void

    .line 57
    :cond_0
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    .line 58
    if-nez v0, :cond_1

    return-void

    .line 59
    :cond_1
    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 60
    if-nez v0, :cond_2

    return-void

    .line 62
    :cond_2
    nop

    .line 63
    nop

    .line 64
    nop

    .line 65
    nop

    .line 67
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v4, 0x0

    if-lt v1, v2, :cond_16

    .line 68
    invoke-virtual {v0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    move-result-object v1

    .line 69
    invoke-virtual {v0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    move-result-object v0

    .line 70
    if-eqz v0, :cond_16

    array-length v2, v0

    if-lez v2, :cond_16

    .line 71
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v2

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 72
    :goto_0
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v1

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    .line 74
    :goto_1
    nop

    .line 75
    array-length v5, v0

    const/4 v6, 0x0

    :goto_2
    if-ge v6, v5, :cond_7

    aget-object v8, v0, v6

    .line 76
    if-lez v2, :cond_6

    if-lez v1, :cond_6

    .line 77
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v9

    if-ne v9, v2, :cond_5

    invoke-virtual {v8}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    if-eq v8, v1, :cond_6

    .line 78
    nop

    .line 75
    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 80
    :cond_6
    nop

    .line 81
    const/4 v5, 0x1

    goto :goto_3

    .line 75
    :cond_7
    const/4 v5, 0x0

    .line 84
    :goto_3
    nop

    .line 85
    nop

    .line 86
    nop

    .line 87
    nop

    .line 89
    array-length v6, v0

    const/4 v9, 0x0

    const v10, 0x7fffffff

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_4
    if-ge v9, v6, :cond_c

    aget-object v14, v0, v9

    .line 90
    if-eqz v5, :cond_8

    if-lez v2, :cond_8

    if-lez v1, :cond_8

    .line 91
    invoke-virtual {v14}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v15

    if-ne v15, v2, :cond_b

    invoke-virtual {v14}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v15

    if-eq v15, v1, :cond_8

    .line 92
    goto :goto_5

    .line 94
    :cond_8
    invoke-virtual {v14}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Math;->round(F)I

    move-result v15

    .line 95
    if-gtz v15, :cond_9

    goto :goto_5

    .line 96
    :cond_9
    if-le v15, v11, :cond_a

    .line 97
    nop

    .line 98
    invoke-virtual {v14}, Landroid/view/Display$Mode;->getModeId()I

    move-result v12

    move v11, v15

    .line 100
    :cond_a
    if-ge v15, v10, :cond_b

    .line 101
    nop

    .line 102
    invoke-virtual {v14}, Landroid/view/Display$Mode;->getModeId()I

    move-result v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v10, v15

    .line 89
    :cond_b
    :goto_5
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 107
    :cond_c
    nop

    .line 109
    :try_start_1
    const-class v6, Landroid/view/Display$Mode;

    const-string v9, "getAlternativeRefreshRates"

    new-array v14, v4, [Ljava/lang/Class;

    invoke-virtual {v6, v9, v14}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v6

    .line 110
    array-length v9, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move v15, v10

    const/4 v14, 0x0

    :goto_6
    if-ge v14, v9, :cond_12

    :try_start_2
    aget-object v3, v0, v14

    .line 111
    if-eqz v5, :cond_e

    if-lez v2, :cond_e

    if-lez v1, :cond_e

    .line 112
    invoke-virtual {v3}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v8

    if-ne v8, v2, :cond_d

    invoke-virtual {v3}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v8

    if-eq v8, v1, :cond_e

    .line 113
    move/from16 v17, v1

    goto :goto_8

    .line 112
    :cond_d
    move/from16 v17, v1

    goto :goto_8

    .line 115
    :cond_e
    new-array v8, v4, [Ljava/lang/Object;

    invoke-virtual {v6, v3, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 116
    instance-of v8, v3, [F

    if-eqz v8, :cond_11

    .line 117
    check-cast v3, [F

    .line 118
    array-length v8, v3

    :goto_7
    if-ge v4, v8, :cond_10

    aget v17, v3, v4

    .line 119
    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 120
    move/from16 v17, v1

    const/4 v1, 0x1

    if-lt v7, v1, :cond_f

    if-ge v7, v15, :cond_f

    .line 121
    move v15, v7

    .line 118
    :cond_f
    add-int/lit8 v4, v4, 0x1

    move/from16 v1, v17

    goto :goto_7

    :cond_10
    move/from16 v17, v1

    goto :goto_8

    .line 116
    :cond_11
    move/from16 v17, v1

    .line 110
    :goto_8
    add-int/lit8 v14, v14, 0x1

    move/from16 v1, v17

    const/4 v4, 0x0

    goto :goto_6

    .line 126
    :catchall_0
    move-exception v0

    goto :goto_9

    :catchall_1
    move-exception v0

    move v15, v10

    :cond_12
    :goto_9
    nop

    .line 128
    if-lez v11, :cond_13

    .line 129
    nop

    .line 130
    goto :goto_a

    .line 128
    :cond_13
    const/16 v11, 0x3c

    const/4 v12, 0x0

    .line 132
    :goto_a
    const v1, 0x7fffffff

    if-ge v15, v1, :cond_15

    const/4 v1, 0x1

    if-lt v15, v1, :cond_15

    .line 133
    if-ge v15, v10, :cond_14

    .line 135
    nop

    .line 136
    move v3, v11

    move v4, v12

    const/16 v16, 0x0

    goto :goto_c

    .line 138
    :cond_14
    nop

    .line 139
    move v15, v10

    move v3, v11

    move v4, v12

    move/from16 v16, v13

    goto :goto_c

    .line 145
    :cond_15
    move v3, v11

    move v4, v12

    goto :goto_b

    :cond_16
    const/16 v3, 0x3c

    const/4 v4, 0x0

    :goto_b
    const/16 v15, 0x3c

    const/16 v16, 0x0

    :goto_c
    :try_start_3
    sput v3, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    .line 146
    sput v4, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxModeId:I

    .line 147
    sput v15, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    .line 148
    sput v16, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_d

    .line 149
    :catchall_2
    move-exception v0

    :goto_d
    nop

    .line 150
    return-void
.end method

.method public static registerWebView(Landroid/webkit/WebView;)V
    .locals 3

    .line 387
    if-eqz p0, :cond_3

    .line 388
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sWebViewRef:Ljava/lang/ref/WeakReference;

    .line 390
    :try_start_0
    invoke-virtual {p0}, Landroid/webkit/WebView;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 391
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    .line 392
    iget-boolean v1, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    if-nez v1, :cond_0

    const-string v1, "light"

    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 393
    :goto_0
    if-eqz v1, :cond_1

    const v0, -0xb0a09

    goto :goto_1

    :cond_1
    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    if-eqz v0, :cond_2

    const/high16 v0, -0x1000000

    goto :goto_1

    :cond_2
    const v0, -0xededec

    .line 394
    :goto_1
    invoke-virtual {p0, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 395
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 397
    :cond_3
    return-void
.end method

.method private static scheduleIdleDrop(Landroid/app/Activity;)V
    .locals 3

    .line 316
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_0

    .line 317
    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$5;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$5;-><init>(Landroid/app/Activity;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    goto :goto_0

    .line 327
    :cond_0
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 329
    :goto_0
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    const-wide/16 v1, 0x5dc

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 330
    return-void
.end method

.method public static setAssistiveButtonEnabled(Landroid/app/Activity;Z)V
    .locals 2

    .line 536
    if-nez p0, :cond_0

    return-void

    .line 538
    :cond_0
    :try_start_0
    const-string v0, "NetMirrorSettings"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 539
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "assistive_s_button"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 540
    :catchall_0
    move-exception p1

    :goto_0
    nop

    .line 541
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->syncAssistiveButton(Landroid/app/Activity;)V

    .line 542
    return-void
.end method

.method public static setUserRefreshRate(Landroid/app/Activity;I)Z
    .locals 7

    .line 271
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 272
    :cond_0
    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    .line 273
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->probeDisplayModes(Landroid/app/Activity;)V

    .line 275
    :try_start_0
    const-string v1, "NetMirrorSettings"

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 276
    const/4 v2, 0x1

    const-string v3, "display_refresh_rate"

    if-nez p1, :cond_2

    .line 277
    :try_start_1
    sget-object p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz p1, :cond_1

    .line 278
    sget-object p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v4, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 280
    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 281
    sput v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    .line 282
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxHz:I

    sget v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMaxModeId:I

    invoke-static {p0, p1, v1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    .line 283
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->scheduleIdleDrop(Landroid/app/Activity;)V

    .line 284
    return v2

    .line 287
    :cond_2
    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result v4

    .line 288
    if-nez v4, :cond_3

    const/16 v5, 0x3c

    if-le p1, v5, :cond_3

    .line 289
    return v0

    .line 291
    :cond_3
    sget-object v5, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz v5, :cond_4

    .line 292
    sget-object v5, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v6, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {v5, v6}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 294
    :cond_4
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v3, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 295
    sput p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    .line 296
    invoke-static {p0, p1, v4}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 297
    return v2

    .line 298
    :catchall_0
    move-exception p0

    .line 299
    return v0
.end method

.method public static setVideoPlaybackActive(Landroid/app/Activity;Z)V
    .locals 2

    .line 333
    sput-boolean p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sVideoPlaybackActive:Z

    .line 334
    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/reactnativecommunity/webview/NMDisplayController;->sActivityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 335
    :goto_0
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_3

    .line 337
    :cond_2
    :try_start_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_3

    .line 338
    sget-object v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/reactnativecommunity/webview/NMDisplayController;->sIdleRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 340
    :cond_3
    if-eqz p1, :cond_5

    .line 342
    const/16 p1, 0x3c

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result v0

    .line 343
    if-eqz v0, :cond_4

    .line 344
    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_1

    .line 346
    :cond_4
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    .line 348
    :goto_1
    goto :goto_2

    .line 350
    :cond_5
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    if-nez p1, :cond_6

    .line 351
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_2

    .line 353
    :cond_6
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->findModeIdForRate(Landroid/app/Activity;I)I

    move-result p1

    .line 354
    if-eqz p1, :cond_7

    .line 355
    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sPreferredRate:I

    invoke-static {p0, v0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V

    goto :goto_2

    .line 357
    :cond_7
    sget p1, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinHz:I

    sget v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sMinModeId:I

    invoke-static {p0, p1, v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->applyRefreshRateNow(Landroid/app/Activity;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    .line 361
    :catchall_0
    move-exception p0

    :goto_2
    nop

    .line 362
    return-void

    .line 335
    :cond_8
    :goto_3
    return-void
.end method

.method public static showIntroOverlay(Landroid/app/Activity;)V
    .locals 1

    .line 639
    if-eqz p0, :cond_1

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroShownThisProcess:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 640
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMDisplayController;->sIntroShownThisProcess:Z

    .line 641
    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$8;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$8;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 691
    return-void

    .line 639
    :cond_1
    :goto_0
    return-void
.end method

.method public static syncAssistiveButton(Landroid/app/Activity;)V
    .locals 1

    .line 553
    if-nez p0, :cond_0

    return-void

    .line 554
    :cond_0
    new-instance v0, Lcom/reactnativecommunity/webview/NMDisplayController$7;

    invoke-direct {v0, p0}, Lcom/reactnativecommunity/webview/NMDisplayController$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 592
    return-void
.end method
