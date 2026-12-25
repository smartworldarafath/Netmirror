.class Lcom/reactnativecommunity/webview/NMSettingsController$2;
.super Ljava/lang/Object;
.source "NMSettingsController.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMSettingsController;->handleBackIfOpen()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 111
    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$000()Lcom/reactnativecommunity/webview/NMSettingsController;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$000()Lcom/reactnativecommunity/webview/NMSettingsController;

    move-result-object v0

    invoke-static {v0}, Lcom/reactnativecommunity/webview/NMSettingsController;->access$500(Lcom/reactnativecommunity/webview/NMSettingsController;)V

    .line 112
    :cond_0
    return-void
.end method
