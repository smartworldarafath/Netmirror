.class Lcom/reactnativecommunity/webview/NMDownloadManager$5;
.super Ljava/lang/Object;
.source "NMDownloadManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDownloadManager;->runJob(Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anyFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

.field final synthetic val$atomicDoneSegs:Ljava/util/concurrent/atomic/AtomicInteger;

.field final synthetic val$atomicTotalBytes:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic val$atomicWinBytes:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic val$atomicWinStart:Ljava/util/concurrent/atomic/AtomicLong;

.field final synthetic val$cookies:Ljava/lang/String;

.field final synthetic val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

.field final synthetic val$failReason:[Ljava/lang/String;

.field final synthetic val$lastDiskFlush:[J

.field final synthetic val$latch:Ljava/util/concurrent/CountDownLatch;

.field final synthetic val$meta:Lorg/json/JSONObject;

.field final synthetic val$queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field final synthetic val$referer:Ljava/lang/String;

.field final synthetic val$totalSegs:I

.field final synthetic val$ua:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/util/concurrent/ConcurrentLinkedQueue;ILjava/util/concurrent/atomic/AtomicInteger;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[J[Ljava/lang/String;Ljava/util/concurrent/CountDownLatch;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 873
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iput-object p2, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$anyFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p3, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    iput p4, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$totalSegs:I

    iput-object p5, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicDoneSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-object p6, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$meta:Lorg/json/JSONObject;

    iput-object p7, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicTotalBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p8, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ua:Ljava/lang/String;

    iput-object p9, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$cookies:Ljava/lang/String;

    iput-object p10, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$referer:Ljava/lang/String;

    iput-object p11, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicWinBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p12, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicWinStart:Ljava/util/concurrent/atomic/AtomicLong;

    iput-object p13, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$lastDiskFlush:[J

    iput-object p14, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$failReason:[Ljava/lang/String;

    iput-object p15, p0, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 21

    .line 877
    move-object/from16 v1, p0

    :goto_0
    :try_start_0
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$anyFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_6

    .line 878
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$queue:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;

    .line 879
    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 880
    :cond_0
    iget v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$totalSegs:I

    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicDoneSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v3

    sub-int/2addr v2, v3

    .line 881
    const/16 v3, 0xe

    if-gt v2, v3, :cond_1

    const/16 v20, 0x1

    goto :goto_1

    :cond_1
    const/16 v20, 0x0

    .line 882
    :goto_1
    iget-object v6, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->url:Ljava/lang/String;

    iget-object v7, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->partFile:Ljava/io/File;

    iget-object v8, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->finalFile:Ljava/io/File;

    iget-object v9, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$meta:Lorg/json/JSONObject;

    iget-object v10, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicTotalBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v11, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicDoneSegs:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v12, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$totalSegs:I

    iget-object v13, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ua:Ljava/lang/String;

    iget-object v14, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$cookies:Ljava/lang/String;

    iget-object v15, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$referer:Ljava/lang/String;

    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicWinBytes:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v4, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$atomicWinStart:Ljava/util/concurrent/atomic/AtomicLong;

    iget-object v5, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$lastDiskFlush:[J

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v5

    invoke-static/range {v6 .. v20}, Lcom/reactnativecommunity/webview/NMDownloadManager;->access$700(Ljava/lang/String;Ljava/io/File;Ljava/io/File;Lorg/json/JSONObject;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicInteger;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;Ljava/util/concurrent/atomic/AtomicLong;Ljava/util/concurrent/atomic/AtomicLong;[JZ)Z

    move-result v2

    .line 888
    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iget-object v3, v3, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->paused:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$ctrl:Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;

    iget-object v3, v3, Lcom/reactnativecommunity/webview/NMDownloadManager$JobControl;->canceled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    .line 892
    :cond_2
    if-nez v2, :cond_4

    .line 893
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->partFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->partFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 894
    :cond_3
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$anyFailed:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 895
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$failReason:[Ljava/lang/String;

    const-string v2, "Network interrupted while streaming"

    aput-object v2, v0, v3

    goto :goto_3

    .line 899
    :cond_4
    goto/16 :goto_0

    .line 889
    :cond_5
    :goto_2
    iget-object v2, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->partFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v0, v0, Lcom/reactnativecommunity/webview/NMDownloadManager$SegTask;->partFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 901
    :cond_6
    :goto_3
    iget-object v0, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 902
    nop

    .line 903
    return-void

    .line 901
    :catchall_0
    move-exception v0

    iget-object v2, v1, Lcom/reactnativecommunity/webview/NMDownloadManager$5;->val$latch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v2}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 902
    throw v0
.end method
