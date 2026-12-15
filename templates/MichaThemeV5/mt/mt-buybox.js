// Kaufkasten Artikelseite: Gesamt = Preis x Menge, Liefertermin aus Werktagen (ohne Sa/So), Handy-Leiste weg wenn echter Knopf sichtbar
(function () {
  'use strict';
  var BUY = '.buy-widget-container .btn-buy, form .btn-buy, button[name="inWarenkorb"]:not(.btn-hidden), button[name="add-to-cart"], .single_add_to_cart_button';
  var watcher = null;
  // JTL laedt den Kaufbereich nach Variantenwahl per Ajax neu > dann neu starten (MutationObserver unten)
  var init = function (box) {
  if (!box || box.getAttribute('data-mt-ready')) { return; }
  box.setAttribute('data-mt-ready', '1');
  // Shopware: lineItems[..][quantity], JTL: anzahl, Woo: quantity
  var QTY = /(\[quantity\]|^anzahl|^quantity)$/;
  var scope = box.closest('.product-detail-buy, #buy_form, form') || document;
  var out = box.querySelector('[data-mt-total]');
  // Preis + Format immer frisch lesen, Woo-Varianten aendern beides (Event mt:refresh)
  var cents = function () { return parseInt(box.getAttribute('data-price'), 10) || 0; };
  // JTL liefert Preise mit &euro; > als Text entschluesseln (textarea, kein HTML ins DOM)
  var money = function () {
    var t = document.createElement('textarea');
    t.innerHTML = box.getAttribute('data-money') || '';
    return t.value;
  };
  // Waehrungsformat vom Shop: nur die Zahl tauschen, Zeichen + Abstand bleiben
  var fmt = function (c) {
    var mo = money();
    var m = mo.match(/[0-9][0-9.,\s ]*[0-9]/);
    if (!m) { return mo; }
    var dec = /,[0-9]{2}$/.test(m[0]) ? ',' : '.';
    var grp = dec === ',' ? '.' : ',';
    var v = (c / 100).toFixed(2).split('.');
    return mo.replace(m[0], v[0].replace(/\B(?=(\d{3})+(?!\d))/g, grp) + dec + v[1]);
  };
  if (out) {
    var upd = function (e) {
      var t = e.target;
      if (!t || !t.name || !QTY.test(t.name)) { return; }
      out.textContent = fmt(cents() * Math.max(1, parseInt(t.value, 10) || 1));
    };
    var reread = function () {
      var q = scope.querySelector('input[name$="[quantity]"], input[name="anzahl"], input[name="quantity"]');
      if (q) { upd({ target: q }); } else { out.textContent = fmt(cents()); }
    };
    box.addEventListener('mt:refresh', reread);
    scope.addEventListener('input', upd);
    scope.addEventListener('change', upd);
    // Plus/Minus-Knoepfe aendern den Wert per JS ohne Event > kurz nachlesen
    scope.addEventListener('click', function () {
      setTimeout(reread, 0);
    });
  }
  var del = box.querySelector('[data-mt-delivery]');
  if (del) {
    var m = (del.getAttribute('data-mt-delivery') || '').match(/^\s*(\d{1,2})\s*(?:-\s*(\d{1,2}))?\s*$/);
    if (m) {
      var lo = parseInt(m[1], 10), hi = m[2] ? parseInt(m[2], 10) : lo;
      var add = function (n) {
        var d = new Date();
        while (n > 0) { d.setDate(d.getDate() + 1); if (d.getDay() !== 0 && d.getDay() !== 6) { n--; } }
        return d;
      };
      var f = new Intl.DateTimeFormat(del.getAttribute('data-lang') || 'de-DE', { weekday: 'short', day: 'numeric', month: 'numeric' });
      var a = f.format(add(Math.max(lo, 1))), b = f.format(add(Math.max(lo, hi, 1)));
      del.querySelector('[data-mt-delivery-out]').textContent = del.getAttribute('data-prefix') + ' ' + (a === b ? a : a + ' – ' + b);
      del.hidden = false;
    }
  }
  var bar = document.querySelector('[data-mt-sticky-bar]');
  var btn = scope.querySelector(BUY);
  if (bar && btn) {
    // Klick nur einmal je Leiste binden, Knopf erst beim Klick suchen (nach Ajax ist es ein neuer)
    if (!bar.getAttribute('data-mt-ready')) {
      bar.setAttribute('data-mt-ready', '1');
      bar.querySelector('[data-mt-sticky-buy]').addEventListener('click', function () {
        var b = document.querySelector('[data-mt-buybox]');
        var f = b && b.closest('.product-detail-buy, #buy_form, form');
        var real = f ? f.querySelector(BUY) : null;
        if (real) { real.click(); }
      });
    }
    if ('IntersectionObserver' in window) {
      if (watcher) { watcher.disconnect(); }
      watcher = new IntersectionObserver(function (e) { bar.classList.toggle('is-away', e[0].isIntersecting); });
      watcher.observe(btn);
    }
  } else if (bar) {
    bar.remove();
  }
  };
  init(document.querySelector('[data-mt-buybox]'));
  if ('MutationObserver' in window) {
    new MutationObserver(function () {
      init(document.querySelector('[data-mt-buybox]:not([data-mt-ready])'));
    }).observe(document.body, { childList: true, subtree: true });
  }
})();

// Warenkorb Handy-Leiste: weg sobald der echte "Zur Kasse"-Knopf im Bild ist
(function () {
  'use strict';
  var watcher = null;
  var init = function () {
    var bar = document.querySelector('[data-mt-cart-bar]');
    var real = document.querySelector('.checkout-aside .begin-checkout-btn, .wc-proceed-to-checkout .checkout-button, #cart-checkout-btn, [data-mt-cart-proceed]');
    if (!bar) { return; }
    // Sticky-Summe/Glas-Effekt fangen position:fixed ein > Leiste direkt in den body
    if (bar.parentNode !== document.body) { document.body.appendChild(bar); }
    if (watcher) { watcher.disconnect(); watcher = null; }
    if (!real || !('IntersectionObserver' in window)) { return; }
    watcher = new IntersectionObserver(function (e) { bar.classList.toggle('is-away', e[0].isIntersecting); });
    watcher.observe(real);
  };
  init();
  // Woo klassisch: Warenkorb wird per Ajax neu gebaut > Leiste neu beobachten
  if (window.jQuery) { window.jQuery(document.body).on('updated_cart_totals', init); }
})();
