{extends file="{$parentTemplateDir}basket/index.tpl"}

{* Gewährleistung Hinweis im Warenkrob *}
{block name='basket-index-proceed-button' prepend}
    {include file='snippets/mt-warranty.tpl'}
{/block}

{* Handy: Kassen-Streifen fest unten, verschwindet wenn der echte Knopf im Bild ist > mt-buybox.js *}
{block name='basket-index-proceed-button' append}
    <div class="mt-cart-bar" data-mt-cart-bar>
        <div class="mt-cart-bar__sum">
            <span class="mt-cart-bar__label">{lang key='subtotal' section='account data'}</span>
            <strong class="mt-cart-bar__price">{$WarensummeLocalized[0]}</strong>
        </div>
        <a class="btn btn-primary mt-cart-bar__btn" href="{get_static_route id='bestellvorgang.php'}?wk=1">{lang key='nextStepCheckout' section='checkout'}</a>
    </div>
{/block}

{* Leerer Warenkorb: ruhiger Kasten statt blauer Info-Box *}
{block name='basket-index-cart-empty'}
    <div class="mt-cart-empty" role="status">
        <p class="mt-cart-empty__title">{lang key='emptybasket' section='checkout'}</p>
        {link href=$ShopURL class="btn btn-primary mt-cart-empty__btn"}{lang key='continueShopping' section='checkout'}{/link}
    </div>
{/block}
