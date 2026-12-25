.class Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;
.super Ljava/lang/Object;
.source "NMUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMUpdateManager$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

.field final synthetic val$cur:J

.field final synthetic val$total:J


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMUpdateManager$7;JJ)V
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

    .line 713
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iput-wide p2, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$total:J

    iput-wide p4, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$cur:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 10

    .line 716
    iget-wide v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$total:J

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const-wide/high16 v5, 0x4130000000000000L    # 1048576.0

    const/4 v7, 0x1

    cmp-long v8, v0, v2

    if-lez v8, :cond_0

    .line 717
    iget-wide v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$cur:J

    const-wide/16 v2, 0x64

    mul-long v0, v0, v2

    iget-wide v8, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$total:J

    div-long/2addr v0, v8

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v1, v0

    .line 718
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$7;->val$progBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v4}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 719
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$7;->val$progBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 720
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$7;->val$progText:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-wide v8, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$cur:J

    long-to-double v8, v8

    div-double/2addr v8, v5

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    iget-wide v8, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$total:J

    long-to-double v8, v8

    div-double/2addr v8, v5

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const/4 v6, 0x3

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v1, v6, v4

    aput-object v3, v6, v7

    const/4 v1, 0x2

    aput-object v5, v6, v1

    const-string v1, "Downloading... %d%% (%.1f / %.1f MB)"

    invoke-static {v2, v1, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 721
    goto :goto_0

    .line 722
    :cond_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$7;->val$progBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v7}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 723
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->this$0:Lcom/reactnativecommunity/webview/NMUpdateManager$7;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMUpdateManager$7;->val$progText:Landroid/widget/TextView;

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v2, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$7$1;->val$cur:J

    long-to-double v2, v2

    div-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    new-array v3, v7, [Ljava/lang/Object;

    aput-object v2, v3, v4

    const-string v2, "Downloading... %.1f MB"

    invoke-static {v1, v2, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 725
    :goto_0
    return-void
.end method
