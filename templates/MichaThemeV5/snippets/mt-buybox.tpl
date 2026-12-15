{* Kaufkasten Artikelseite - Gesamt nur ohne Staffelpreise und ohne Aufpreis-Variationen, sonst stimmt Preis x Menge nicht *}
{assign var='mtPrice' value=$Artikel->Preise->fVKBrutto}
{if $NettoPreise}{assign var='mtPrice' value=$Artikel->Preise->fVKNetto}{/if}
{assign var='mtTotal' value=(count($Artikel->staffelPreis_arr|default:[]) <= 1 && ($Artikel->nVariationOhneFreifeldAnzahl|default:0 == 0 || $Artikel->kVaterArtikel > 0))}
{assign var='mtDays' value=''}
{if $Artikel->nMinDeliveryDays !== null && $Artikel->nMaxDeliveryDays !== null && $Artikel->Lageranzeige->nStatus|default:0 > 0}
    {assign var='mtDays' value="{$Artikel->nMinDeliveryDays}-{$Artikel->nMaxDeliveryDays}"}
{/if}
<dl class="mt-buybox" data-mt-buybox data-price="{($mtPrice * 100)|round}" data-money="{$Artikel->Preise->cVKLocalized[$NettoPreise]|escape:'html'}">
    <div><dt>Preis</dt><dd>{$Artikel->Preise->cVKLocalized[$NettoPreise]}</dd></div>
    <div><dt>Versand</dt><dd>{if !empty($oSpezialseiten_arr[$smarty.const.LINKTYP_VERSAND])}<a href="{$oSpezialseiten_arr[$smarty.const.LINKTYP_VERSAND]->getURL()}" rel="nofollow">an der Kasse berechnet</a>{else}an der Kasse berechnet{/if}</dd></div>
    {if $mtTotal}<div class="mt-buybox__total"><dt>Gesamt</dt><dd data-mt-total aria-live="polite">{$Artikel->Preise->cVKLocalized[$NettoPreise]}</dd></div>{/if}
    {if $mtDays !== ''}<div class="mt-buybox__date" data-mt-delivery="{$mtDays}" data-lang="{$smarty.session.currentLanguage->getIso639()|default:'de'}" data-prefix="voraussichtlich" hidden><dt>Liefertermin</dt><dd data-mt-delivery-out></dd></div>{/if}
</dl>
