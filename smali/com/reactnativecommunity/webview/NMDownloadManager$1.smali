.class Lcom/reactnativecommunity/webview/NMDownloadManager$1;
.super Landroid/net/ConnectivityManager$NetworkCallback;
.source "NMDownloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/reactnativecommunity/webview/NMDownloadManager;->registerNetworkCallbackOnce()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 122
    invoke-direct {p0}, Landroid/net/ConnectivityManager$NetworkCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAvailable(Landroid/net/Network;)V
    .locals 0

    .line 125
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->enforceNetworkPolicyAll()V

    .line 126
    return-void
.end method

.method public onCapabilitiesChanged(Landroid/net/Network;Landroid/net/NetworkCapabilities;)V
    .locals 0

    .line 130
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->enforceNetworkPolicyAll()V

    .line 131
    return-void
.end method

.method public onLost(Landroid/net/Network;)V
    .locals 0

    .line 135
    invoke-static {}, Lcom/reactnativecommunity/webview/NMDownloadManager;->enforceNetworkPolicyAll()V

    .line 136
    return-void
.end method
