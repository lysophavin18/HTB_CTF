(function () {
  var overlay = document.createElement('div');
  overlay.style.cssText = [
    'position:fixed', 'inset:0', 'background:#000',
    'z-index:9999', 'pointer-events:none',
    'opacity:0', 'transition:opacity 0.35s ease',
  ].join(';');
  document.body.appendChild(overlay);

  document.addEventListener('click', function (e) {
    var a = e.target.closest('a[href]');
    if (!a) return;
    var href = a.getAttribute('href');
    if (!href || href.startsWith('#') || href.startsWith('mailto:') || href.startsWith('javascript:') || a.target === '_blank') return;
    e.preventDefault();
    overlay.style.opacity = '1';
    overlay.style.pointerEvents = 'all';
    setTimeout(function () { window.location.href = href; }, 350);
  });
})();
