.class Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;
.super Ljava/lang/Object;
.source "NMUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMUpdateManager$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMUpdateManager$6;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 629
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 632
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$downloading:[Z

    const/4 v1, 0x0

    aput-boolean v1, v0, v1

    .line 633
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$progBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 634
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$progText:Landroid/widget/TextView;

    const-string v1, "In-app download failed. Opening in browser..."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 635
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$updateBtn:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 636
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$updateBtn:Landroid/widget/Button;

    const-string v1, "Update"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 637
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$activity:Landroid/app/Activity;

    iget-object v1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$6$3;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$6;

    iget-object v1, v1, Lcom/reactnativecommunity/webview/NMUpdateManager$6;->val$apkUrl:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$900(Landroid/app/Activity;Ljava/lang/String;)V

    .line 638
    return-void
.end method
