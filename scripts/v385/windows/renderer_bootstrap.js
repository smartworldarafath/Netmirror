// Windows Desktop v3.8.5 (Beta 1): TV Widescreen shortcuts + App UI switcher polish
(function () {
  if (window.__NM_WIN_BOOT__) return;
  window.__NM_WIN_BOOT__ = true;
  if (document.body) document.body.classList.add('nm-windows-desktop', 'nm-tv-10ft');

  document.addEventListener('keydown', function (e) {
    if (e.target && (e.target.tagName === 'INPUT' || e.target.tagName === 'TEXTAREA')) return;
    var p = document.getElementById('player');
    var playerOpen = p && !p.classList.contains('hide');
    var v = document.querySelector('#player video, video');
    if (playerOpen && v) {
      if (e.key === ' ') {
        e.preventDefault();
        if (v.paused) v.play(); else v.pause();
      } else if (e.key.toLowerCase() === 'f') {
        e.preventDefault();
        if (document.fullscreenElement) document.exitFullscreen();
        else document.documentElement.requestFullscreen().catch(function () {});
      }
    }
  });
})();
