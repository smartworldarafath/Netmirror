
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
  var SVG_SERIES = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="6" width="18" height="13" rx="2"/><path d="M8 3l4 3 4-3"/></svg>';
  var SVG_MOVIES = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="16" rx="2"/><path d="M3 10h18M8 4l2 6M14 4l2 6"/></svg>';
  var SVG_SETTINGS = '<svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="3"/><path d="M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 1 1-2.83 2.83l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 1 1-4 0v-.09a1.65 1.65 0 0 0-1-1.51 1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 1 1-2.83-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 1 1 0-4h.09a1.65 1.65 0 0 0 1.51-1 1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 1 1 2.83-2.83l.06.06a1.65 1.65 0 0 0 1.82.33h.01a1.65 1.65 0 0 0 1-1.51V3a2 2 0 1 1 4 0v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 1 1 2.83 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82v.01a1.65 1.65 0 0 0 1.51 1H21a2 2 0 1 1 0 4h-.09a1.65 1.65 0 0 0-1.51 1z"/></svg>';
  var SVG_SEARCH = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="7"/><path d="M20 20l-3.5-3.5"/></svg>';
  var SVG_PROFILE = '<svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="8" r="4"/><path d="M4 20c1.6-4 5-6 8-6s6.4 2 8 6"/></svg>';

  var tvStyle = document.createElement('style');
  tvStyle.id = 'nm-tv-10ft-style';
  tvStyle.textContent = [
    ':root {',
    '  --tv-overscan: clamp(28px, 3vw, 48px);',
    '  --tv-accent: #e50914;',
    '  --tv-nt-red: #e11d24;',
    '  --tv-focus-blue: #2e9bff;',
    '  --tv-dot-font: "NdotNM", "Ndot 55", ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;',
    '}',
    'html, body {',
    '  overscroll-behavior: none !important;',
    '  overflow-x: hidden !important;',
    '}',
    'html[data-nm-ui="default"] #nm-ui-backdrop, html:not([data-nm-ui]) #nm-ui-backdrop {',
    '  background-color: #0a0a0d !important;',
    '  background-image: radial-gradient(circle at 85% 0%, #2a060b 0%, transparent 52%), radial-gradient(circle at 12% 92%, rgba(138, 12, 22, 0.22) 0%, transparent 50%) !important;',
    '}',
    'html[data-nm-ui="nothing"] #nm-ui-backdrop {',
    '  background-color: #06080b !important;',
    '  background-image:',
    '    radial-gradient(circle at 82% 8%, rgba(225, 29, 36, 0.14) 0%, transparent 45%),',
    '    url("' + TV_GRID_SVG + '") !important;',
    '  background-size: 100% 100%, 64px 64px !important;',
    '}',
    'body.nm-tv-10ft {',
    '  background: transparent !important;',
    '  padding-top: 72px !important;',
    '  padding-bottom: 36px !important;',
    '}',

    /* ---- TOP HORIZONTAL TV NAV BAR (ZERO BLUR FOR 60FPS) ---- */
    '#nm-tv-topbar {',
    '  position: fixed;',
    '  top: 0; left: 0; right: 0;',
    '  height: 72px;',
    '  padding: 0 var(--tv-overscan);',
    '  display: flex;',
    '  align-items: center;',
    '  justify-content: space-between;',
    '  z-index: 9500;',
    '  background: linear-gradient(180deg, rgba(10, 10, 13, 0.94) 0%, rgba(10, 10, 13, 0.62) 70%, transparent 100%);',
    '  backdrop-filter: none !important;',
    '  -webkit-backdrop-filter: none !important;',
    '}',
    'html[data-nm-ui="nothing"] #nm-tv-topbar {',
    '  background: linear-gradient(180deg, rgba(6, 8, 11, 0.96) 0%, rgba(6, 8, 11, 0.64) 72%, transparent 100%);',
    '}',
    'body.nm-player-active #nm-tv-topbar,',
    'body.nm-modal-open #nm-tv-topbar,',
    'body.overflow3 #nm-tv-topbar {',
    '  opacity: 0; pointer-events: none; transform: translate3d(0, -100%, 0);',
    '  transition: opacity 180ms ease, transform 200ms ease;',
    '}',
    '#nm-tv-topbar .nm-tv-left { display: flex; align-items: center; gap: 10px; }',
    '#nm-tv-topbar .nm-tv-brand {',
    '  display: inline-flex; align-items: center; gap: 8px;',
    '  font-weight: 800; font-size: 20px; color: #ffffff; letter-spacing: 0.03em; margin-right: 18px;',
    '}',
    '#nm-tv-topbar .nm-tv-brand-n {',
    '  color: #e50914; font-size: 28px; font-weight: 900; line-height: 1;',
    '}',
    'html[data-nm-ui="nothing"] #nm-tv-topbar .nm-tv-brand {',
    '  font-family: var(--tv-dot-font); text-transform: uppercase; letter-spacing: 0.06em;',
    '}',
    'html[data-nm-ui="nothing"] #nm-tv-topbar .nm-tv-brand::after {',
    '  content: ""; width: 7px; height: 7px; border-radius: 50%; background: #e11d24; display: inline-block; margin-left: 3px;',
    '}',
    '#nm-tv-topbar .nm-tv-nav-btn {',
    '  height: 40px; padding: 0 18px; border-radius: 999px;',
    '  border: 1px solid transparent; background: transparent;',
    '  color: rgba(255, 255, 255, 0.78); font-size: 14.5px; font-weight: 600;',
    '  cursor: pointer; transition: transform 150ms ease, background-color 150ms ease, color 150ms ease;',
    '  display: inline-flex; align-items: center; gap: 8px;',
    '}',
    '#nm-tv-topbar .nm-tv-nav-btn.active {',
    '  background: #e50914; color: #ffffff; box-shadow: 0 0 18px rgba(229, 9, 20, 0.45);',
    '}',
    'html[data-nm-ui="nothing"] #nm-tv-topbar .nm-tv-nav-btn {',
    '  font-family: var(--tv-dot-font); text-transform: uppercase; letter-spacing: 0.06em; font-size: 13px;',
    '}',
    'html[data-nm-ui="nothing"] #nm-tv-topbar .nm-tv-nav-btn.active {',
    '  background: #ffffff; color: #06080b; box-shadow: 0 0 18px rgba(255, 255, 255, 0.25);',
    '}',
    '#nm-tv-topbar .nm-tv-right { display: flex; align-items: center; gap: 12px; }',
    '#nm-tv-topbar .nm-tv-icon-btn {',
    '  width: 40px; height: 40px; border-radius: 999px;',
    '  background: rgba(255, 255, 255, 0.09); border: 1px solid rgba(255, 255, 255, 0.16);',
    '  color: #ffffff; display: inline-flex; align-items: center; justify-content: center;',
    '  cursor: pointer;',
    '}',
    '#nm-tv-topbar .nm-tv-icon-btn.nm-tv-avatar {',
    '  background: #e50914; border-color: rgba(255, 255, 255, 0.24); border-radius: 10px;',
    '}',

    /* ---- HIDE MOBILE CHROME ON TV ---- */
    'body.nm-tv-10ft #nm-floating-dock,',
    'body.nm-tv-10ft .bottom-navigation-container,',
    'body.nm-tv-10ft .header,',
    'body.nm-tv-10ft #header {',
    '  display: none !important;',
    '  visibility: hidden !important;',
    '  pointer-events: none !important;',
    '}',

    /* ---- TRUE 10-FOOT WIDESCREEN HERO SPOTLIGHT ---- */
    'body.nm-tv-10ft .spotlight {',
    '  position: relative !important;',
    '  width: calc(100% - var(--tv-overscan) * 2) !important;',
    '  max-width: none !important;',
    '  height: clamp(320px, 46vh, 480px) !important;',
    '  margin: 4px var(--tv-overscan) 24px var(--tv-overscan) !important;',
    '  border-radius: 20px !important;',
    '  overflow: hidden !important;',
    '  border: 1px solid rgba(255, 255, 255, 0.10) !important;',
    '}',
    'body.nm-tv-10ft .spotlight img,',
    'body.nm-tv-10ft .spotlight .spotlight-img,',
    'body.nm-tv-10ft .spotlight .box-shadow-img {',
    '  width: 100% !important;',
    '  height: 100% !important;',
    '  object-fit: cover !important;',
    '  object-position: center 22% !important;',
    '  border-radius: 20px !important;',
    '  border: none !important;',
    '}',
    'body.nm-tv-10ft .spotlight::after {',
    '  content: "";',
    '  position: absolute;',
    '  inset: 0;',
    '  pointer-events: none;',
    '  background:',
    '    linear-gradient(90deg, rgba(10, 10, 13, 0.90) 0%, rgba(10, 10, 13, 0.48) 42%, transparent 72%),',
    '    linear-gradient(180deg, rgba(10, 10, 13, 0.25) 0%, transparent 40%, rgba(10, 10, 13, 0.94) 100%);',
    '  z-index: 1;',
    '}',
    'html[data-nm-ui="nothing"] body.nm-tv-10ft .spotlight::after {',
    '  background:',
    '    linear-gradient(90deg, rgba(6, 8, 11, 0.92) 0%, rgba(6, 8, 11, 0.50) 44%, transparent 74%),',
    '    linear-gradient(180deg, rgba(6, 8, 11, 0.28) 0%, transparent 38%, rgba(6, 8, 11, 0.96) 100%);',
    '}',
    'body.nm-tv-10ft .spotlight .spotlight-box,',
    'body.nm-tv-10ft .spotlight .spotlight-btn,',
    'body.nm-tv-10ft .spotlight .spotlight-info {',
    '  position: relative !important;',
    '  z-index: 2 !important;',
    '  max-width: 520px !important;',
    '  text-align: left !important;',
    '  justify-content: flex-start !important;',
