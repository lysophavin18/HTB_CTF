(function () {
  function applyTheme(t) {
    if (t === 'light') document.documentElement.classList.add('light-mode');
    else document.documentElement.classList.remove('light-mode');
  }

  try { applyTheme(localStorage.getItem('theme') || 'dark'); } catch (e) {}

  document.addEventListener('DOMContentLoaded', function () {
    var navR = document.querySelector('.nav-r') || document.querySelector('.nav');
    if (!navR) return;

    var btn = document.createElement('button');
    btn.className = 'theme-toggle';
    btn.title = 'Toggle theme';

    function updateIcon() {
      btn.textContent = document.documentElement.classList.contains('light-mode') ? '☀' : '☽';
    }
    updateIcon();

    btn.addEventListener('click', function () {
      var isLight = document.documentElement.classList.toggle('light-mode');
      try { localStorage.setItem('theme', isLight ? 'light' : 'dark'); } catch (e) {}
      updateIcon();
      document.querySelectorAll('iframe').forEach(function (f) { f.src = f.src; });
    });

    navR.insertBefore(btn, navR.firstChild);
  });
})();
