.class Lcom/reactnativecommunity/webview/NMUpdateManager$2;
.super Ljava/lang/Object;
.source "NMUpdateManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMUpdateManager;->checkNowAndPrompt(Landroid/app/Activity;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$showLatestToast:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 121
    iput-object p1, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$showLatestToast:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 13

    .line 125
    :try_start_0
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->fetchLatestReleaseJsonInternal(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 126
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 127
    :goto_0
    const-string v0, "ok"

    const-string v2, ""

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    :try_start_1
    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_2

    .line 128
    :cond_1
    iget-object v4, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v4}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const-string v5, "nm_update_prefs"

    .line 129
    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "last_release_json"

    .line 130
    invoke-interface {v4, v5, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 131
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    .line 132
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 135
    :cond_2
    if-eqz v1, :cond_7

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    .line 141
    :cond_3
    const-string v0, "tag_name"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 142
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->getInstalledVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 143
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {v5, v4}, Lcom/reactnativecommunity/webview/NMUpdateManager;->compareSemver(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-gtz v0, :cond_4

    goto :goto_1

    .line 149
    :cond_4
    const-string v0, "name"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "NetMirror "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 150
    const-string v0, "body"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 151
    invoke-static {v1, v5}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$000(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 152
    invoke-static {v1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$100(Lorg/json/JSONObject;)J

    move-result-wide v9

    .line 154
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v4, v5, v6, v7}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$200(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    iget-object v3, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$300(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JZZ)V

    .line 160
    goto :goto_3

    .line 144
    :cond_5
    :goto_1
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$showLatestToast:Z

    if-eqz v0, :cond_6

    .line 145
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "You\'re on the latest version (v"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$400(Landroid/app/Activity;Ljava/lang/String;)V

    .line 147
    :cond_6
    return-void

    .line 136
    :cond_7
    :goto_2
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$showLatestToast:Z

    if-eqz v0, :cond_8

    .line 137
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    const-string v1, "Unable to reach GitHub right now"

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$400(Landroid/app/Activity;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 139
    :cond_8
    return-void

    .line 156
    :catchall_0
    move-exception v0

    .line 157
    iget-boolean v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$showLatestToast:Z

    if-eqz v0, :cond_9

    .line 158
    iget-object v0, p0, Lcom/reactnativecommunity/webview/NMUpdateManager$2;->val$activity:Landroid/app/Activity;

    const-string v1, "Update check failed"

    invoke-static {v0, v1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->access$400(Landroid/app/Activity;Ljava/lang/String;)V

    .line 161
    :cond_9
    :goto_3
    return-void
.end method
