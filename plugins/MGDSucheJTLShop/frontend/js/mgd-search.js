/*
 * Akzentfarbe + Lösch-X Position. Am Suchfeld wird nichts eingefügt.
 * Kein Ajax, kein LocalStorage, kein Tracking.
 */
(function () {
  'use strict';

  var script = document.currentScript;
  if (!script) return;

  // Akzentfarbe
  var accent = script.getAttribute('data-mgd-search-accent');
  if (accent && /^#[0-9a-f]{6}$/i.test(accent)) {
    document.documentElement.style.setProperty('--mgd-search-accent', accent);
  }

  // Lösch-X neben den Such-Button schieben, NOVA rechnet fest mit 52px Button
  function placeClear(input) {
    var box = input.closest('.form-icon');
    if (!box) return;
    var clear = box.querySelector('.form-clear');
    var button = box.querySelector('.input-group-append');
    if (!clear || !button || !button.offsetWidth) return;
    var outer = clear.offsetParent;
    if (!outer) return;
    var o = outer.getBoundingClientRect();
    var i = input.getBoundingClientRect();
    clear.style.right = (o.right - button.getBoundingClientRect().left + 6) + 'px';
    clear.style.bottom = (o.bottom - i.bottom + (i.height - 24) / 2) + 'px';
  }

  ['input', 'focusin'].forEach(function (type) {
    document.addEventListener(type, function (event) {
      var input = event.target;
      if (!input || input.name !== 'qs') return;
      // erst nach NOVA, dann ist das X sichtbar
      window.requestAnimationFrame(function () { placeClear(input); });
    });
  });
}());
