/* MichaThemeV5 JTL: kleiner Kleber zwischen NOVA (Ajax) und der Icon-Leiste. Hand gepflegt. */
(function () {
  'use strict';

  // Merkliste: NOVA tauscht den Zähler per Ajax > Icon nur sichtbar mit Einträgen, aria-label nachziehen
  function wishSync() {
    var item = document.querySelector('[data-mt-wish-item]');
    var badge = document.getElementById('badge-wl-count');
    if (!item || !badge) { return; }
    var n = parseInt(badge.textContent, 10) || 0;
    var hidden = n === 0 || badge.classList.contains('d-none');
    item.classList.toggle('mt-hdr-item--empty', hidden);
    var link = item.querySelector('a, button');
    if (link) {
      var name = item.getAttribute('data-mt-wish-name') || '';
      var unit = item.getAttribute('data-mt-wish-unit') || '';
      var unitOne = item.getAttribute('data-mt-wish-unit-one') || unit;
      // Einzahl bei genau 1
      link.setAttribute('aria-label', name + ', ' + n + ' ' + (n === 1 ? unitOne : unit));
    }
  }

  // nachgeladene Produktkarten (Filter, Endlso-Scroll) > Herzen neu abgleichen
  var favTimer = null;
  function favSoon() {
    if (favTimer) { return; }
    favTimer = window.setTimeout(function () {
      favTimer = null;
      document.dispatchEvent(new Event('mt:favs-sync'));
    }, 50);
  }
  function scrollControls() {
    // NOVA liefert die Scrollpfeile als div: Namen, Fokus und Tastatur ergänzen.
    document.querySelectorAll('.nav-scrollbar-arrow:not([data-mt-scroll-ready])').forEach(function (arrow) {
      arrow.setAttribute('data-mt-scroll-ready', '1');
      var label = arrow.classList.contains('left') ? 'Menü nach links scrollen' : 'Menü nach rechts scrollen';
      arrow.setAttribute('aria-label', label);
      arrow.setAttribute('title', label);
      function syncArrow() {
        var disabled = arrow.classList.contains('disabled');
        var focused = document.activeElement === arrow;
        arrow.setAttribute('aria-disabled', disabled ? 'true' : 'false');
        arrow.tabIndex = disabled ? -1 : 0;
        // Verschwindet der benutzte Pfeil, bleibt der Fokus beim anderen Scrollpfeil.
        if (disabled && focused) {
          var other = arrow.parentElement.querySelector('.nav-scrollbar-arrow:not(.disabled)');
          if (other) { other.focus(); }
        }
      }
      syncArrow();
      arrow.addEventListener('keydown', function (event) {
        if ((event.key === 'Enter' || event.key === ' ') && arrow.getAttribute('aria-disabled') !== 'true') {
          event.preventDefault();
          arrow.focus();
          arrow.click();
        }
      });
      if ('MutationObserver' in window) {
        new MutationObserver(syncArrow).observe(arrow, { attributes: true, attributeFilter: ['class'] });
      }
    });
  }

  function start() {
    wishSync();
    scrollControls();
    var badge = document.getElementById('badge-wl-count');
    if (badge && 'MutationObserver' in window) {
      new MutationObserver(wishSync).observe(badge, { attributes: true, childList: true, characterData: true, subtree: true });
    }
    if ('MutationObserver' in window && document.body) {
      new MutationObserver(function (list) {
        for (var i = 0; i < list.length; i++) {
          var added = list[i].addedNodes;
          for (var j = 0; j < added.length; j++) {
            var node = added[j];
            if (node.nodeType === 1 && (node.matches('.nav-scrollbar-arrow') || node.querySelector('.nav-scrollbar-arrow'))) { scrollControls(); }
            if (node.nodeType === 1 && (node.matches('[data-mt-fav-toggle]') || node.querySelector('[data-mt-fav-toggle]'))) { favSoon(); return; }
          }
        }
      }).observe(document.body, { childList: true, subtree: true });
    }
  }
  if (document.readyState === 'loading') { document.addEventListener('DOMContentLoaded', start); } else { start(); }
}());

// JTL: Textbereiche von Seiten, AGB, Widerruf und Blog fuer das Lese-Layout markieren (NOVA hat dafuer keine eigene Vorlage)
(function () {
  'use strict';
  // Inhalt in ein eigenes inneres div, damit der Lese-Rahmen innerhalb des NOVA-Containers sitzt (buendig mit dem Titel)
  document.querySelectorAll('#content .link-content, #tos > .container, #tos > .container-fluid, #revocation-instruction > .container, #revocation-instruction > .container-fluid, .blog-details [itemprop="articleBody"]').forEach(function (el) {
    var inner = document.createElement('div');
    inner.setAttribute('data-mt-prose', '');
    while (el.firstChild) { inner.appendChild(el.firstChild); }
    el.appendChild(inner);
  });
})();

// Lese-Layout: Tabellen wischbar, ab 4 Zwischenueberschriften die Liste "Auf dieser Seite" (laeuft beim Lesen mit)
(function () {
  'use strict';
  var MIN = 4;
  document.querySelectorAll('[data-mt-prose]').forEach(function (prose) {
    prose.querySelectorAll('table').forEach(function (t) {
      if (t.parentElement.classList.contains('mt-table-scroll')) { return; }
      var w = document.createElement('div');
      w.className = 'mt-table-scroll';
      w.tabIndex = 0;
      t.parentNode.insertBefore(w, t);
      w.appendChild(t);
    });
    var hs = Array.prototype.filter.call(prose.querySelectorAll('h2'), function (h) { return h.textContent.trim() !== ''; });
    // Schalter content_toc in MGD Tools aus > keine Liste
    if (hs.length < MIN || document.documentElement.getAttribute('data-mt-content-toc') === '0') { return; }
    var box = prose.closest('.mt-read');
    if (!box) {
      // Shopware/JTL: langer Text aus dem Seiten-Editor > selbst einrahmen, kurze Texte bleiben wie sie sind
      box = document.createElement('div');
      box.className = 'mt-read mt-read--auto';
      prose.parentNode.insertBefore(box, prose);
      box.appendChild(prose);
      prose.classList.add('mt-prose');
    }
    var nav = document.createElement('nav');
    nav.className = 'mt-toc';
    nav.setAttribute('aria-label', prose.getAttribute('data-mt-toc-label') || (document.documentElement.lang.indexOf('de') === 0 ? 'Auf dieser Seite' : 'On this page'));
    var title = document.createElement('p');
    title.className = 'mt-toc__title';
    title.textContent = nav.getAttribute('aria-label');
    var ul = document.createElement('ul');
    var links = [];
    hs.forEach(function (h, i) {
      if (!h.id) { h.id = 'mt-abschnitt-' + (i + 1); }
      var a = document.createElement('a');
      a.href = '#' + h.id;
      a.textContent = h.textContent.trim();
      var li = document.createElement('li');
      li.appendChild(a);
      ul.appendChild(li);
      links.push(a);
    });
    nav.appendChild(title);
    nav.appendChild(ul);
    box.appendChild(nav);
    box.classList.add('mt-read--toc');
    if (!('IntersectionObserver' in window)) { return; }
    var io = new IntersectionObserver(function (entries) {
      entries.forEach(function (e) {
        if (!e.isIntersecting) { return; }
        links.forEach(function (a) { a.removeAttribute('aria-current'); });
        var on = links[hs.indexOf(e.target)];
        if (on) { on.setAttribute('aria-current', 'true'); }
      });
    }, { rootMargin: '0px 0px -70% 0px' });
    hs.forEach(function (h) { io.observe(h); });
  });
})();
