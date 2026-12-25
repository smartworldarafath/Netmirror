.class Lcom/reactnativecommunity/webview/NMSettingsController$70;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Lcom/reactnativecommunity/webview/NMSettingsWidgets$GlassSegmentedTabs$OnTabSelectListener;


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

.field final synthetic val$descInput:Landroid/widget/EditText;

.field final synthetic val$selectedCat:[I

.field final synthetic val$titleInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMSettingsController;[ILandroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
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

    .line 1957
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$selectedCat:[I

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$titleInput:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$descInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSelect(I)V
    .locals 2

    .line 1960
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$selectedCat:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 1961
    if-nez p1, :cond_0

    .line 1962
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$titleInput:Landroid/widget/EditText;

    const-string v0, "e.g. Describe the bug briefly"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1963
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$descInput:Landroid/widget/EditText;

    const-string v0, "Steps to reproduce, what happened, and what you expected..."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1964
    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 1965
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$titleInput:Landroid/widget/EditText;

    const-string v0, "e.g. Thoughts on NetMirror UI or playback"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1966
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$descInput:Landroid/widget/EditText;

    const-string v0, "Share your feedback or suggestions to help improve the app..."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1968
    :cond_1
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$titleInput:Landroid/widget/EditText;

    const-string v0, "e.g. Add support for a new feature"

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1969
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$70;->val$descInput:Landroid/widget/EditText;

    const-string v0, "Explain the feature you would like and why it would be useful..."

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1971
    :goto_0
    return-void
.end method
