.class Lcom/reactnativecommunity/webview/NMSettingsController$54;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->buildLiquidGlassPage(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

.field final synthetic val$vBend:Landroid/widget/TextView;

.field final synthetic val$vDepth:Landroid/widget/TextView;

.field final synthetic val$vDisp:Landroid/widget/TextView;

.field final synthetic val$vFrost:Landroid/widget/TextView;

.field final synthetic val$vSize:Landroid/widget/TextView;

.field final synthetic val$vZoom:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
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
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1648
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vSize:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vDepth:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vBend:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vDisp:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vZoom:Landroid/widget/TextView;

    iput-object p7, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vFrost:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 1650
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vSize:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v1

    iget v1, v1, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgSize:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1651
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vDepth:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v2

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDepth:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object v2, v4, v5

    const-string v2, "%.2f"

    invoke-static {v1, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1652
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vBend:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v4

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgBend:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v5

    invoke-static {v1, v2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1653
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vDisp:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v4

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgDisp:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v5

    invoke-static {v1, v2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1654
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vZoom:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v4}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v4

    iget v4, v4, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgZoom:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v4, v6, v5

    invoke-static {v1, v2, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1655
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->val$vFrost:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$54;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    invoke-static {v2}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$1600(Lcom/reactnativecommunity/webview/NMSettingsController;)Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;

    move-result-object v2

    iget v2, v2, Lcom/reactnativecommunity/webview/NMSettingsStore$UiState;->lgFrost:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v5

    const-string v2, "%.1f"

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1656
    return-void
.end method
