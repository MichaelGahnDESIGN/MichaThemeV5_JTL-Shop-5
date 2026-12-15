{extends file="{$parentTemplateDir}productdetails/basket.tpl"}

{* Kaufkasten über Menge + Knopf: Preis, Versand, Gesamt (Preis x Menge), Liefertermin als Datum > mt/mt-buybox.js *}
{block name='productdetails-basket-quantity' prepend}
    {if $Artikel->inWarenkorbLegbar == 1 && !isset($kEditKonfig) && !$Artikel->bHasKonfig}
        {col cols=12}
            {include file='snippets/mt-buybox.tpl'}
        {/col}
    {/if}
{/block}

{* feste Kaufleiste am Handy, klickt den echten Knopf (JTL-Warenkorb-Logik bleibt zuständig) *}
{block name='productdetails-basket' append}
    {if $Artikel->inWarenkorbLegbar == 1 && !isset($kEditKonfig)}
        <div class="mt-sticky-cart" data-mt-sticky-bar>
            <button type="button" class="btn btn-primary btn-block mt-sticky-cart__button" data-mt-sticky-buy>{lang key='addToCart'} – {$Artikel->Preise->cVKLocalized[$NettoPreise]}</button>
        </div>
    {/if}
{/block}
