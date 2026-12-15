// Kaufkasten Artikelseite: Gesamt = Preis x Menge, Liefertermin aus Werktagen (ohne Sa/So), Handy-Leiste weg wenn echter Knopf sichtbar
(function () {
  'use strict';
  var box = document.querySelector('[data-mt-buybox]');
  if (!box) { return; }
  // Shopware: lineItems[..][quantity], JTL: anzahl, Woo: quantity
  var QTY = /(\[quantity\]|^anzahl|^quantity)$/;
  var scope = box.closest('.product-detail-buy, #buy_form, form') || document;
  var out = box.querySelector('[data-mt-total]');
  // Preis + Format immer frisch lesen, Woo-Varianten aendern beides (Event mt:refresh)
  var cents = function () { return parseInt(box.getAttribute('data-price'), 10) || 0; };
  var money = function () { return box.getAttribute('data-money') || ''; };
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
  var btn = scope.querySelector('.buy-widget-container .btn-buy, form .btn-buy, button[name="inWarenkorb"], button[name="add-to-cart"], .single_add_to_cart_button');
  if (bar && btn) {
    bar.querySelector('[data-mt-sticky-buy]').addEventListener('click', function () { btn.click(); });
    if ('IntersectionObserver' in window) {
      new IntersectionObserver(function (e) { bar.classList.toggle('is-away', e[0].isIntersecting); }).observe(btn);
    }
  } else if (bar) {
    bar.remove();
  }
})();
