.class Lcom/reactnativecommunity/webview/NMSettingsController$83;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->buildBetaPage(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

.field final synthetic val$betaInfo:Landroid/widget/TextView;

.field final synthetic val$cExp:Landroid/widget/LinearLayout;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$hExp:Landroid/widget/TextView;

.field final synthetic val$sub:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2408
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$sub:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$hExp:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$cExp:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$betaInfo:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .locals 4

    .line 2411
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    iput-boolean p1, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->betaEnabled:Z

    .line 2412
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$sub:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    const-string v1, "On \u2014 Experimental features unlocked"

    goto :goto_0

    :cond_0
    const-string v1, "Off \u2014 Enable to access upcoming beta features"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2413
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$hExp:Landroid/widget/TextView;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2414
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$cExp:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    const/16 v3, 0x8

    :goto_2
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2415
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$betaInfo:Landroid/widget/TextView;

    if-eqz p1, :cond_3

    goto :goto_3

    :cond_3
    const/16 v1, 0x8

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2416
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$83;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->save(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;Z)V

    .line 2417
    return-void
.end method
