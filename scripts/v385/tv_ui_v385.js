
// ==========================================
// 13. TRUE 10-FOOT TV UI + NOTHING TV UI + REMOTE ENGINE (v3.8.5 Beta 1)
// Shared by Android TV (API 21+) and Windows Desktop (x64 & ARM64)
// Zero-blur compositor-safe surfaces for smooth 60fps TV boxes & desktops
// ==========================================
(function initNetMirrorTV10Foot() {
  if (window.__NM_TV_10FT_INIT__) return;
  window.__NM_TV_10FT_INIT__ = true;
  window.__NM_IS_TV__ = true;

  var TV_GRID_SVG = 'data:image/svg+xml,' + encodeURIComponent(
    '<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64" viewBox="0 0 64 64">' +
    '<path d="M0 0.5H64M0.5 0V64" stroke="rgba(255,255,255,0.045)" fill="none"/>' +
    '<path d="M0 3.5V0M0 0H3.5M64 3.5V0M64 0H60.5M0 60.5V64M0 64H3.5M64 60.5V64M64 64H60.5" stroke="rgba(255,255,255,0.12)" stroke-width="1" fill="none"/>' +
    '</svg>'
  );

  var SVG_HOME = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 10.5L12 3l9 7.5"/><path d="M5 9.5V20h14V9.5"/></svg>';
