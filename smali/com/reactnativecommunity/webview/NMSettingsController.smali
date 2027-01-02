.class public final Lcom/reactnativecommunity/webview/NMSettingsController;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;


# static fields
.field private static final MAIN:Landroid/os/Handler;

.field private static final NAV_DUR_MS:J = 0x140L

.field private static final NAV_EASE:Landroid/view/animation/Interpolator;

.field private static final RIGHT_DOTS_H:I = 0x3

.field private static final RIGHT_INFO_MENU:I = 0x4

.field private static final RIGHT_MENU_ONLY:I = 0x2

.field private static final RIGHT_NONE:I = 0x0

.field private static final RIGHT_SEARCH_MENU:I = 0x1

.field private static sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

.field public static volatile sIsTvMode:Z


# instance fields
.field private activeDropdownBox:Landroid/widget/LinearLayout;

.field private final activityRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/app/Activity;",
            ">;"
        }
    .end annotation
.end field

.field private dropdownOverlay:Landroid/widget/FrameLayout;

.field private isAnimatingClose:Z

.field private isShowing:Z

.field private final onPageResumeHooks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private pageContainer:Landroid/widget/FrameLayout;

.field private final pageIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final pageViews:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

.field private rootOverlay:Landroid/widget/FrameLayout;

.field private topInsetPx:I

