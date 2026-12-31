.class public final Lapp/netmirror/nmv2/MainActivity;
.super Ld1/s;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ld1/s;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 1
    invoke-super {p0, p1}, Ld1/s;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/reactnativecommunity/webview/UIEnhancer;->initCookies()V

    invoke-static {p0}, Lcom/reactnativecommunity/webview/UIEnhancer;->applyInitialRefreshRate(Landroid/app/Activity;)V

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Lcom/reactnativecommunity/webview/PlayerOrientationHelper;->isTablet(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/16 p1, 0xd

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    const/4 v0, 0x0

    .line 14
    # NM issue #12: legacy M0 immersive block removed; see nmApplySafeAreaInsets()
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 0x1e
    if-lt v0, v1, :nm_no_insets
    invoke-virtual {p0}, Lapp/netmirror/nmv2/MainActivity;->nmApplySafeAreaInsets()V
:nm_no_insets

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    const/16 v1, 0x200

    .line 22
    .line 23
    invoke-virtual {p1, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 24
    .line 25
    .line 26
    # NM issue #12: legacy M0 immersive block removed; see nmApplySafeAreaInsets()

    .line 66
    .line 67
    .line 68
    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDownloadManager;->checkLaunchOffline(Landroid/app/Activity;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/reactnativecommunity/webview/NMUpdateManager;->onAppCreate(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Ld1/s;->onNewIntent(Landroid/content/Intent;)V

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMUpdateManager;->onNewIntent(Landroid/app/Activity;Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->onAppPause(Landroid/app/Activity;)V

    invoke-super {p0}, Ld1/s;->onPause()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    invoke-super {p0}, Ld1/s;->onResume()V

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->onAppResume(Landroid/app/Activity;)V

    return-void
.end method

.method protected onStop()V
    .locals 0

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->onAppStop(Landroid/app/Activity;)V

    invoke-super {p0}, Ld1/s;->onStop()V

    return-void
.end method

.method protected onDestroy()V
    .locals 0

    invoke-super {p0}, Ld1/s;->onDestroy()V

    invoke-static {p0}, Lcom/reactnativecommunity/webview/NMDisplayController;->onAppDestroy(Landroid/app/Activity;)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/reactnativecommunity/webview/NMDisplayController;->onUserTouch(Landroid/app/Activity;Landroid/view/MotionEvent;)V

    invoke-super {p0, p1}, Ld1/s;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 2

    # NM issue #12: re-apply safe-area padding once the window is attached/focused
    invoke-super {p0, p1}, Ld1/s;->onWindowFocusChanged(Z)V

    if-eqz p1, :nm_no_focus_insets

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :nm_no_focus_insets

    invoke-virtual {p0}, Lapp/netmirror/nmv2/MainActivity;->nmApplySafeAreaInsets()V

:nm_no_focus_insets
    return-void
.end method

.method protected p0()Ld1/w;
    .locals 7

    .line 1
    new-instance v6, Lcom/facebook/react/defaults/b;

    .line 2
    .line 3
    invoke-virtual {p0}, Lapp/netmirror/nmv2/MainActivity;->q0()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v2

    .line 7
    const/4 v4, 0x4

    .line 8
    const/4 v5, 0x0

    .line 9
    const/4 v3, 0x0

    .line 10
    move-object v0, v6

    .line 11
    move-object v1, p0

    .line 12
    invoke-direct/range {v0 .. v5}, Lcom/facebook/react/defaults/b;-><init>(Ld1/s;Ljava/lang/String;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 13
    .line 14
    .line 15
    return-object v6
.end method

.method protected q0()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "netmirror_beta"

    .line 2
    .line 3
    return-object v0
.end method

.method public setRequestedOrientation(I)V
    .locals 1

    invoke-static {p0}, Lcom/reactnativecommunity/webview/PlayerOrientationHelper;->isTablet(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/reactnativecommunity/webview/PlayerOrientationHelper;->sPlayerActive:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    const/4 v0, 0x7

    if-eq p1, v0, :cond_0

    const/16 v0, 0x9

    if-eq p1, v0, :cond_0

    const/16 v0, 0xc

    if-eq p1, v0, :cond_0

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1

    :cond_0
    const/16 p1, 0xd

    :cond_1
    invoke-super {p0, p1}, Ld1/s;->setRequestedOrientation(I)V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->isOpen()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/reactnativecommunity/webview/NMSettingsController;->handleBackIfOpen()Z

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Ld1/s;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    :cond_1
    :goto_0
    return v1
.end method


.method public nmApplySafeAreaInsets()V
    .locals 4

    # NM issue #12: on edge-to-edge (Android 15+) the WebView draws behind the
    # status bar; pad the content view with the top system inset instead.
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v0

    if-eqz v0, :nm_done

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;
    move-result-object v0

    if-eqz v0, :nm_done

    const v1, 0x1020002

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0

    if-eqz v0, :nm_done

    invoke-virtual {v0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v1

    if-eqz v1, :nm_done

    invoke-virtual {v1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I
    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/View;->setPadding(IIII)V

:nm_done
    return-void
.end method
