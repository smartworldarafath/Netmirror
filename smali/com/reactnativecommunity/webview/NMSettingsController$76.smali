.class Lcom/reactnativecommunity/webview/NMSettingsController$76;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->buildAppUiPage(Landroid/content/Context;)Landroid/view/View;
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

    .line 2197
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$76;->this$0:Lcom/reactnativecommunity/webview/NMSettingsController;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMSettingsController$76;->val$ctx:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 2200
    iget-object p1, p0, Lcom/reactnativecommunity/webview/NMSettingsController$76;->val$ctx:Landroid/content/Context;

    const-string v0, "Material UI is currently under development."

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2201
    return-void
.end method
