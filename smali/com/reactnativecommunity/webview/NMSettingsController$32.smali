.class Lcom/reactnativecommunity/webview/NMSettingsController$32;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppearancePage(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

.field final synthetic val$ctx:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1086
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .locals 2

    .line 1089
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    iput-boolean p1, v0, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->amoled:Z

    .line 1090
    if-eqz p1, :cond_0

    .line 1091
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object p1

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->followSystem:Z

    .line 1092
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object p1

    const-string v0, "dark"

    iput-object v0, p1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->theme:Ljava/lang/String;

    .line 1094
    :cond_0
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Lcom/reactnativecommunity/webview/NMSettingsStore;->save(Landroid/content/Context;Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;Z)V

    .line 1095
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$32;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-virtual {p1}, Lcom/reactnativecommunity/webview/NMSettingsController;->refreshAllTheme()V

    .line 1096
    return-void
.end method
