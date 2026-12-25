.class Lcom/reactnativecommunity/webview/NMSettingsController$72;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSwitch$OnToggleListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->buildFeedbackReportPage(Landroid/content/Context;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$logSub:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMSettingsController;Landroid/widget/TextView;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 2026
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$72;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$72;->val$logSub:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController$72;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onToggle(Z)V
    .locals 2

    .line 2029
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$72;->val$logSub:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    .line 2030
    const-string p1, "Beta mode \u2014 Log attachment is currently inactive"

    goto :goto_0

    .line 2031
    :cond_0
    const-string p1, "Off \u2022 Currently in Beta mode \u2014 log collection is inactive"

    .line 2029
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2032
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$72;->val$ctx:Landroid/content/Context;

    const-string v0, "Diagnostic Log is in Beta mode and is not active yet."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2033
    return-void
.end method