.field private uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 51
    const/4 v0, 0x0

    sput-boolean v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sIsTvMode:Z

    .line 54
    nop

    .line 55
    new-instance v0, Landroid/view/animation/PathInterpolator;

    const v1, 0x3e6147ae    # 0.22f

    const v2, 0x3eb851ec    # 0.36f

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v3, v2, v3}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    .line 56
    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    .line 68
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    .line 73
    const/4 v0, 0x0

    iput v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 74
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 75
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 78
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    .line 79
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    .line 80
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {p1, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 81
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolveTopInset(Landroid/app/Activity;)I

    move-result p1

    iput p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 82
    return-void
.end method

.method synthetic constructor <init>(Landroid/app/Activity;Lcom/reactnativecommunity/webview/NMSettingsController$1;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;-><init>(Landroid/app/Activity;)V

    return-void
.end method

.method static synthetic access$000()Lcom/reactnativecommunity/webview/NMSettingsController;
    .locals 1

    .line 45
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    return-object v0
.end method

.method static synthetic access$002(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsController;
    .locals 0

    .line 45
    sput-object p0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    return-object p0
.end method

.method static synthetic access$100(Lcom/reactnativecommunity/webview/NMSettingsController;)Ljava/lang/ref/WeakReference;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1200(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBetaPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/reactnativecommunity/webview/NMSettingsController;->filterCard(Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    return-object p0
.end method

.method static synthetic access$1700(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearancePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildQualityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Landroid/content/Context;)Z
    .locals 0

    .line 45
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->detachImmediate()V

    return-void
.end method

.method static synthetic access$2000(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2100(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2200(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppUiPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2300(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAssistivePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2400(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Z)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2500(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2600(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTrueLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)Landroid/view/View;
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildGroupEnjoyPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$400(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/String;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->showInternal(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->handleBackInternal()V

    return-void
.end method

.method static synthetic access$600(Lcom/reactnativecommunity/webview/NMSettingsController;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    return-void
.end method

.method static synthetic access$700(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/FrameLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$800(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/FrameLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static synthetic access$900(Lcom/reactnativecommunity/webview/NMSettingsController;)Landroid/widget/LinearLayout;
    .locals 0

    .line 45
    iget-object p0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V
    .locals 2

    .line 2511
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2512
    const/high16 v0, 0x41580000    # 13.5f

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2514
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2515
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2516
    invoke-direct {p0, p1, p3, p4}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2517
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p4, 0x42080000    # 34.0f

    invoke-static {p1, p4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p4

    const/4 v1, -0x1

    invoke-direct {p3, v1, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p5, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2519
    new-instance p3, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {p3}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 2520
    const/4 p4, 0x0

    iput p4, p3, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 2521
    const/high16 p5, -0x80000000

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p5, v1}, Landroid/widget/GridLayout;->spec(IF)Landroid/widget/GridLayout$Spec;

    move-result-object p5

    iput-object p5, p3, Landroid/widget/GridLayout$LayoutParams;->columnSpec:Landroid/widget/GridLayout$Spec;

    .line 2522
    const/high16 p5, 0x41000000    # 8.0f

    if-eqz p6, :cond_0

    invoke-static {p1, p5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput v1, p3, Landroid/widget/GridLayout$LayoutParams;->leftMargin:I

    .line 2523
    if-eqz p6, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {p1, p5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p4

    :goto_1
    iput p4, p3, Landroid/widget/GridLayout$LayoutParams;->rightMargin:I

    .line 2524
    const/high16 p4, 0x41200000    # 10.0f

    invoke-static {p1, p4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, p3, Landroid/widget/GridLayout$LayoutParams;->bottomMargin:I

    .line 2525
    invoke-virtual {p2, v0, p3}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2526
    return-void
.end method

.method private buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;
    .locals 19

    .line 1224
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1225
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1226
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$36;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$36;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Advanced"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1230
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 1231
    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMDisplayController;->getPreferredRefreshRate(Landroid/app/Activity;)I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x5a

    .line 1232
    :goto_0
    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->isAssistiveButtonEnabled(Landroid/content/Context;)Z

    move-result v12

    .line 1234
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1235
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1236
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1237
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1238
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1239
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v10, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v15, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1241
    const-string v1, "DISPLAY"

    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1242
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1243
    nop

    .line 1244
    const-string v7, "Active: "

    if-nez v0, :cond_1

    const-string v0, "Active: Dynamic / Variable (VRR)"

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "Hz display mode"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v5, v0

    iget-object v6, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$37;

    invoke-direct {v4, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$37;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    .line 1243
    const/16 v1, 0xe

    const v2, -0x83c513

    const v3, -0xa4de4a

    const-string v16, "Screen Refresh Rate"

    const/16 v17, 0x1

    move-object/from16 v0, p0

    move-object/from16 v18, v4

    move-object/from16 v4, v16

    move-object/from16 v16, v6

    move/from16 v6, v17

    move-object v14, v7

    move-object/from16 v7, v16

    move-object/from16 v16, v11

    move-object v11, v8

    move-object/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1248
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1250
    const-string v0, "VISUAL EFFECTS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1251
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 1252
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$38;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$38;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x15

    const v2, -0x13b767

    const v3, -0x3fd92d

    const-string v4, "System Intensity"

    const-string v5, "Blur intensity, transparency & Liquid Glass"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1257
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1258
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    const-string v1, "nothing"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Nothing UI"

    goto :goto_2

    :cond_2
    const-string v0, "Default"

    .line 1259
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$39;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$39;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xb

    const v2, -0x1af6ec

    const v3, -0x61f4ec

    const-string v4, "App UI"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1264
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1266
    const-string v0, "ASSISTIVE"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1267
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 1268
    nop

    .line 1269
    if-eqz v12, :cond_3

    const-string v0, "Floating S-Button: On"

    goto :goto_3

    :cond_3
    const-string v0, "Floating S-Button: Off"

    :goto_3
    move-object v5, v0

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$40;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$40;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    .line 1268
    const/4 v1, 0x1

    const v2, -0xf15a17

    const v3, -0xfd7b39

    const-string v4, "Assistive"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1273
    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1275
    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1276
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v1, v16

    invoke-virtual {v1, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1277
    return-object v1
.end method

.method private buildAppUiPage(Landroid/content/Context;)Landroid/view/View;
    .locals 18

    .line 2102
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2103
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2104
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$74;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$74;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "App UI"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2108
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2109
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2110
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2111
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2112
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 2113
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v11, 0x42400000    # 48.0f

    invoke-static {v8, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v2, v4, v6, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2115
    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->isTvDevice(Landroid/content/Context;)Z

    move-result v4

    .line 2116
    iget-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v6, v6, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    const-string v11, "nothing"

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v12, "default"

    if-eqz v6, :cond_0

    move-object v6, v11

    goto :goto_0

    :cond_0
    move-object v6, v12

    .line 2118
    :goto_0
    const-string v13, "INTERFACE STYLE"

    iget-object v14, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v13, v14}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2119
    iget-object v13, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v13}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 2121
    new-instance v14, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v14, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 2122
    invoke-virtual {v12, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v14, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 2123
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v12, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 2124
    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    invoke-virtual {v12, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 2126
    nop

    .line 2127
    if-eqz v4, :cond_1

    const-string v6, "10-foot Netflix-inspired TV layout with frosted glass & red accents"

    goto :goto_1

    .line 2128
    :cond_1
    const-string v6, "Crimson-lit One UI cards with floating Liquid Glass dock"

    .line 2126
    :goto_1
    const-string v11, "Default"

    invoke-direct {v7, v8, v11, v6, v14}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2130
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2131
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsController$75;

    invoke-direct {v11, v7, v14, v12, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$75;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2142
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2143
    iget-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v13, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 2145
    const/high16 v11, 0x41600000    # 14.0f

    if-nez v4, :cond_3

    .line 2146
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2147
    const v15, 0x3f7ae148    # 0.98f

    invoke-static {v5, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2148
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2149
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2150
    const/16 v15, 0x10

    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2151
    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 2152
    invoke-virtual {v5, v6, v3, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2154
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2155
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-static {v8, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v8, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-direct {v6, v1, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2156
    invoke-static {v8, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2157
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2158
    invoke-virtual {v1, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 2159
    const/high16 v15, 0x40000000    # 2.0f

    invoke-static {v8, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    iget-object v15, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v15, v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-virtual {v1, v11, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2160
    invoke-virtual {v3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2161
    invoke-virtual {v5, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2163
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2164
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2165
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2166
    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2167
    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2168
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2169
    const-string v11, "Material UI"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2170
    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2171
    iget-object v11, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v11, :cond_2

    sget-object v11, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    goto :goto_2

    :cond_2
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_2
    invoke-virtual {v6, v11, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2172
    iget-object v11, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2173
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2175
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2176
    const-string v11, "UNDER DEV"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2177
    const/high16 v11, 0x41180000    # 9.5f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2178
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2179
    const/4 v11, -0x1

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2180
    const/high16 v11, 0x40e00000    # 7.0f

    invoke-static {v8, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v16, v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v8, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    move-object/from16 v17, v0

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v6, v15, v9, v11, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2181
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2182
    const v9, -0x2688fa

    invoke-virtual {v0, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2183
    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v8, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2184
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2185
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v0, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2186
    const/high16 v10, 0x41000000    # 8.0f

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2187
    invoke-virtual {v3, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2188
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2190
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2191
    const-string v3, "Material 3 Expressive look \u2022 Under development"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2192
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2193
    const v3, -0xa61f5

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2194
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v3, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2195
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2196
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v6, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2197
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$76;

    invoke-direct {v0, v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$76;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2203
    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2204
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    goto :goto_3

    .line 2145
    :cond_3
    move-object/from16 v17, v0

    move-object/from16 v16, v9

    .line 2207
    :goto_3
    nop

    .line 2208
    if-eqz v4, :cond_4

    const-string v0, "Dot-matrix monochrome TV layout with Nothing Red accents"

    goto :goto_4

    .line 2209
    :cond_4
    const-string v0, "Pitch-black technical grid, monospace headers & Nothing Red accents"

    .line 2207
    :goto_4
    const-string v1, "Nothing UI"

    invoke-direct {v7, v8, v1, v0, v12}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2211
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2212
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$77;

    invoke-direct {v1, v7, v14, v12, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$77;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2223
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2224
    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2226
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2227
    const-string v1, "Changes the entire app appearance while keeping all features, playback controls, and downloads identical."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2228
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2229
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2230
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2231
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2232
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2234
    move-object/from16 v0, v17

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2235
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v16

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2236
    return-object v2
.end method

.method private buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;
    .locals 16

    .line 972
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 973
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 974
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$25;

    invoke-direct {v4, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$25;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$26;

    invoke-direct {v5, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$26;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/4 v6, 0x0

    const-string v1, "Appearance & Playback"

    const/4 v2, 0x0

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 994
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 995
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 996
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 997
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 998
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 999
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v14, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1001
    const-string v0, "DISPLAY & MEDIA"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1002
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 1004
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$27;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$27;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xb

    const v2, -0x9c990f

    const v3, -0xb0b91b

    const-string v4, "Appearance"

    const-string v5, "Dark Mode, Follow system & AMOLED Dark"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1008
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1010
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v1, "low"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Low"

    goto :goto_0

    :cond_0
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v1, "medium"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "Medium"

    goto :goto_0

    :cond_1
    const-string v0, "High"

    .line 1011
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Default playback: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$28;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$28;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xc

    const v2, -0xeb475a

    const v3, -0xf26b78

    const-string v4, "Video Quality"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1016
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1017
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1018
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1019
    return-object v11
.end method

.method private buildAppearancePage(Landroid/content/Context;)Landroid/view/View;
    .locals 10

    .line 1023
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1024
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1025
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$29;

    invoke-direct {v7, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$29;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v8, 0x0

    const-string v3, "Appearance"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1029
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1030
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1031
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1032
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1033
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1034
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v1, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1036
    const-string v1, "THEME MODE"

    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1037
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1039
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v5, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1040
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v6, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1041
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v7, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1042
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v8, :cond_0

    .line 1043
    const v8, -0x28e6df

    invoke-virtual {v5, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1044
    invoke-virtual {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1045
    invoke-virtual {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1048
    :cond_0
    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result v8

    .line 1049
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    if-eqz v9, :cond_1

    goto :goto_0

    :cond_1
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v8, v8, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    const-string v9, "dark"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    .line 1050
    :goto_0
    invoke-virtual {v5, v8, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1051
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    invoke-virtual {v6, v9, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1052
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    invoke-virtual {v7, v9, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1054
    if-eqz v8, :cond_2

    const-string v8, "Grey dark mode enabled"

    goto :goto_1

    :cond_2
    const-string v8, "Light mode active"

    :goto_1
    const-string v9, "Dark Mode"

    invoke-direct {p0, p1, v9, v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1055
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1056
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1057
    const-string v8, "Follow system"

    const-string v9, "Follow your device Dark/Light theme"

    invoke-direct {p0, p1, v8, v9, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1058
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1059
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1061
    const-string v1, "OLED DISPLAY"

    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1062
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1063
    const-string v8, "Amoled Dark"

    const-string v9, "Switch on for pure black OLED theme"

    invoke-direct {p0, p1, v8, v9, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1064
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1065
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1067
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$30;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$30;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v5, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1077
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$31;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$31;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v6, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1086
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$32;

    invoke-direct {v1, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$32;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1099
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1100
    const-string v5, "Turning Dark Mode off switches the entire app interface to optimized Light Mode while keeping the video player dark. Enable Follow system to match your device theme automatically."

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1101
    const/high16 v5, 0x41500000    # 13.0f

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1102
    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v5, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1103
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1104
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, v7, v8, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1105
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1107
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1108
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p1, v1, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1109
    return-object v0
.end method

.method private buildAssistivePage(Landroid/content/Context;)Landroid/view/View;
    .locals 22

    .line 1823
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1824
    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1825
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$66;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$66;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Assistive"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1829
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Landroid/app/Activity;

    .line 1830
    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->isAssistiveButtonEnabled(Landroid/content/Context;)Z

    move-result v14

    .line 1832
    new-instance v15, Landroid/widget/ScrollView;

    invoke-direct {v15, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1833
    const/4 v8, 0x0

    invoke-virtual {v15, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1834
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1835
    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1836
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1837
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v7, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1839
    const-string v0, "ON-SCREEN CONTROLS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1840
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1842
    nop

    .line 1843
    if-eqz v14, :cond_0

    const-string v0, "On \u2014 Floating settings icon visible on screen"

    goto :goto_0

    :cond_0
    const-string v0, "Off \u2014 Floating settings icon is hidden"

    :goto_0
    move-object v5, v0

    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 1842
    const/4 v1, 0x1

    const v2, -0xf15a17

    const v3, -0xfd7b39

    const-string v16, "S-Button"

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v0, p0

    move-object/from16 v19, v4

    move-object/from16 v4, v16

    move-object/from16 v20, v6

    move/from16 v6, v17

    move-object/from16 v21, v7

    move-object/from16 v7, v19

    move-object/from16 v8, v18

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1845
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 1846
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1847
    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v3, :cond_1

    const v3, -0x28e6df

    invoke-virtual {v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1848
    :cond_1
    const/4 v3, 0x0

    invoke-virtual {v2, v14, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1849
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$67;

    invoke-direct {v4, v9, v13, v1, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$67;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/app/Activity;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1857
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$68;

    invoke-direct {v1, v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$68;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1860
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1861
    move-object/from16 v1, v20

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1862
    move-object/from16 v0, v21

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1864
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1865
    const-string v2, "Turn on S-Button to show the floating quick-settings icon on the bottom right corner of the screen."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1866
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1867
    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1868
    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1869
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41600000    # 14.0f

    invoke-static {v10, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v5, v6, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1870
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1872
    invoke-virtual {v15, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1873
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1874
    return-object v11
.end method

.method private buildBetaPage(Landroid/content/Context;)Landroid/view/View;
    .locals 22

    .line 2356
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2357
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2358
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$80;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$80;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Beta Testing"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2362
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2363
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2364
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2365
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2366
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 2367
    const/high16 v15, 0x41000000    # 8.0f

    invoke-static {v10, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v14, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2369
    const-string v0, "BETA PROGRAM"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2370
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2371
    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 2372
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_0

    const v1, -0x28e6df

    invoke-virtual {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 2373
    :cond_0
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    invoke-virtual {v8, v1, v13, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 2374
    nop

    .line 2375
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    if-eqz v1, :cond_1

    const-string v1, "On \u2014 Experimental features unlocked"

    goto :goto_0

    :cond_1
    const-string v1, "Off \u2014 Enable to access upcoming beta features"

    .line 2374
    :goto_0
    const-string v2, "Enable Beta Testing"

    invoke-direct {v9, v10, v2, v1, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 2376
    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/TextView;

    .line 2377
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2378
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2380
    const-string v0, "EXPERIMENTAL FEATURES"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v7

    .line 2381
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    const/16 v17, 0x8

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    const/16 v0, 0x8

    :goto_1
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2382
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2383
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2384
    iget-object v5, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$81;

    invoke-direct {v4, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$81;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x15

    const v2, -0xf9492c

    const v3, -0xfd7b39

    const-string v18, "True Liquid Glass"

    const-string v19, "Dedicated full-screen experimental glass engine"

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v21, v4

    move-object/from16 v4, v18

    move-object/from16 v18, v5

    move-object/from16 v5, v19

    move-object v13, v6

    move/from16 v6, v20

    move-object v15, v7

    move-object/from16 v7, v18

    move-object/from16 v18, v11

    move-object v11, v8

    move-object/from16 v8, v21

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2389
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2390
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 2391
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$82;

    invoke-direct {v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$82;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x8

    const v2, -0x74a30a

    const v3, -0x92d727

    const-string v4, "Group Enjoy"

    const-string v5, "Watch movies & series together in sync (Beta)"

    const/4 v6, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2396
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2397
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2398
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2400
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2401
    const-string v0, "NetMirror v3.8.6 (Beta 2) beta modules active."

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2402
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2403
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2404
    const/high16 v0, 0x41000000    # 8.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {v5, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2405
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    goto :goto_3

    :cond_4
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2406
    invoke-virtual {v14, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2408
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$83;

    move-object v0, v7

    move-object/from16 v1, p0

    move-object/from16 v2, v16

    move-object v3, v15

    move-object v4, v13

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$83;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v11, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 2420
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2421
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v1, v18

    invoke-virtual {v1, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2422
    return-object v1
.end method

.method private buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;
    .locals 28

    .line 1404
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1405
    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1406
    const-string v12, "Home Floating Bar"

    const-string v13, "Transparent Blur"

    if-eqz v9, :cond_0

    move-object v1, v12

    goto :goto_0

    :cond_0
    move-object v1, v13

    :goto_0
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$47;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$47;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1410
    new-instance v14, Landroid/widget/ScrollView;

    invoke-direct {v14, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1411
    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1412
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1413
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1414
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1415
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v6, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1417
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/high16 v4, 0x41400000    # 12.0f

    const/high16 v3, 0x41500000    # 13.0f

    if-eqz v1, :cond_2

    .line 1418
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1419
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Liquid Glass is currently enabled. Turn off Liquid Glass to customize "

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    move-object v12, v13

    :goto_1
    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v11, " manually."

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1420
    const v2, -0x440dc

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1421
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1422
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v1, v11, v15, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1423
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1426
    :cond_2
    if-eqz v9, :cond_3

    const-string v1, "FLOATING BAR INTENSITY"

    goto :goto_2

    :cond_3
    const-string v1, "BLUR & TRANSPARENCY"

    :goto_2
    iget-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1427
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v11

    .line 1428
    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1429
    invoke-virtual {v11, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1431
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    if-eqz v9, :cond_4

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    goto :goto_3

    :cond_4
    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    .line 1432
    :goto_3
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    if-eqz v9, :cond_5

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    goto :goto_4

    :cond_5
    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    :goto_4
    move v12, v1

    .line 1434
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;

    invoke-direct {v13, v8, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;-><init>(Landroid/content/Context;Z)V

    .line 1435
    invoke-virtual {v13, v0, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;->setParams(II)V

    .line 1437
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1438
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "px"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1439
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1440
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1441
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1442
    const v1, 0x3f6147ae    # 0.88f

    invoke-static {v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1443
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const-string v18, "RESET"

    const-string v19, "Reset"

    if-eqz v1, :cond_6

    move-object/from16 v1, v18

    goto :goto_5

    :cond_6
    move-object/from16 v1, v19

    :goto_5
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1444
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1445
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const/high16 v20, 0x41380000    # 11.5f

    if-eqz v1, :cond_7

    const/high16 v1, 0x41380000    # 11.5f

    goto :goto_6

    :cond_7
    const/high16 v1, 0x41400000    # 12.0f

    :goto_6
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1446
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_8

    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v1

    goto :goto_7

    :cond_8
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_7
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1447
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const v21, 0x3d75c28f    # 0.06f

    if-eqz v1, :cond_9

    const v1, 0x3d75c28f    # 0.06f

    goto :goto_8

    :cond_9
    const/4 v1, 0x0

    :goto_8
    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1448
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const v22, -0x33e3e3e1    # -4.092326E7f

    if-eqz v1, :cond_a

    const v1, -0x33e3e3e1    # -4.092326E7f

    goto :goto_9

    :cond_a
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    :goto_9
    iget-object v3, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const v24, 0x38ffffff

    if-eqz v3, :cond_b

    const v3, 0x38ffffff

    goto :goto_a

    :cond_b
    iget-object v3, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    :goto_a
    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v8, v1, v3, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1449
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v15, 0x40800000    # 4.0f

    invoke-static {v8, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    move-object/from16 v25, v6

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v8, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v4, v1, v5, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1450
    if-eqz v9, :cond_c

    const-string v1, "Floating Bar Blur"

    goto :goto_b

    :cond_c
    const-string v1, "Blur Intensity"

    :goto_b
    invoke-direct {v7, v8, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1451
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1452
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1453
    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1454
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1456
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    const/high16 v1, 0x42200000    # 40.0f

    int-to-float v0, v0

    const/4 v3, 0x0

    invoke-direct {v6, v8, v3, v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1457
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_d

    const v0, -0x28e6df

    invoke-virtual {v6, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setActiveTrackColor(I)V

    .line 1458
    :cond_d
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {v6, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setEnabled(Z)V

    .line 1459
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$48;

    move-object v0, v3

    const v15, 0x3f6147ae    # 0.88f

    move-object/from16 v1, p0

    move-object/from16 v17, v2

    move-object v15, v3

    move-object/from16 v23, v10

    const/high16 v10, 0x41500000    # 13.0f

    move/from16 v3, p2

    move-object v10, v4

    const/high16 v16, 0x41400000    # 12.0f

    move-object v4, v13

    move-object/from16 v26, v14

    const/high16 v14, 0x41000000    # 8.0f

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$48;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v6, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1470
    new-instance v15, Lcom/reactnativecommunity/webview/NMSettingsController$49;

    move-object v0, v15

    move/from16 v2, p2

    move-object v3, v6

    move-object/from16 v4, v17

    move-object v5, v13

    move-object v14, v6

    move-object/from16 v17, v13

    move-object/from16 v27, v25

    const/4 v13, -0x2

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$49;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1483
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1485
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1486
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "%"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1487
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1488
    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1489
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1490
    const v0, 0x3f6147ae    # 0.88f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1491
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_e

    move-object/from16 v0, v18

    goto :goto_c

    :cond_e
    move-object/from16 v0, v19

    :goto_c
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1492
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1493
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_f

    const/high16 v4, 0x41380000    # 11.5f

    goto :goto_d

    :cond_f
    const/high16 v4, 0x41400000    # 12.0f

    :goto_d
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1494
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_10

    invoke-static/range {p1 .. p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_e

    :cond_10
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_e
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1495
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_11

    const v0, 0x3d75c28f    # 0.06f

    goto :goto_f

    :cond_11
    const/4 v0, 0x0

    :goto_f
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1496
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_12

    const v0, -0x33e3e3e1    # -4.092326E7f

    goto :goto_10

    :cond_12
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    :goto_10
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_13

    const v1, 0x38ffffff

    goto :goto_11

    :cond_13
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    :goto_11
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v8, v0, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1497
    const/high16 v0, 0x41200000    # 10.0f

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v8, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v10, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1498
    if-eqz v9, :cond_14

    const-string v0, "Floating Bar Transparency"

    goto :goto_12

    :cond_14
    const-string v0, "Transparency Intensity"

    :goto_12
    invoke-direct {v7, v8, v0, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1499
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1500
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1501
    invoke-virtual {v0, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1502
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v1, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1503
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1504
    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1506
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    const/high16 v0, 0x42c80000    # 100.0f

    int-to-float v1, v12

    const/4 v2, 0x0

    invoke-direct {v13, v8, v2, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1507
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v0, :cond_15

    const v0, -0x28e6df

    invoke-virtual {v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setActiveTrackColor(I)V

    .line 1508
    :cond_15
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    invoke-virtual {v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setEnabled(Z)V

    .line 1509
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$50;

    move-object v0, v12

    move-object/from16 v1, p0

    move-object v2, v6

    move/from16 v3, p2

    move-object/from16 v4, v17

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$50;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v13, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1520
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$51;

    move-object v0, v12

    move/from16 v2, p2

    move-object v3, v13

    move-object v4, v6

    move-object/from16 v5, v17

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$51;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$BlurPreviewView;Landroid/content/Context;)V

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1533
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1535
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43280000    # 168.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v14, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1536
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1537
    move-object/from16 v1, v17

    invoke-virtual {v11, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1538
    move-object/from16 v0, v27

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1540
    move-object/from16 v1, v26

    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1541
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v14, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v23

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1542
    return-object v2
.end method

.method private buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;
    .locals 20

    .line 1878
    move-object/from16 v9, p0

    move-object/from16 v7, p1

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1879
    const/4 v8, 0x1

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1880
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$69;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$69;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Feedback & Bug Report"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1884
    new-instance v11, Landroid/widget/ScrollView;

    invoke-direct {v11, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1885
    const/4 v12, 0x0

    invoke-virtual {v11, v12}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1886
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1887
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1888
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1889
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v7, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x42600000    # 56.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v13, v1, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1891
    const-string v1, "Feedback"

    const-string v3, "Feature Request"

    const-string v4, "Bug Report"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v6

    .line 1892
    const-string v1, "feedback"

    const-string v3, "enhancement"

    const-string v4, "bug"

    filled-new-array {v4, v1, v3}, [Ljava/lang/String;

    move-result-object v14

    .line 1893
    filled-new-array {v12}, [I

    move-result-object v5

    .line 1895
    const-string v1, "REPORT TYPE"

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v1, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1896
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-direct {v1, v7, v6, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1897
    invoke-virtual {v1, v12, v12, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setSelectedIndex(IZZ)V

    .line 1898
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v15, -0x1

    invoke-direct {v3, v15, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1900
    const-string v3, "DETAILS"

    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1901
    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1902
    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1903
    invoke-virtual {v3, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1905
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1906
    const-string v2, "Summary / Title"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1907
    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1908
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1909
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1910
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v4, v12, v12, v12, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1911
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1913
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1914
    const-string v4, "e.g. Prime Video settings menu or feature idea"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1915
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1916
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1917
    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1918
    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1919
    invoke-virtual {v2, v8}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1920
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    .line 1921
    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    .line 1922
    invoke-virtual {v2, v8, v12, v8, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1923
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1924
    iget-object v15, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v15, v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    const/high16 v16, 0x10000000

    const v17, 0x18ffffff

    if-eqz v15, :cond_0

    const/high16 v15, 0x10000000

    goto :goto_0

    :cond_0
    const v15, 0x18ffffff

    :goto_0
    invoke-virtual {v0, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1925
    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v15

    invoke-virtual {v0, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1926
    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    iget-object v15, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v15, v15, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v0, v4, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1927
    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1928
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/4 v4, -0x1

    invoke-direct {v0, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1930
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1931
    const-string v4, "Description"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1932
    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1933
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1934
    iget-object v4, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1935
    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v18, v10

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v15, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1936
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1938
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v7}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1939
    const-string v0, "Describe steps to reproduce, expected behavior, or your feature request..."

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1940
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1941
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 1942
    const/high16 v0, 0x41680000    # 14.5f

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1943
    const v0, 0x800033

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setGravity(I)V

    .line 1944
    const v0, 0x24001

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 1945
    const/4 v0, 0x4

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMinLines(I)V

    .line 1946
    const/16 v0, 0x8

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 1947
    const/4 v0, 0x1

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1948
    invoke-virtual {v4, v8, v12, v8, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1949
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1950
    iget-object v8, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-eqz v8, :cond_1

    const/high16 v8, 0x10000000

    goto :goto_1

    :cond_1
    const v8, 0x18ffffff

    :goto_1
    invoke-virtual {v0, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1951
    const/high16 v8, 0x41600000    # 14.0f

    invoke-static {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v0, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1952
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    iget-object v8, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v0, v10, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1953
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1954
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/4 v10, -0x1

    invoke-direct {v0, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1955
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1957
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$70;

    invoke-direct {v0, v9, v5, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsController$70;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[ILandroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setOnTabSelectListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs$OnTabSelectListener;)V

    .line 1974
    const-string v0, "DIAGNOSTICS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1975
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1976
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1977
    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v3, :cond_2

    const v3, -0x28e6df

    invoke-virtual {v1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1978
    :cond_2
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1979
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1980
    const v10, 0x3f7ae148    # 0.98f

    invoke-static {v8, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 1981
    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 1982
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1983
    const/16 v3, 0x10

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1984
    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x41600000    # 14.0f

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    move-object/from16 v17, v11

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-static {v7, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v8, v12, v3, v11, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1986
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1987
    const/4 v10, 0x1

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1989
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1990
    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1991
    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1992
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1993
    const-string v12, "Diagnostic Log"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1994
    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1995
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1996
    iget-object v12, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1997
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1999
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2000
    const-string v12, "BETA"

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2001
    const/high16 v12, 0x41200000    # 10.0f

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2002
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2003
    const/4 v12, -0x1

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2004
    const/high16 v12, 0x40e00000    # 7.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    move-object/from16 v16, v14

    const/high16 v14, 0x40000000    # 2.0f

    move-object/from16 v19, v6

    invoke-static {v7, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v7, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v11, v15, v6, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2005
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2006
    const v12, -0x2688fa

    invoke-virtual {v6, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2007
    const/high16 v12, 0x40c00000    # 6.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v14

    invoke-virtual {v6, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2008
    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2009
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v6, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2010
    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    iput v12, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2011
    invoke-virtual {v10, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2012
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2014
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2015
    const-string v10, "Off \u2022 Currently in Beta mode \u2014 log collection is inactive"

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2016
    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2017
    const v11, -0xa61f5

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2018
    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {v7, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v14, 0x0

    invoke-virtual {v6, v14, v12, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2019
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2021
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2022
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2023
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$71;

    invoke-direct {v3, v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$71;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2026
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$72;

    invoke-direct {v3, v9, v6, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$72;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 2035
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2036
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2038
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " (Android "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", API "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2039
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2040
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Target Repository: smartworldarafath/Netmirror\nAttached metadata: NetMirror v3.8.6 \u2022 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2041
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2042
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2043
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2044
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {v7, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v7, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v0, v3, v6, v1, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2045
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2047
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v7}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2048
    const v0, 0x3f75c28f    # 0.96f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2049
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 2050
    const-string v0, "Submit to GitHub Repo"

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2051
    const/4 v0, -0x1

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2052
    const/high16 v0, 0x41780000    # 15.5f

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2053
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2054
    const/16 v0, 0x11

    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 2055
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v7, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v7, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v10, v1, v6, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2056
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0x1af6ec

    const v6, -0x46e3e4

    filled-new-array {v3, v6}, [I

    move-result-object v3

    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2057
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2058
    invoke-virtual {v10, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2059
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsController$73;

    move-object v0, v11

    move-object/from16 v1, p0

    move-object v3, v4

    move-object/from16 v4, p1

    move-object/from16 v6, v19

    move-object/from16 v7, v16

    invoke-direct/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController$73;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/content/Context;[I[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2094
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2096
    move-object/from16 v0, v17

    invoke-virtual {v0, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2097
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v18

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2098
    return-object v2
.end method

.method private buildGroupEnjoyPage(Landroid/content/Context;)Landroid/view/View;
    .locals 13

    .line 2298
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2299
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2300
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$79;

    invoke-direct {v7, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$79;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v8, 0x0

    const-string v3, "Group Enjoy"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2304
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2305
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2306
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2307
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2308
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2309
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v5, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2311
    const-string v5, "WATCH PARTY (BETA)"

    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2312
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2313
    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v5, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2315
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2316
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2317
    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2319
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2320
    const-string v10, "Group Enjoy"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2321
    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2322
    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v7, v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v7, :cond_0

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v7

    goto :goto_0

    :cond_0
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v9, v7, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2323
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2324
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2326
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2327
    const-string v7, "BETA"

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2328
    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2329
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2330
    const/4 v9, -0x1

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2331
    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {p1, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p1, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v1, v10, v12, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2332
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2333
    const v10, -0x83c513

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2334
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {p1, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2335
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2336
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v6, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2337
    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2338
    invoke-virtual {v8, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2339
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2341
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2342
    const-string v6, "Synchronized watch-party rooms for enjoying movies and series together with friends in real time. Room creation, invite codes, and live playback sync are coming in upcoming beta builds."

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2343
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2344
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2345
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2346
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, v3, p1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2347
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2349
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2350
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2351
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v9, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2352
    return-object v0
.end method

.method private buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;
    .locals 44

    .line 1547
    move-object/from16 v11, p0

    move-object/from16 v10, p1

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1548
    const/4 v8, 0x1

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1549
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$52;

    invoke-direct {v5, v11}, Lcom/reactnativecommunity/webview/NMSettingsController$52;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Liquid Glass"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1553
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1554
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1555
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1556
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1557
    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1558
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v15, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1561
    const-string v0, "MATERIAL"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1562
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1563
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v6, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1564
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v1, :cond_0

    const v1, -0x28e6df

    invoke-virtual {v6, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1565
    :cond_0
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    invoke-virtual {v6, v1, v14, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1566
    nop

    .line 1567
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    if-eqz v1, :cond_1

    const-string v1, "Enabled - Selected elements refractive glass active"

    goto :goto_0

    :cond_1
    const-string v1, "Off - Manual Transparent Blur & Floating Bar active"

    .line 1566
    :goto_0
    const-string v2, "Liquid Glass"

    invoke-direct {v11, v10, v2, v1, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1569
    invoke-virtual {v1, v14}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroid/widget/TextView;

    .line 1570
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1571
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1574
    const-string v0, "APPLY TO"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1575
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1576
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 1577
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v3, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    .line 1578
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1579
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v8

    invoke-virtual {v3, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1581
    const-string v1, "Entire System"

    const-string v2, "Full-app glass shell across all surfaces"

    invoke-direct {v11, v10, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1582
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1583
    const-string v8, "Under Dev"

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1584
    const v8, -0xa61f5

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1585
    const/high16 v8, 0x41380000    # 11.5f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1586
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1587
    const v8, 0x33f59e0b

    const v7, 0x77f59e0b

    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {v10, v8, v7, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1588
    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    move-object/from16 v19, v4

    invoke-static {v10, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v8, v14, v7, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1589
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1591
    const-string v1, "Selected Elements"

    const-string v4, "Transparent Blur, Home Floating Bar & Glass controls"

    invoke-direct {v11, v10, v1, v4, v3}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1593
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1594
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1595
    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1596
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1599
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1600
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1601
    const/16 v14, 0x10

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1602
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x41900000    # 18.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v14, 0x40000000    # 2.0f

    invoke-static {v10, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v4, v7, v14, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1603
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1604
    const-string v4, "MANUAL CONTROLS"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1605
    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1606
    sget-object v4, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1607
    const v4, 0x3da3d70a    # 0.08f

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1608
    iget-object v4, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1609
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v4, v9, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1611
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1612
    const-string v1, "Reset Defaults"

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1613
    const v7, -0x10bbbc

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1614
    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1615
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1616
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v4, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {v10, v1, v4, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1617
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    move-object/from16 v24, v2

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v10, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v9, v4, v14, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1618
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1619
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1622
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v14

    .line 1623
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1624
    invoke-virtual {v14, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1626
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;

    invoke-direct {v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;-><init>(Landroid/content/Context;)V

    .line 1627
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$53;

    invoke-direct {v1, v11, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$53;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;)V

    .line 1634
    new-instance v0, Landroid/widget/GridLayout;

    invoke-direct {v0, v10}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    .line 1635
    move-object/from16 v25, v9

    const/4 v9, 0x2

    invoke-virtual {v0, v9}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 1637
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v26, v12

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v27, v13

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1638
    move-object/from16 v28, v8

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v29, v15

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object/from16 v30, v14

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1640
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    move-object/from16 v31, v0

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    int-to-float v0, v0

    move-object/from16 v32, v1

    const/high16 v1, 0x42200000    # 40.0f

    move-object/from16 v33, v2

    const/high16 v2, 0x43a00000    # 320.0f

    invoke-direct {v7, v10, v1, v2, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1642
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    const/4 v1, 0x0

    move-object/from16 v34, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v1, v3, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1643
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v3, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    move-object/from16 v35, v2

    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {v0, v10, v1, v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1644
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v2, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    move-object/from16 v22, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v1, v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1645
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    const v1, 0x3f4ccccd    # 0.8f

    move-object/from16 v36, v3

    const/high16 v3, 0x40200000    # 2.5f

    invoke-direct {v2, v10, v1, v3, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1646
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;

    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    const/high16 v1, 0x41a00000    # 20.0f

    move-object/from16 v37, v2

    const/4 v2, 0x0

    invoke-direct {v3, v10, v2, v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;-><init>(Landroid/content/Context;FFF)V

    .line 1648
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$54;

    move-object/from16 v1, v31

    move-object v0, v2

    move-object/from16 v31, v32

    move-object/from16 v32, v1

    move-object/from16 v1, p0

    move-object/from16 v38, v24

    move-object/from16 v24, v2

    move-object v2, v9

    move-object/from16 v39, v34

    move-object/from16 v34, v3

    move-object v3, v12

    move/from16 v41, v4

    move-object/from16 v40, v19

    move-object v4, v13

    move-object/from16 v42, v5

    move-object v5, v8

    move-object/from16 v43, v6

    move-object v6, v15

    move-object/from16 v19, v7

    move-object v7, v14

    invoke-direct/range {v0 .. v7}, Lcom/reactnativecommunity/webview/NMSettingsController$54;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 1658
    invoke-interface/range {v24 .. v24}, Ljava/lang/Runnable;->run()V

    .line 1659
    invoke-interface/range {v31 .. v31}, Ljava/lang/Runnable;->run()V

    .line 1661
    const-string v3, "Size"

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, v32

    move-object v4, v9

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1662
    const-string v3, "Depth"

    const/4 v6, 0x1

    move-object v4, v12

    move-object/from16 v5, v35

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1663
    const-string v3, "Bend"

    const/4 v6, 0x0

    move-object v4, v13

    move-object/from16 v5, v22

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1664
    const-string v3, "Dispersion"

    const/4 v6, 0x1

    move-object v4, v8

    move-object/from16 v5, v36

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1665
    const-string v3, "Zoom"

    const/4 v6, 0x0

    move-object v4, v15

    move-object/from16 v5, v37

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1666
    const-string v3, "Frost"

    const/4 v6, 0x1

    move-object v4, v14

    move-object/from16 v5, v34

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->addSliderCell(Landroid/content/Context;Landroid/widget/GridLayout;Ljava/lang/String;Landroid/widget/TextView;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Z)V

    .line 1668
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$55;

    move-object/from16 v8, v24

    move-object/from16 v9, v31

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$55;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v6, v19

    invoke-virtual {v6, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1675
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$56;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$56;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v7, v35

    invoke-virtual {v7, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1682
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$57;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$57;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v12, v22

    invoke-virtual {v12, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1689
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$58;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$58;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v13, v36

    invoke-virtual {v13, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1696
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$59;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$59;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v14, v37

    invoke-virtual {v14, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1703
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$60;

    invoke-direct {v0, v11, v8, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$60;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v15, v34

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;->setOnSliderChangeListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider$OnSliderChangeListener;)V

    .line 1711
    move-object/from16 v0, v30

    move-object/from16 v1, v32

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1712
    move-object/from16 v5, v29

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1715
    const-string v0, "LIVE PREVIEW"

    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1716
    iget-object v0, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1717
    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    move/from16 v2, v41

    invoke-virtual {v4, v2, v1, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1719
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1720
    const/4 v1, 0x0

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1721
    const/16 v2, 0x10

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1722
    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v3, v1, v1, v1, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1724
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1725
    const-string v1, "Preview"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1726
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1727
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1728
    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1729
    iget-object v1, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v2, v11, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    move-object/from16 v19, v4

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v10, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1730
    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v0, v2, v5, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1731
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1732
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct {v1, v5, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1734
    const/4 v2, 0x5

    new-array v1, v2, [[I

    const v0, -0x68cea

    const v2, -0x10bbbc

    filled-new-array {v2, v0}, [I

    move-result-object v0

    aput-object v0, v1, v5

    const v0, -0xef467f

    const v2, -0xf15a17

    filled-new-array {v0, v2}, [I

    move-result-object v0

    aput-object v0, v1, v4

    const v0, -0xf08992

    const v2, -0xf7d0b7

    filled-new-array {v0, v2}, [I

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, v1, v2

    const v0, -0x822c04

    const v2, -0xfce6da

    filled-new-array {v0, v2}, [I

    move-result-object v0

    const/4 v5, 0x3

    aput-object v0, v1, v5

    const v0, -0x70504

    const v2, -0x342a1f

    filled-new-array {v0, v2}, [I

    move-result-object v0

    const/4 v2, 0x4

    aput-object v0, v1, v2

    .line 1741
    const/4 v2, 0x5

    new-array v4, v2, [Landroid/widget/FrameLayout;

    .line 1742
    const/4 v0, 0x0

    :goto_1
    if-ge v0, v2, :cond_3

    .line 1743
    nop

    .line 1744
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v10}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1745
    const/high16 v2, 0x41f00000    # 30.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 1746
    move-object/from16 v21, v3

    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v10, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    .line 1747
    invoke-virtual {v5, v3, v3, v3, v3}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1748
    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    const v3, -0x19000001

    move-object/from16 v22, v4

    const/high16 v4, 0x41700000    # 15.0f

    move-object/from16 v24, v8

    const/4 v8, 0x0

    invoke-static {v10, v8, v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_2

    :cond_2
    move-object/from16 v22, v4

    move-object/from16 v24, v8

    const/4 v3, 0x0

    :goto_2
    invoke-virtual {v5, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1750
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1751
    aget-object v4, v1, v0

    const/4 v8, 0x0

    aget v4, v4, v8

    aget-object v8, v1, v0

    const/16 v16, 0x1

    aget v8, v8, v16

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeCircleGradient(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1752
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v4, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1754
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1755
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v10, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1756
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsController$61;

    move/from16 v18, v0

    move-object v0, v3

    move-object/from16 v23, v1

    move-object/from16 v1, p0

    const/16 v20, 0x5

    move-object/from16 v2, v33

    move-object/from16 v37, v14

    move-object/from16 v34, v15

    move-object/from16 v15, v21

    const/16 v17, 0x3

    move-object v14, v3

    move/from16 v3, v18

    move-object/from16 v36, v13

    move-object/from16 v13, v19

    move-object/from16 v19, v22

    const/high16 v21, 0x40c00000    # 6.0f

    move-object/from16 v4, v19

    move-object/from16 v35, v7

    move-object/from16 v22, v12

    move-object/from16 v12, v29

    move-object v7, v5

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/reactnativecommunity/webview/NMSettingsController$61;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$LiquidGlassPreviewView;I[Landroid/widget/FrameLayout;Landroid/content/Context;)V

    invoke-virtual {v7, v14}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1766
    aput-object v7, v19, v18

    .line 1767
    invoke-virtual {v15, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1742
    add-int/lit8 v0, v18, 0x1

    move-object v3, v15

    move-object/from16 v12, v22

    move-object/from16 v1, v23

    move-object/from16 v8, v24

    move-object/from16 v15, v34

    move-object/from16 v7, v35

    move-object/from16 v14, v37

    const/4 v2, 0x5

    const/4 v5, 0x3

    move-object/from16 v19, v13

    move-object/from16 v13, v36

    goto/16 :goto_1

    .line 1769
    :cond_3
    move-object/from16 v35, v7

    move-object/from16 v24, v8

    move-object/from16 v22, v12

    move-object/from16 v36, v13

    move-object/from16 v37, v14

    move-object/from16 v34, v15

    move-object/from16 v13, v19

    move-object/from16 v12, v29

    move-object v15, v3

    invoke-virtual {v13, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1770
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43520000    # 210.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v5, -0x1

    invoke-direct {v0, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move-object/from16 v1, v33

    invoke-virtual {v13, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1771
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1773
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$62;

    move-object/from16 v2, v42

    invoke-direct {v0, v11, v2, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$62;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Ljava/lang/Runnable;Landroid/content/Context;)V

    move-object/from16 v1, v43

    invoke-virtual {v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1782
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$63;

    move-object/from16 v2, v39

    move-object/from16 v1, v40

    invoke-direct {v0, v11, v1, v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$63;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    move-object/from16 v3, v38

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1791
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsController$64;

    invoke-direct {v0, v11, v1, v2, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$64;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;Landroid/content/Context;)V

    move-object/from16 v1, v28

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1800
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsController$65;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object v2, v6

    move-object/from16 v3, v35

    move-object/from16 v4, v22

    const/4 v14, -0x1

    move-object/from16 v5, v36

    move-object/from16 v6, v37

    move-object/from16 v7, v34

    move-object/from16 v15, v25

    move-object/from16 v10, p1

    invoke-direct/range {v0 .. v10}, Lcom/reactnativecommunity/webview/NMSettingsController$65;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassIosSlider;Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/content/Context;)V

    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1817
    move-object/from16 v0, v27

    invoke-virtual {v0, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1818
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v1, v14, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v26

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1819
    return-object v2
.end method

.method private buildQualityPage(Landroid/content/Context;)Landroid/view/View;
    .locals 16

    .line 1113
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1114
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1115
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$33;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$33;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Video Quality"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1119
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1120
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1121
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1122
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1123
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1124
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v8, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {v8, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v4, v5, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1126
    const-string v4, "PLAYBACK PREFERENCE"

    iget-object v5, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1127
    iget-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1128
    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 1129
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1131
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1132
    const-string v11, "Select Video Quality"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1133
    const/high16 v11, 0x41840000    # 16.5f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1134
    sget-object v11, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1135
    iget-object v11, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1136
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1138
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1139
    const-string v11, "Automatically selects preferred stream quality when available"

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1140
    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1141
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1142
    const/high16 v12, 0x40400000    # 3.0f

    invoke-static {v8, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v1, v12, v1, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1143
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1145
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;

    const-string v12, "Medium"

    const-string v14, "High"

    const-string v15, "Low"

    filled-new-array {v15, v12, v14}, [Ljava/lang/String;

    move-result-object v12

    iget-object v14, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-direct {v6, v8, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;-><init>(Landroid/content/Context;[Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1146
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v12, v12, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v14, "low"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x0

    goto :goto_0

    :cond_0
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v12, v12, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->quality:Ljava/lang/String;

    const-string v14, "medium"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v12, 0x1

    goto :goto_0

    :cond_1
    const/4 v12, 0x2

    .line 1147
    :goto_0
    invoke-virtual {v6, v12, v1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setSelectedIndex(IZZ)V

    .line 1148
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42280000    # 42.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    new-instance v12, Lcom/reactnativecommunity/webview/NMSettingsController$34;

    invoke-direct {v12, v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$34;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    invoke-virtual {v6, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs;->setOnTabSelectListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs$OnTabSelectListener;)V

    .line 1157
    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$QualityCompareView;

    invoke-direct {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$QualityCompareView;-><init>(Landroid/content/Context;)V

    .line 1158
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1159
    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1160
    invoke-virtual {v4, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1163
    const-string v4, "STREAMING QUALITY"

    iget-object v6, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1164
    iget-object v4, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1165
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1166
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1167
    const/16 v12, 0x10

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1168
    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v5, v12, v5, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1170
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1171
    const-string v12, "HD"

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1172
    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1173
    const/high16 v12, 0x41480000    # 12.5f

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1174
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1175
    const/16 v12, 0x11

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1176
    const v12, 0x26ffffff

    const/high16 v14, 0x41300000    # 11.0f

    const v15, -0x1af6ec

    invoke-static {v8, v15, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1177
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42200000    # 40.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1179
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1180
    iget-object v12, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v5, v12}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1181
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v10, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const/high16 v14, 0x41d00000    # 26.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-direct {v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1182
    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v8, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v8, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v12, v14, v1, v13, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1183
    invoke-virtual {v6, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1185
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1186
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1187
    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1188
    const-string v12, "1080p Full HD Streaming"

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1189
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1190
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1191
    iget-object v3, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1192
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1193
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1194
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v10, v10, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    if-eqz v10, :cond_2

    const-string v10, "Full HD 1080p streaming active"

    goto :goto_1

    :cond_2
    const-string v10, "Standard definition streaming"

    :goto_1
    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1195
    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1196
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v10, v10, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1197
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1198
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v1, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1200
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;

    invoke-direct {v5, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;-><init>(Landroid/content/Context;)V

    .line 1201
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v10, v10, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v10, :cond_3

    const v10, -0x28e6df

    invoke-virtual {v5, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnColor(I)V

    .line 1202
    :cond_3
    iget-object v10, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v10, v10, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->hd1080:Z

    invoke-virtual {v5, v10, v1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setChecked(ZZZ)V

    .line 1203
    new-instance v10, Lcom/reactnativecommunity/webview/NMSettingsController$35;

    invoke-direct {v10, v7, v3, v8}, Lcom/reactnativecommunity/webview/NMSettingsController$35;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v5, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;->setOnToggleListener(Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;)V

    .line 1211
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1212
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1213
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1215
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1216
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x1

    invoke-direct {v2, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1217
    return-object v9
.end method

.method private buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;
    .locals 8

    .line 2462
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2463
    const v1, 0x3f79999a    # 0.975f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2464
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2465
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2466
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2467
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    .line 2468
    invoke-virtual {v0, v4, v6, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2470
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2471
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2472
    invoke-virtual {v0, p4, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2474
    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2475
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2476
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2477
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v4, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v4, :cond_0

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2478
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_1

    const/high16 v3, 0x41700000    # 15.0f

    :cond_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2479
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_2

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p2

    goto :goto_0

    :cond_2
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2480
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_3

    const p2, 0x3d4ccccd    # 0.05f

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2481
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2482
    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2484
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2485
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2486
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2487
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p3, p3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2488
    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p1, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v2, p1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2489
    invoke-virtual {p4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2490
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2491
    return-object v0
.end method

.method private buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;
    .locals 23

    .line 1281
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1282
    const/4 v10, 0x1

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1283
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$41;

    invoke-direct {v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController$41;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Screen Refresh Rate"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1287
    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/app/Activity;

    .line 1288
    const/16 v0, 0x5a

    if-eqz v11, :cond_0

    invoke-static {v11}, Lcom/reactnativecommunity/webview/NMDisplayController;->getPreferredRefreshRate(Landroid/app/Activity;)I

    move-result v1

    move v12, v1

    goto :goto_0

    :cond_0
    const/16 v12, 0x5a

    .line 1290
    :goto_0
    new-instance v13, Landroid/widget/ScrollView;

    invoke-direct {v13, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1291
    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1292
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1293
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1294
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 1295
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v8, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v8, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v15, v1, v2, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1297
    const-string v1, "DISPLAY REFRESH RATE"

    iget-object v2, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1298
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 1300
    const/16 v1, 0x3c

    const/16 v2, 0x78

    filled-new-array {v1, v0, v2, v14}, [I

    move-result-object v16

    .line 1301
    const-string v0, "120Hz (Ultra Smooth 120 FPS)"

    const-string v1, "Dynamic / Variable (VRR)"

    const-string v2, "60Hz (Standard)"

    const-string v3, "90Hz (Balanced)"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v17

    .line 1302
    const-string v0, "Peak fluid animations on high refresh rate displays"

    const-string v1, "Boosts to max Hz on touch, drops to lowest supported Hz (60Hz / 48Hz / 30Hz / 1Hz) when idle"

    const-string v2, "Standard smooth 60 FPS, maximum battery efficiency"

    const-string v3, "Enhanced fluid scrolling with balanced battery consumption"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v18

    .line 1308
    const/4 v5, 0x4

    new-array v4, v5, [Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    .line 1310
    const/4 v3, 0x0

    :goto_1
    if-ge v3, v5, :cond_3

    .line 1311
    nop

    .line 1312
    new-instance v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;

    invoke-direct {v0, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;-><init>(Landroid/content/Context;)V

    aput-object v0, v4, v3

    .line 1313
    aget-object v0, v4, v3

    aget v1, v16, v3

    if-ne v12, v1, :cond_1

    const/4 v1, 0x1

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;->setRadioSelected(Z)V

    .line 1314
    aget-object v0, v17, v3

    aget-object v1, v18, v3

    aget-object v2, v4, v3

    invoke-direct {v7, v8, v0, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRadioRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1315
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$42;

    move-object v0, v1

    move-object v10, v1

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v2, v16

    move/from16 v19, v3

    move-object/from16 v20, v4

    move-object v4, v11

    const/16 v21, 0x4

    move-object/from16 v5, p1

    move-object/from16 v22, v11

    move-object v11, v6

    move-object/from16 v6, v20

    invoke-direct/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController$42;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[IILandroid/app/Activity;Landroid/content/Context;[Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassRadioDot;)V

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1330
    invoke-virtual {v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1331
    const/4 v0, 0x3

    move/from16 v14, v19

    if-ge v14, v0, :cond_2

    iget-object v0, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v7, v11, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1310
    :cond_2
    add-int/lit8 v3, v14, 0x1

    move-object v6, v11

    move-object/from16 v4, v20

    move-object/from16 v11, v22

    const/4 v5, 0x4

    const/4 v10, 0x1

    const/4 v14, 0x0

    goto :goto_1

    .line 1333
    :cond_3
    move-object v11, v6

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1335
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1336
    const-string v1, "Note: Default is 90Hz. If your device does not physically support a selected mode, standard 60Hz mode will be enforced automatically."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1337
    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1338
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1339
    iget-object v1, v7, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1340
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41600000    # 14.0f

    invoke-static {v8, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v8, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1341
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1343
    invoke-virtual {v13, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1344
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1345
    return-object v9
.end method

.method private buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;
    .locals 40

    .line 756
    move-object/from16 v15, p0

    move-object/from16 v9, p1

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 757
    const/4 v10, 0x1

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 759
    new-instance v13, Landroid/widget/EditText;

    invoke-direct {v13, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 760
    const-string v0, "Search settings..."

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 761
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 762
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextColor(I)V

    .line 763
    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 764
    invoke-virtual {v13, v10}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 765
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v0, v0, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v2, 0x41b80000    # 23.0f

    invoke-static {v9, v0, v1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 766
    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v13, v1, v3, v0, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 767
    const/16 v0, 0x8

    invoke-virtual {v13, v0}, Landroid/widget/EditText;->setVisibility(I)V

    .line 769
    nop

    .line 770
    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$14;

    invoke-direct {v4, v15, v13, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$14;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/EditText;Landroid/content/Context;)V

    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$15;

    invoke-direct {v5, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$15;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "Settings"

    const/4 v2, 0x1

    const/4 v3, 0x1

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 798
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v11, -0x2

    invoke-direct {v0, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 799
    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v9, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 800
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v9, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 801
    invoke-virtual {v14, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 803
    new-instance v7, Landroid/widget/ScrollView;

    invoke-direct {v7, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 804
    const/4 v6, 0x0

    invoke-virtual {v7, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 805
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 806
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 807
    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v9, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v5, v1, v0, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 809
    const-string v0, "LIBRARY & PERSONALIZATION"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v4

    .line 810
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 811
    iget-object v2, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$16;

    invoke-direct {v1, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$16;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/16 v16, 0x8

    const v17, -0xaae1

    const v18, -0x1ad1ec

    const-string v19, "History & Library"

    const-string v20, "History, Likes & Saved"

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move-object/from16 v22, v1

    move/from16 v1, v16

    move-object/from16 v16, v2

    move/from16 v2, v17

    move-object v12, v3

    move/from16 v3, v18

    move-object v11, v4

    move-object/from16 v4, v19

    move-object/from16 v23, v5

    move-object/from16 v5, v20

    const/4 v10, 0x0

    move/from16 v6, v21

    move-object/from16 v24, v7

    move-object/from16 v7, v16

    move-object/from16 v8, v22

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 815
    const-string v0, "history likes saved library watch my list"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 816
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 817
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v12, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 819
    nop

    .line 820
    invoke-direct/range {p0 .. p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->computeDownloadsSummary()Ljava/lang/String;

    move-result-object v5

    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$17;

    invoke-direct {v6, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$17;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 819
    const/16 v1, 0x9

    const v2, -0xef46a1

    const v3, -0xfa6997

    const-string v4, "Downloads"

    const/16 v16, 0x1

    move-object/from16 v0, p0

    move-object/from16 v20, v6

    move/from16 v6, v16

    move-object/from16 v16, v8

    move-object/from16 v8, v20

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 823
    const-string v0, "downloads offline movies series saved storage"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 824
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 825
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v12, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 827
    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$18;

    invoke-direct {v6, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$18;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xa

    const v2, -0x9c990f

    const v3, -0xb0b91b

    const-string v4, "Appearance & Playback"

    const-string v5, "Appearance, Themes & Video Quality"

    const/16 v20, 0x1

    move-object/from16 v0, p0

    move-object/from16 v21, v6

    move/from16 v6, v20

    move-object/from16 v20, v8

    move-object/from16 v8, v21

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 831
    const-string v0, "appearance playback theme dark light amoled video quality 1080p full hd"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 832
    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 834
    const-string v0, "GENERAL & PREFERENCES"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v7

    .line 835
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 836
    iget-object v5, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$19;

    invoke-direct {v4, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$19;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v1, 0x7

    const v2, -0xda9c15

    const v3, -0xe2b128

    const-string v21, "App Info"

    const-string v22, "Version v3.8.6 (Beta 2), architecture & details"

    const/16 v26, 0x1

    move-object/from16 v0, p0

    move-object/from16 v27, v4

    move-object/from16 v4, v21

    move-object/from16 v21, v5

    move-object/from16 v5, v22

    move-object v10, v6

    move/from16 v6, v26

    move-object/from16 v28, v7

    move-object/from16 v7, v21

    move-object/from16 v21, v8

    move-object/from16 v8, v27

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 841
    const-string v0, "app info version build package sdk architecture"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 842
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 843
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 845
    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$20;

    invoke-direct {v6, v15, v9, v15}, Lcom/reactnativecommunity/webview/NMSettingsController$20;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/16 v1, 0xd

    const v2, -0xdd3aa2

    const v3, -0xea7fc3

    const-string v4, "App Updates"

    const-string v5, "Check for new releases & auto-update"

    move-object/from16 v0, p0

    move-object/from16 v27, v6

    move/from16 v6, v26

    move-object/from16 v26, v8

    move-object/from16 v8, v27

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 849
    const-string v0, "app updates github release version"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 850
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 851
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 853
    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$21;

    invoke-direct {v6, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$21;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x25

    const v2, -0xa61f5

    const v3, -0x2688fa

    const-string v4, "Feedback & Bug Report"

    const-string v5, "Report bugs, send feedback & feature requests"

    const/16 v27, 0x1

    move-object/from16 v0, p0

    move-object/from16 v29, v6

    move/from16 v6, v27

    move-object/from16 v27, v8

    move-object/from16 v8, v29

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 857
    const-string v0, "feedback bug report log feature request issue github support"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 858
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 859
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 861
    iget-object v7, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$22;

    invoke-direct {v6, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$22;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xe

    const v2, -0x83c513

    const v3, -0xa4de4a

    const-string v4, "Advanced"

    const-string v5, "Screen Refresh Rate, System Intensity & Assistive"

    const/16 v29, 0x1

    move-object/from16 v0, p0

    move-object/from16 v30, v6

    move/from16 v6, v29

    move-object/from16 v29, v8

    move-object/from16 v8, v30

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 865
    const-string v0, "advanced screen refresh rate 60hz 90hz 120hz vrr system intensity liquid glass blur assistive s-button"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 866
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 868
    const-string v0, "BETA TESTING"

    iget-object v1, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v7

    .line 869
    iget-object v0, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v15, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 870
    iget-object v5, v15, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v4, Lcom/reactnativecommunity/webview/NMSettingsController$23;

    invoke-direct {v4, v15, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$23;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xf

    const v2, -0xf9492c

    const v3, -0xfd7b39

    const-string v30, "Beta Testing"

    const-string v31, "Experimental beta features & early previews"

    const/16 v32, 0x1

    move-object/from16 v0, p0

    move-object/from16 v33, v4

    move-object/from16 v4, v30

    move-object/from16 v30, v5

    move-object/from16 v5, v31

    move-object/from16 v34, v6

    move/from16 v6, v32

    move-object/from16 v35, v7

    move-object/from16 v7, v30

    move-object/from16 v30, v8

    move-object/from16 v8, v33

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 874
    const-string v0, "beta testing experimental preview"

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 875
    move-object/from16 v7, v34

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 877
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sIsTvMode:Z

    if-eqz v0, :cond_0

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v0, v1, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    .line 878
    :goto_0
    if-eqz v6, :cond_1

    .line 879
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 880
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 881
    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {v9, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    .line 883
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 884
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 885
    invoke-virtual {v2, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 886
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 888
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 889
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 890
    move-object/from16 v6, v28

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 891
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 893
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 894
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 895
    move-object/from16 v9, v35

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 896
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 898
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v25, v8

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v13, -0x2

    const/4 v14, 0x0

    invoke-direct {v3, v14, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 899
    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v3, v14, v14, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 900
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v14, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 901
    invoke-virtual {v15, v1, v14, v1, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 902
    move-object/from16 v34, v7

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v14, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 903
    invoke-virtual {v7, v1, v14, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 905
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 906
    invoke-virtual {v0, v4, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 908
    move-object/from16 v15, v23

    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 909
    move-object/from16 v7, v34

    goto :goto_1

    .line 910
    :cond_1
    move-object/from16 v34, v7

    move-object/from16 v25, v8

    move-object/from16 v18, v13

    move-object/from16 v19, v14

    move-object/from16 v15, v23

    move-object/from16 v6, v28

    move-object/from16 v9, v35

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    invoke-virtual {v15, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 911
    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 912
    invoke-virtual {v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 913
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 914
    invoke-virtual {v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 915
    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 918
    :goto_1
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsController$24;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object v2, v11

    move-object v3, v12

    move-object/from16 v4, v16

    const/high16 v12, 0x3f800000    # 1.0f

    move-object/from16 v5, v20

    move-object v8, v6

    move-object/from16 v6, v21

    move-object/from16 v16, v7

    move-object v7, v8

    move-object/from16 v20, v25

    move-object v8, v10

    move-object/from16 v21, v9

    move-object/from16 v9, v26

    move-object/from16 v10, v27

    move-object/from16 v11, v29

    move-object/from16 v12, v30

    move-object/from16 v37, v13

    move-object/from16 v36, v18

    move-object/from16 v13, v21

    move-object/from16 v38, v19

    move-object/from16 v14, v16

    move-object/from16 v39, v15

    move-object/from16 v15, v20

    invoke-direct/range {v0 .. v15}, Lcom/reactnativecommunity/webview/NMSettingsController$24;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    move-object/from16 v0, v36

    move-object/from16 v1, v37

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 929
    move-object/from16 v0, v24

    move-object/from16 v1, v39

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 930
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v38

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 931
    return-object v2
.end method

.method private buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;
    .locals 20

    .line 1349
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1350
    const/4 v7, 0x1

    invoke-virtual {v11, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1351
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$43;

    invoke-direct {v5, v9}, Lcom/reactnativecommunity/webview/NMSettingsController$43;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v6, 0x0

    const-string v1, "System Intensity"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1355
    new-instance v12, Landroid/widget/ScrollView;

    invoke-direct {v12, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1356
    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1357
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1358
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1359
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v10, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v0

    .line 1360
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v10, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x42400000    # 48.0f

    invoke-static {v10, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v14, v0, v1, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1362
    const-string v0, "VISUAL MATERIAL CONTROLS"

    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1363
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v15

    .line 1365
    iget-object v0, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-boolean v8, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgEnabled:Z

    .line 1366
    const-string v0, "Off \u2022 Disabled while Liquid Glass is On"

    const-string v1, "%"

    const-string v2, "px \u2022 Opacity "

    const-string v3, "Blur "

    if-eqz v8, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->blurPx:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v5, v5, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->transPct:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    .line 1367
    :goto_0
    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockBlurPx:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->dockTransPct:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object/from16 v16, v0

    .line 1368
    if-eqz v8, :cond_3

    .line 1369
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 1370
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgScope:Ljava/lang/String;

    const-string v2, "all"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "Entire system"

    goto :goto_2

    :cond_2
    const-string v1, "Selected elements"

    :goto_2
    iget-object v2, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    const/4 v4, 0x3

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v13

    aput-object v2, v4, v7

    const/4 v1, 0x2

    aput-object v3, v4, v1

    .line 1369
    const-string v1, "%s \u2022 Size %d \u2022 Depth %.2f"

    invoke-static {v0, v1, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v0

    goto :goto_3

    .line 1371
    :cond_3
    const-string v0, "Off"

    move-object/from16 v17, v0

    .line 1373
    :goto_3
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$44;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$44;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0x15

    const v2, -0xf5993e

    const v3, -0xfd7b39

    const-string v4, "Transparent Blur"

    const/16 v18, 0x1

    move-object/from16 v0, p0

    move-object/from16 v19, v6

    move/from16 v6, v18

    move/from16 v18, v8

    move-object/from16 v8, v19

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1377
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$45;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$45;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xa

    const v2, -0x13e2b2

    const v3, -0x41edc4

    const-string v4, "Home Floating Bar"

    const/16 v19, 0x1

    move-object/from16 v5, v16

    move-object/from16 v16, v6

    move/from16 v6, v19

    move-object v13, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1381
    if-eqz v18, :cond_4

    .line 1382
    invoke-direct {v9, v13}, Lcom/reactnativecommunity/webview/NMSettingsController;->tintSubtitleAmber(Landroid/widget/LinearLayout;)V

    .line 1383
    invoke-direct {v9, v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->tintSubtitleAmber(Landroid/widget/LinearLayout;)V

    .line 1386
    :cond_4
    iget-object v7, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$46;

    invoke-direct {v6, v9, v10}, Lcom/reactnativecommunity/webview/NMSettingsController$46;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V

    const/16 v1, 0xc

    const v2, -0xc74208

    const v3, -0x9c990f

    const-string v4, "Liquid Glass"

    const/4 v10, 0x1

    move-object/from16 v0, p0

    move-object/from16 v5, v17

    move-object/from16 v16, v6

    move v6, v10

    move-object v10, v8

    move-object/from16 v8, v16

    invoke-virtual/range {v0 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1391
    invoke-virtual {v15, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1392
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1393
    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1394
    iget-object v1, v9, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {v9, v15, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 1395
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1396
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1398
    invoke-virtual {v12, v14}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1399
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1400
    return-object v11
.end method

.method private buildTextSwitchRow(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)Landroid/widget/LinearLayout;
    .locals 6

    .line 2429
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2430
    const v1, 0x3f79999a    # 0.975f

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 2431
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 2432
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2433
    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2434
    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2435
    invoke-virtual {v0, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2437
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2438
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2439
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2440
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v5, v5, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v5, :cond_0

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2441
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_1

    const/high16 v3, 0x41700000    # 15.0f

    :cond_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2442
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_2

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p2

    goto :goto_0

    :cond_2
    sget-object p2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2443
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_3

    const p2, 0x3d4ccccd    # 0.05f

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    :goto_1
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2444
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2445
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2447
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2448
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2449
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2450
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p3, p3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2451
    const/high16 p3, 0x40000000    # 2.0f

    invoke-static {p1, p3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v2, p1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2452
    invoke-virtual {v4, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2453
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2454
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2455
    new-instance p1, Lcom/reactnativecommunity/webview/NMSettingsController$84;

    invoke-direct {p1, p0, p4}, Lcom/reactnativecommunity/webview/NMSettingsController$84;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2458
    return-object v0
.end method

.method private buildTrueLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;
    .locals 13

    .line 2240
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2241
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2242
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$78;

    invoke-direct {v7, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$78;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    const/4 v8, 0x0

    const-string v3, "True Liquid Glass"

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v2, p0

    invoke-virtual/range {v2 .. v8}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2246
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2247
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2248
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2249
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2250
    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    .line 2251
    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x42400000    # 48.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v4, v5, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2253
    const-string v5, "BETA MODULE"

    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5, v7}, Lcom/reactnativecommunity/webview/NMSettingsController;->createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2254
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2255
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {p1, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    .line 2256
    invoke-virtual {v5, v7, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2258
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2259
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2260
    const/16 v8, 0x10

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2261
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2262
    const-string v9, "True Liquid Glass"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2263
    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2264
    iget-object v9, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v9, v9, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v9, :cond_0

    sget-object v9, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v8, v9, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 2265
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2266
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2268
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2269
    const-string v8, "BETA"

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2270
    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2271
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2272
    const/4 v9, -0x1

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2273
    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x40400000    # 3.0f

    invoke-static {p1, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p1, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v1, v10, v12, v6, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2274
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2275
    const v10, -0xf9492c

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2276
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {p1, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v6, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2277
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2278
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v6, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2279
    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2280
    invoke-virtual {v7, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2281
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2283
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2284
    const-string v6, "This dedicated experimental section is ready for upcoming True Liquid Glass optical refraction controls. Current Liquid Glass settings remain unchanged inside Advanced > System Intensity."

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2285
    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2286
    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2287
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2288
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, v3, p1, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2289
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2291
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2292
    invoke-virtual {v2, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2293
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v9, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2294
    return-object v0
.end method

.method public static closeIfOpen()V
    .locals 2

    .line 118
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$3;

    invoke-direct {v1}, Lcom/reactnativecommunity/webview/NMSettingsController$3;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 125
    return-void

    .line 118
    :cond_1
    :goto_0
    return-void
.end method

.method private computeDownloadsSummary()Ljava/lang/String;
    .locals 7

    .line 936
    :try_start_0
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->getDownloadsJson()Ljava/lang/String;

    move-result-object v0

    .line 937
    new-instance v1, Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "{}"

    :goto_0
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 938
    const-string v0, "items"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 939
    nop

    .line 940
    nop

    .line 941
    const/4 v1, 0x0

    if-eqz v0, :cond_6

    .line 942
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_5

    .line 943
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 944
    if-nez v4, :cond_1

    goto :goto_2

    .line 945
    :cond_1
    const-string v5, "status"

    const-string v6, ""

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 946
    const-string v5, "completed"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 947
    :cond_2
    const-string v5, "downloading"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "queued"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "pending"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 942
    :cond_4
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_5
    move v1, v2

    goto :goto_3

    .line 941
    :cond_6
    const/4 v3, 0x0

    .line 950
    :goto_3
    if-lez v1, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " downloading \u2022 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " offline"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 951
    :cond_7
    if-lez v3, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " downloaded for offline play"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 952
    :catchall_0
    move-exception v0

    :cond_8
    nop

    .line 953
    const-string v0, "Offline movies & series"

    return-object v0
.end method

.method private detachImmediate()V
    .locals 2

    .line 372
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 373
    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 375
    :try_start_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 376
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 378
    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    .line 379
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    .line 380
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    .line 381
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 382
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 383
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 384
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 385
    return-void
.end method

.method private filterCard(Landroid/view/View;Landroid/widget/LinearLayout;[Landroid/view/View;Ljava/lang/String;)V
    .locals 8

    .line 957
    nop

    .line 958
    array-length v0, p3

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x8

    if-ge v2, v0, :cond_4

    aget-object v5, p3, v2

    .line 959
    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 960
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-virtual {v6, p4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    const/4 v6, 0x0

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v6, 0x1

    .line 961
    :goto_2
    if-eqz v6, :cond_2

    const/4 v4, 0x0

    :cond_2
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 962
    if-eqz v6, :cond_3

    add-int/lit8 v3, v3, 0x1

    .line 958
    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 964
    :cond_4
    if-lez v3, :cond_5

    const/4 p3, 0x0

    goto :goto_3

    :cond_5
    const/16 p3, 0x8

    :goto_3
    invoke-virtual {p1, p3}, Landroid/view/View;->setVisibility(I)V

    .line 965
    if-lez v3, :cond_6

    goto :goto_4

    :cond_6
    const/16 v1, 0x8

    :goto_4
    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 966
    return-void
.end method

.method public static handleBackIfOpen()Z
    .locals 2

    .line 107
    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->isOpen()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 108
    :cond_0
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$2;

    invoke-direct {v1}, Lcom/reactnativecommunity/webview/NMSettingsController$2;-><init>()V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method private handleBackInternal()V
    .locals 2

    .line 209
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 210
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 211
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 212
    return-void

    .line 214
    :cond_1
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2

    .line 215
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->popPage()V

    goto :goto_0

    .line 217
    :cond_2
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->closeAll()V

    .line 219
    :goto_0
    return-void

    .line 209
    :cond_3
    :goto_1
    return-void
.end method

.method private hideDropdown()V
    .locals 4

    .line 712
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 713
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 714
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-nez v1, :cond_0

    return-void

    .line 715
    :cond_0
    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 716
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 717
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 718
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v2, 0x3f666666    # 0.9f

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x8c

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 719
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$13;

    invoke-direct {v2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$13;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/FrameLayout;)V

    .line 720
    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 727
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 728
    goto :goto_0

    .line 729
    :cond_1
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 730
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 732
    :goto_0
    return-void
.end method

.method public static isOpen()Z
    .locals 1

    .line 103
    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sInstance:Lcom/reactnativecommunity/webview/NMSettingsController;

    iget-boolean v0, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isSystemDark(Landroid/content/Context;)Z
    .locals 2

    .line 2557
    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 2558
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    .line 2559
    const/16 v1, 0x10

    if-eq p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static isTvDevice(Landroid/content/Context;)Z
    .locals 3

    .line 2539
    sget-boolean v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sIsTvMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 2540
    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    .line 2542
    :cond_1
    :try_start_0
    const-string v2, "uimode"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/UiModeManager;

    .line 2543
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x4

    if-ne p0, v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    return v1

    .line 2544
    :catchall_0
    move-exception p0

    .line 2545
    return v0
.end method

.method public static isTv(Landroid/content/Context;)Z
    .locals 3

    sget-boolean v0, Lcom/reactnativecommunity/webview/NMSettingsController;->sIsTvMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_tv_is_tv

    return v1

    :cond_tv_is_tv
    const/4 v0, 0x0

    if-nez p0, :cond_tv_ctx

    return v0

    :cond_tv_ctx
    const/4 v1, 0x1

    const-string v2, "uimode"

    :try_start_tv
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/UiModeManager;

    if-eqz p0, :cond_tv_not_tv

    invoke-virtual {p0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result p0
    :try_end_tv
    .catchall {:try_start_tv .. :try_end_tv} :catchall_tv

    const/4 v2, 0x4

    if-ne p0, v2, :cond_tv_not_tv

    goto :goto_tv

    :cond_tv_not_tv
    const/4 v1, 0x0

    :goto_tv
    sput-boolean v1, Lcom/reactnativecommunity/webview/NMSettingsController;->sIsTvMode:Z

    return v1

    :catchall_tv
    move-exception p0

    return v0
.end method

.method private makeSliderLabelRow(Landroid/content/Context;Ljava/lang/String;Landroid/widget/TextView;)Landroid/widget/LinearLayout;
    .locals 4

    .line 2495
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2496
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2497
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2498
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 2499
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v3, :cond_0

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2500
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2501
    const/high16 p2, 0x41600000    # 14.0f

    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2502
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object p1

    goto :goto_0

    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2503
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean p1, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p1, :cond_2

    const p1, 0x3d4ccccd    # 0.05f

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2504
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2505
    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2506
    return-object v0
.end method

.method public static declared-synchronized open(Landroid/app/Activity;)V
    .locals 2

    const-class v0, Lcom/reactnativecommunity/webview/NMSettingsController;

    monitor-enter v0

    .line 85
    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->open(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 86
    monitor-exit v0

    return-void

    .line 84
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized open(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 3

    const-class v0, Lcom/reactnativecommunity/webview/NMSettingsController;

    monitor-enter v0

    .line 89
    if-eqz p0, :cond_1

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 90
    :cond_0
    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$1;

    invoke-direct {v2, p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController$1;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 100
    monitor-exit v0

    return-void

    .line 88
    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 89
    :cond_1
    :goto_0
    monitor-exit v0

    return-void
.end method

.method private rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    .line 420
    const-string v0, "library"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildLibraryHub(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 421
    :cond_0
    const-string v0, "history"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildHistoryPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 422
    :cond_1
    const-string v0, "likes"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildMediaGridPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 423
    :cond_2
    const-string v0, "saved"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0, v2}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildMediaGridPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 424
    :cond_3
    const-string v0, "downloads"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 425
    :cond_4
    const-string v0, "dl_settings"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadSettingsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 426
    :cond_5
    const-string v0, "app_hub"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearanceHub(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 427
    :cond_6
    const-string v0, "appearance"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearancePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 428
    :cond_7
    const-string v0, "quality"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildQualityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 429
    :cond_8
    const-string v0, "info"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppInfoPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 430
    :cond_9
    const-string v0, "updates"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {p1, p2, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppUpdatesPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 431
    :cond_a
    const-string v0, "feedback"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 432
    :cond_b
    const-string v0, "advanced"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAdvancedPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 433
    :cond_c
    const-string v0, "refresh_rate"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRefreshRatePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 434
    :cond_d
    const-string v0, "sys_intensity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildSystemIntensityPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 435
    :cond_e
    const-string v0, "app_ui"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppUiPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 436
    :cond_f
    const-string v0, "si_blur"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-direct {p0, p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 437
    :cond_10
    const-string v0, "si_dock"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-direct {p0, p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBlurIntensityPage(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 438
    :cond_11
    const-string v0, "si_liquid"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 439
    :cond_12
    const-string v0, "true_lg"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildTrueLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 440
    :cond_13
    const-string v0, "group_enjoy"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildGroupEnjoyPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 441
    :cond_14
    const-string v0, "assistive"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildAssistivePage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 442
    :cond_15
    const-string v0, "beta"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_16

    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildBetaPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 443
    :cond_16
    invoke-direct {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private static resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;
    .locals 4

    .line 2550
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->isSystemDark(Landroid/content/Context;)Z

    move-result p0

    .line 2551
    iget-boolean v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_0

    :cond_1
    const-string p0, "light"

    iget-object v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    .line 2552
    :goto_0
    const-string v0, "nothing"

    iget-object v3, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->appUiStyle:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 2553
    new-instance v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    if-nez p0, :cond_2

    iget-boolean p1, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    invoke-direct {v3, p0, v1, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;-><init>(ZZZ)V

    return-object v3
.end method

.method private static resolveTopInset(Landroid/app/Activity;)I
    .locals 4

    .line 2563
    if-eqz p0, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 2565
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    .line 2566
    if-eqz v0, :cond_0

    .line 2567
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2568
    if-lez v0, :cond_0

    return v0

    .line 2570
    :catchall_0
    move-exception v0

    :cond_0
    nop

    .line 2572
    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2573
    :goto_0
    if-lez v0, :cond_3

    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    .line 2574
    :cond_3
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private showInternal(Ljava/lang/String;)V
    .locals 9

    .line 128
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 129
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    .line 130
    :cond_0
    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 131
    if-nez v1, :cond_1

    return-void

    .line 133
    :cond_1
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->load(Landroid/content/Context;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v2

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    .line 134
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v2

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 135
    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolveTopInset(Landroid/app/Activity;)I

    move-result v2

    iput v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    .line 137
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 138
    iget-boolean v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v2, :cond_2

    return-void

    .line 139
    :cond_2
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 142
    :cond_3
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    .line 143
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 144
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 145
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 146
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 147
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v2, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    nop

    .line 149
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/high16 v6, 0x42400000    # 48.0f

    invoke-static {v0, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 152
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    .line 153
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 156
    new-instance v5, Landroid/widget/FrameLayout;

    invoke-direct {v5, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    .line 157
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    const/16 v6, 0x8

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 158
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    new-instance v6, Lcom/reactnativecommunity/webview/NMSettingsController$4;

    invoke-direct {v6, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$4;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 161
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 165
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 166
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->clear()V

    .line 168
    invoke-direct {p0, v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->buildRootSettingsPage(Landroid/content/Context;)Landroid/view/View;

    move-result-object v5

    .line 169
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v2, v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 170
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    const-string v6, "root"

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 171
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 172
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 173
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    iput-boolean v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    .line 180
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 181
    const-string v1, "try{window.__NM_SETTINGS_OPEN__=true;}catch(e){}"

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V

    .line 183
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setTranslationX(F)V

    .line 184
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const v2, 0x3f7851ec    # 0.97f

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 185
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 186
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 187
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 188
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 189
    const-wide/16 v2, 0x140

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    sget-object v2, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 190
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsController$5;

    invoke-direct {v2, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$5;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 191
    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    .line 197
    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 199
    const-string v1, "updates"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 200
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, p1, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildAppUpdatesPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->pushPage(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    .line 201
    :cond_4
    const-string v1, "downloads"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 202
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, p1, p0}, Lcom/reactnativecommunity/webview/NMSettingsMediaPages;->buildDownloadsPage(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Lcom/reactnativecommunity/webview/NMSettingsMediaPages$Host;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, v1, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->pushPage(Ljava/lang/String;Landroid/view/View;)V

    goto :goto_0

    .line 204
    :cond_5
    const/16 p1, 0x5a

    invoke-static {v5, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 206
    :goto_0
    return-void

    .line 129
    :cond_6
    :goto_1
    return-void
.end method

.method private tintSubtitleAmber(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 2529
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 2530
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2531
    instance-of v2, v1, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    .line 2532
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 2533
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_0

    check-cast v1, Landroid/widget/TextView;

    const v2, -0xa61f5

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2529
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2536
    :cond_1
    return-void
.end method

.method private static triggerBodyStagger(Landroid/view/View;I)V
    .locals 5

    .line 735
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 736
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 737
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 738
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 739
    instance-of v3, v2, Landroid/widget/ScrollView;

    if-eqz v3, :cond_2

    move-object v3, v2

    check-cast v3, Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getChildCount()I

    move-result v4

    if-lez v4, :cond_2

    .line 740
    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    .line 741
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 742
    check-cast p0, Landroid/view/ViewGroup;

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->playStaggeredEntrance(Landroid/view/ViewGroup;I)V

    .line 744
    :cond_1
    return-void

    .line 746
    :cond_2
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    instance-of v3, v2, Landroid/widget/EditText;

    if-nez v3, :cond_3

    .line 747
    invoke-static {v2, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 737
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 750
    :cond_4
    return-void
.end method


# virtual methods
.method public addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V
    .locals 4

    .line 650
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 651
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 652
    iget-boolean v2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v2, :cond_1

    .line 653
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;

    iget-boolean v2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isLight:Z

    if-eqz v2, :cond_0

    const/high16 v2, 0x26000000

    goto :goto_0

    :cond_0
    const v2, 0x33ffffff

    :goto_0
    invoke-direct {v1, v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$DashedDividerView;-><init>(Landroid/content/Context;I)V

    goto :goto_1

    .line 655
    :cond_1
    iget v2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 657
    :goto_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-boolean p2, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p2, :cond_2

    const/high16 p2, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const p2, 0x3f333333    # 0.7f

    :goto_2
    invoke-static {v0, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p2

    const/4 v3, 0x1

    invoke-static {v3, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v3, -0x1

    invoke-direct {v2, v3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 658
    const/high16 p2, 0x41800000    # 16.0f

    invoke-static {v0, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p2

    .line 659
    const/4 v0, 0x0

    invoke-virtual {v2, p2, v0, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 660
    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    return-void
.end method

.method public buildTopBar(Ljava/lang/String;ZILandroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 16

    .line 454
    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p5

    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    .line 455
    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v4

    .line 457
    :goto_0
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 458
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 459
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 460
    const/high16 v8, 0x41800000    # 16.0f

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    .line 461
    iget v10, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    add-int/2addr v10, v12

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v5, v9, v10, v9, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 464
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 465
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 467
    iget-object v10, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v10, v10, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v11, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v11, v11, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v12, 0x41b80000    # 23.0f

    invoke-static {v4, v10, v11, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 468
    if-eqz v1, :cond_1

    const/high16 v10, 0x41600000    # 14.0f

    goto :goto_1

    :cond_1
    const/high16 v10, 0x41400000    # 12.0f

    :goto_1
    invoke-static {v4, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    .line 469
    const/high16 v11, 0x41100000    # 9.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v4, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v9, v10, v12, v8, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 471
    const/4 v8, 0x2

    const/4 v10, 0x1

    if-eqz v1, :cond_2

    const/4 v12, 0x1

    goto :goto_2

    :cond_2
    const/4 v12, 0x2

    .line 472
    :goto_2
    new-instance v13, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v14, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v14, v14, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v13, v4, v12, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    .line 473
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41a00000    # 20.0f

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-direct {v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 474
    if-eqz v1, :cond_3

    const/high16 v11, 0x41100000    # 9.0f

    goto :goto_3

    :cond_3
    const/high16 v11, 0x41000000    # 8.0f

    :goto_3
    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 475
    invoke-virtual {v9, v13, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 478
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v12, :cond_4

    sget-object v12, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v13, p1

    invoke-virtual {v13, v12}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    goto :goto_4

    :cond_4
    move-object/from16 v13, p1

    move-object v12, v13

    :goto_4
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v12, :cond_5

    const/high16 v12, 0x41880000    # 17.0f

    goto :goto_5

    :cond_5
    if-eqz v1, :cond_6

    const/high16 v12, 0x41a00000    # 20.0f

    goto :goto_5

    :cond_6
    const/high16 v12, 0x41980000    # 19.0f

    :goto_5
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 480
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v12, :cond_7

    invoke-static {v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v12

    goto :goto_6

    :cond_7
    sget-object v12, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_6
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 481
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const v13, 0x3da3d70a    # 0.08f

    if-eqz v12, :cond_8

    const v12, 0x3da3d70a    # 0.08f

    goto :goto_7

    :cond_8
    const/4 v12, 0x0

    :goto_7
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 482
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 483
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 484
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 485
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 487
    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget-boolean v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v12, :cond_9

    .line 488
    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 491
    :cond_9
    const v11, 0x3f70a3d7    # 0.94f

    invoke-static {v9, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 492
    new-instance v11, Lcom/reactnativecommunity/webview/NMSettingsController$11;

    invoke-direct {v11, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$11;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Z)V

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 501
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42300000    # 44.0f

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v1, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 502
    invoke-virtual {v5, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 505
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    const/4 v9, 0x4

    const/high16 v12, 0x41b00000    # 22.0f

    const/16 v15, 0x11

    const v13, 0x3f6147ae    # 0.88f

    if-eq v2, v10, :cond_e

    if-ne v2, v9, :cond_a

    goto :goto_b

    .line 532
    :cond_a
    const/4 v6, 0x3

    if-eq v2, v8, :cond_c

    if-ne v2, v6, :cond_b

    goto :goto_9

    :cond_b
    :goto_8
    goto/16 :goto_e

    .line 533
    :cond_c
    :goto_9
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 534
    invoke-static {v7, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 535
    iget-object v8, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v8, v8, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v9, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v9, v9, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v4, v8, v9, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 536
    if-ne v2, v6, :cond_d

    .line 537
    const/4 v1, 0x6

    goto :goto_a

    .line 538
    :cond_d
    const/4 v1, 0x5

    .line 539
    :goto_a
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v2, v4, v1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 540
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v1, v6, v8, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 539
    invoke-virtual {v7, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    invoke-virtual {v7, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 542
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_e

    .line 509
    :cond_e
    :goto_b
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 510
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 511
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 512
    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillFill:I

    iget-object v7, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v7, v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    invoke-static {v4, v6, v7, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 514
    if-ne v2, v10, :cond_f

    .line 515
    goto :goto_c

    .line 516
    :cond_f
    const/4 v9, 0x7

    .line 517
    :goto_c
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 518
    invoke-static {v6, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 519
    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v12, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v12, v12, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-direct {v7, v4, v9, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 520
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v9, v12, v1, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 519
    invoke-virtual {v6, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    if-ne v2, v10, :cond_10

    move-object/from16 v1, p4

    goto :goto_d

    :cond_10
    move-object/from16 v1, p6

    :goto_d
    invoke-virtual {v6, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 522
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42380000    # 46.0f

    invoke-static {v4, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v1, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 524
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 525
    invoke-static {v1, v13}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 526
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    const/4 v7, 0x5

    invoke-direct {v2, v4, v7, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 527
    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v4, v14}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v6, v7, v9, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 526
    invoke-virtual {v1, v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 529
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42280000    # 42.0f

    invoke-static {v4, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v2, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v4, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_8

    .line 545
    :goto_e
    return-object v5
.end method

.method public closeAll()V
    .locals 4

    .line 346
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isShowing:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto :goto_0

    .line 347
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->isAnimatingClose:Z

    .line 348
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 350
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 351
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    .line 352
    if-gtz v1, :cond_1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 354
    :cond_1
    const-string v0, "try{window.__NM_SETTINGS_OPEN__=false;window.__NM_SETTINGS_SUBPAGE_OPEN__=false;if(window.__NM_SYNC_DOCK__)window.__NM_SYNC_DOCK__(window.__NM_LAST_ROUTE_IDX__||0);}catch(e){}"

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsStore;->pushJsToWebView(Ljava/lang/String;)V

    .line 356
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    const/4 v2, 0x2

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->setLayerType(ILandroid/graphics/Paint;)V

    .line 357
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-float v1, v1

    .line 358
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 359
    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 360
    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 361
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$10;

    invoke-direct {v1, p0}, Lcom/reactnativecommunity/webview/NMSettingsController$10;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 362
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 368
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 369
    return-void

    .line 346
    :cond_2
    :goto_0
    return-void
.end method

.method public createGroupCard(Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/LinearLayout;
    .locals 4

    .line 550
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 551
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 552
    :goto_0
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 553
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 554
    iget v2, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardFill:I

    iget p1, p1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->cardStroke:I

    const/high16 v3, 0x41b00000    # 22.0f

    invoke-static {v0, v2, p1, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 555
    return-object v1
.end method

.method public createIconRow(IIILjava/lang/String;Ljava/lang/String;ZLcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;Landroid/view/View$OnClickListener;)Landroid/widget/LinearLayout;
    .locals 18

    .line 576
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/Activity;

    .line 577
    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 579
    :goto_0
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 580
    const v8, 0x3f79999a    # 0.975f

    invoke-static {v7, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 581
    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    .line 582
    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 583
    const/16 v10, 0x10

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 584
    const/high16 v10, 0x41800000    # 16.0f

    invoke-static {v6, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    .line 585
    const/high16 v12, 0x41600000    # 14.0f

    invoke-static {v6, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v13

    .line 586
    invoke-virtual {v7, v11, v13, v11, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 588
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 589
    iget-boolean v13, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    const/16 v14, 0x11

    const/4 v15, -0x1

    const/high16 v10, 0x41400000    # 12.0f

    const/high16 v9, 0x41900000    # 18.0f

    if-eqz v13, :cond_1

    .line 590
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 591
    invoke-virtual {v13, v8}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 592
    const v16, 0xffffff

    and-int v16, v2, v16

    const/high16 v17, 0x4d000000    # 1.3421773E8f

    or-int v12, v16, v17

    invoke-virtual {v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 593
    const v12, 0x3f99999a    # 1.2f

    invoke-static {v6, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    const/4 v8, 0x2

    invoke-static {v8, v12}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-virtual {v13, v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 594
    invoke-virtual {v11, v13}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 595
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    invoke-direct {v2, v6, v1, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 596
    invoke-static {v6, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v6, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v1, v8, v12, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 595
    invoke-virtual {v11, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    goto :goto_1

    .line 598
    :cond_1
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v12, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    filled-new-array/range {p2 .. p3}, [I

    move-result-object v2

    invoke-direct {v8, v12, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 600
    invoke-static {v6, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 601
    const v2, 0x3f4ccccd    # 0.8f

    invoke-static {v6, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v12, 0x1

    invoke-static {v12, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v12, 0x33ffffff

    invoke-virtual {v8, v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 602
    invoke-virtual {v11, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 603
    new-instance v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    invoke-direct {v2, v6, v1, v15}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 604
    const/high16 v8, 0x41980000    # 19.0f

    invoke-static {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v1, v12, v8, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 603
    invoke-virtual {v11, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 606
    :goto_1
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-static {v6, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {v6, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 610
    iget-boolean v2, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v2, :cond_2

    const v2, 0x1fffffff

    goto :goto_2

    :cond_2
    iget v2, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dividerColor:I

    :goto_2
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 611
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, 0x1

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    const/high16 v12, 0x41d00000    # 26.0f

    invoke-static {v6, v12}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-direct {v2, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 612
    invoke-static {v6, v10}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v6, v11}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v2, v10, v12, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 613
    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 615
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 616
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 618
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 619
    iget-boolean v10, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v10, :cond_3

    sget-object v10, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v11, p4

    invoke-virtual {v11, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_3
    move-object/from16 v11, p4

    move-object v10, v11

    :goto_3
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 620
    iget-boolean v10, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v10, :cond_4

    const/high16 v10, 0x41700000    # 15.0f

    goto :goto_4

    :cond_4
    const/high16 v10, 0x41800000    # 16.0f

    :goto_4
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 621
    iget-boolean v10, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v10, :cond_5

    invoke-static {v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->getNothingTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v10

    goto :goto_5

    :cond_5
    sget-object v10, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_5
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 622
    iget-boolean v10, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz v10, :cond_6

    const v10, 0x3d4ccccd    # 0.05f

    goto :goto_6

    :cond_6
    const/4 v10, 0x0

    :goto_6
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 623
    iget v10, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 624
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 626
    if-eqz v3, :cond_7

    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 627
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 628
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 629
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 630
    iget v3, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 631
    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {v6, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v3, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 632
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_7

    .line 626
    :cond_7
    const/4 v10, 0x0

    .line 635
    :goto_7
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    if-eqz p6, :cond_8

    .line 638
    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;

    const/4 v2, 0x3

    iget v3, v4, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textMuted:I

    invoke-direct {v1, v6, v2, v3}, Lcom/reactnativecommunity/webview/NMSettingsWidgets$VectorIconView;-><init>(Landroid/content/Context;II)V

    .line 639
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v6, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v6, v9}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    :cond_8
    if-eqz v5, :cond_9

    .line 643
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 645
    :cond_9
    return-object v7
.end method

.method public createSectionHeader(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/widget/TextView;
    .locals 4

    .line 560
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 561
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 562
    :goto_0
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 563
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 564
    const/high16 p1, 0x41400000    # 12.0f

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    .line 565
    iget-boolean p1, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p1, :cond_1

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_1
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 566
    iget-boolean p1, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->isNothing:Z

    if-eqz p1, :cond_2

    const p1, 0x3db851ec    # 0.09f

    goto :goto_2

    :cond_2
    const p1, 0x3da3d70a    # 0.08f

    :goto_2
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 567
    iget p1, p2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textSecondary:I

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 568
    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v2, 0x41900000    # 18.0f

    invoke-static {v0, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, p1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v1, p2, v2, v3, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 569
    return-object v1
.end method

.method public popPage()V
    .locals 9

    .line 279
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 280
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_7

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 285
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 286
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 287
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 289
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v1

    .line 290
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 291
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 292
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/Activity;

    .line 293
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    .line 294
    if-gtz v5, :cond_1

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 295
    :cond_1
    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v6

    iget v6, v6, Landroid/util/DisplayMetrics;->heightPixels:I

    goto :goto_0

    :cond_2
    const/16 v6, 0x960

    .line 297
    :goto_0
    const/4 v7, 0x0

    if-eqz v4, :cond_5

    const-string v8, "advanced"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "sys_intensity"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    .line 298
    const-string v8, "app_hub"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "library"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3

    const-string v8, "downloads"

    invoke-virtual {v8, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 299
    :cond_3
    invoke-direct {p0, v4, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 300
    iget-object v8, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v4, v5, v6, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 301
    neg-int v4, v5

    int-to-float v4, v4

    const v6, 0x3e75c28f    # 0.24f

    mul-float v4, v4, v6

    invoke-virtual {v1, v4}, Landroid/view/View;->setTranslationX(F)V

    .line 302
    const v4, 0x3f2e147b    # 0.68f

    invoke-virtual {v1, v4}, Landroid/view/View;->setAlpha(F)V

    .line 303
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4, v3}, Landroid/widget/FrameLayout;->indexOfChild(Landroid/view/View;)I

    move-result v4

    .line 304
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 305
    if-ltz v4, :cond_4

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    goto :goto_1

    .line 306
    :cond_4
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v1, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;I)V

    .line 307
    :goto_1
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 308
    move-object v3, v1

    .line 310
    :cond_5
    nop

    .line 311
    invoke-virtual {v3, v7}, Landroid/view/View;->setVisibility(I)V

    .line 312
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    .line 313
    if-eqz v0, :cond_6

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 315
    :cond_6
    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-virtual {v3, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 316
    invoke-virtual {v3}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 317
    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 318
    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v4, v6}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 319
    const-wide/16 v6, 0x140

    invoke-virtual {v4, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    sget-object v8, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 320
    invoke-virtual {v4, v8}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v8, Lcom/reactnativecommunity/webview/NMSettingsController$8;

    invoke-direct {v8, p0, v3}, Lcom/reactnativecommunity/webview/NMSettingsController$8;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 321
    invoke-virtual {v4, v8}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    .line 327
    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 329
    invoke-virtual {v2, v0, v1}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 330
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    int-to-float v1, v5

    .line 331
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 332
    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    sget-object v1, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 333
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/reactnativecommunity/webview/NMSettingsController$9;

    invoke-direct {v1, p0, v2}, Lcom/reactnativecommunity/webview/NMSettingsController$9;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 334
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 341
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 342
    return-void

    .line 281
    :cond_7
    :goto_2
    invoke-virtual {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->closeAll()V

    .line 282
    return-void
.end method

.method public pushPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 8

    .line 223
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 224
    if-eqz v0, :cond_5

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    if-eqz v1, :cond_5

    if-nez p2, :cond_0

    goto/16 :goto_1

    .line 225
    :cond_0
    invoke-direct {p0}, Lcom/reactnativecommunity/webview/NMSettingsController;->hideDropdown()V

    .line 227
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 228
    :goto_0
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 229
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 232
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    .line 233
    if-gtz v3, :cond_2

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 234
    :cond_2
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 236
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v3, v4, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 237
    int-to-float v0, v3

    invoke-virtual {p2, v0}, Landroid/view/View;->setTranslationX(F)V

    .line 238
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 239
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 242
    const/4 v0, 0x2

    invoke-virtual {p2, v0, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 243
    invoke-virtual {p2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 244
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 245
    const-wide/16 v5, 0x140

    invoke-virtual {v4, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    sget-object v7, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 246
    invoke-virtual {v4, v7}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    new-instance v7, Lcom/reactnativecommunity/webview/NMSettingsController$6;

    invoke-direct {v7, p0, p2}, Lcom/reactnativecommunity/webview/NMSettingsController$6;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 247
    invoke-virtual {v4, v7}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v4

    .line 253
    invoke-virtual {v4}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 254
    const-string v4, "si_liquid"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    .line 255
    const/16 p1, 0x3c

    invoke-static {p2, p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->triggerBodyStagger(Landroid/view/View;I)V

    .line 258
    :cond_3
    if-eqz v1, :cond_4

    .line 259
    neg-int p1, v3

    int-to-float p1, p1

    const p2, 0x3e75c28f    # 0.24f

    mul-float p1, p1, p2

    .line 260
    invoke-virtual {v1, v0, v2}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    .line 261
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    .line 262
    invoke-virtual {p2, p1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 263
    const p2, 0x3f2e147b    # 0.68f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 264
    invoke-virtual {p1, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    sget-object p2, Lcom/reactnativecommunity/webview/NMSettingsController;->NAV_EASE:Landroid/view/animation/Interpolator;

    .line 265
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lcom/reactnativecommunity/webview/NMSettingsController$7;

    invoke-direct {p2, p0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController$7;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/view/View;)V

    .line 266
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 273
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 275
    :cond_4
    return-void

    .line 224
    :cond_5
    :goto_1
    return-void
.end method

.method public refreshAllTheme()V
    .locals 9

    .line 389
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activityRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    .line 390
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    if-nez v1, :cond_0

    goto/16 :goto_1

    .line 391
    :cond_0
    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->uiState:Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->resolvePalette(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;)Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    move-result-object v1

    iput-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    .line 392
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 393
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 394
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->rootOverlay:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v1, v2, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 397
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 398
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 399
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 400
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 401
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->clear()V

    .line 402
    const/4 v4, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_2

    .line 403
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 404
    invoke-direct {p0, v0, v5}, Lcom/reactnativecommunity/webview/NMSettingsController;->rebuildPageById(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    .line 405
    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-static {v0, v1, v2, v7}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->createBackdropDrawable(Landroid/content/Context;IILcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 406
    iget-object v7, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageIds:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 407
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageViews:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 408
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->onPageResumeHooks:Ljava/util/List;

    const/4 v7, 0x0

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    iget-object v5, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pageContainer:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 411
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ge v4, v5, :cond_1

    .line 412
    neg-int v5, v1

    int-to-float v5, v5

    const v7, 0x3e75c28f    # 0.24f

    mul-float v5, v5, v7

    invoke-virtual {v6, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 413
    const v5, 0x3f2e147b    # 0.68f

    invoke-virtual {v6, v5}, Landroid/view/View;->setAlpha(F)V

    .line 414
    const/4 v5, 0x4

    invoke-virtual {v6, v5}, Landroid/view/View;->setVisibility(I)V

    .line 402
    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 417
    :cond_2
    return-void

    .line 390
    :cond_3
    :goto_1
    return-void
.end method

.method public showDropdown(Landroid/view/View;[Ljava/lang/String;[Ljava/lang/Runnable;)V
    .locals 9

    .line 665
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    array-length p1, p2

    if-nez p1, :cond_0

    goto/16 :goto_1

    .line 666
    :cond_0
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 667
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 669
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 670
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 671
    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->dropdownFill:I

    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v3, v3, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->pillStroke:I

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {p1, v2, v3, v4}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->makeGlassShape(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 672
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 673
    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 674
    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {p1, v2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 676
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p2

    const/high16 v5, 0x41800000    # 16.0f

    if-ge v3, v4, :cond_2

    .line 677
    nop

    .line 678
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 679
    const v6, 0x3f75c28f    # 0.96f

    invoke-static {v4, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->attachPressAnim(Landroid/view/View;F)V

    .line 680
    aget-object v6, p2, v3

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 681
    iget-object v6, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    iget v6, v6, Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;->textPrimary:I

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 682
    const/high16 v6, 0x41680000    # 14.5f

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 683
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 684
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41300000    # 11.0f

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-static {p1, v8}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p1, v6}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 685
    new-instance v5, Lcom/reactnativecommunity/webview/NMSettingsController$12;

    invoke-direct {v5, p0, p3, v3}, Lcom/reactnativecommunity/webview/NMSettingsController$12;-><init>(Lcom/reactnativecommunity/webview/NMSettingsController;[Ljava/lang/Runnable;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 692
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 693
    array-length v4, p2

    sub-int/2addr v4, v1

    if-ge v3, v4, :cond_1

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->pal:Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;

    invoke-virtual {p0, v0, v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->addDivider(Landroid/widget/LinearLayout;Lcom/reactnativecommunity/webview/NMSettingsWidgets$ThemePalette;)V

    .line 676
    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 696
    :cond_2
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const p3, 0x800035

    const/4 v1, -0x2

    invoke-direct {p2, v1, v1, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 697
    iget p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->topInsetPx:I

    const/high16 v1, 0x42780000    # 62.0f

    invoke-static {p1, v1}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr p3, v1

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 698
    invoke-static {p1, v5}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 699
    iget-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p3, v0, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 700
    iget-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->dropdownOverlay:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 701
    iput-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController;->activeDropdownBox:Landroid/widget/LinearLayout;

    .line 702
    const/high16 p2, 0x43340000    # 180.0f

    invoke-static {p1, p2}, Lcom/reactnativecommunity/webview/NMSettingsWidgets;->dpf(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setPivotX(F)V

    .line 703
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setPivotY(F)V

    .line 704
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 705
    const p1, 0x3f6147ae    # 0.88f

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 706
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 707
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0xdc

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const p3, 0x3f8ccccd    # 1.1f

    invoke-direct {p2, p3}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 708
    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 709
    return-void

    .line 665
    :cond_3
    :goto_1
    return-void
.end method
