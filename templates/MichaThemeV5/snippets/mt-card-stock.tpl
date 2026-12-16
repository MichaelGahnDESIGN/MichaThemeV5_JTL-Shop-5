{* Lieferstatus Karte - nur echte Daten: in den Warenkorb legbar + Lager gruen/gelb, Lieferzeit vom Artikel.
   Zeile immer da, damit Preise auf einer Linie bleiben. span weil sie im Slider im Link steckt *}
{if ($Einstellungen.template.mt_listing.mt_card_stock|default:'Y') === 'Y'}
    <span class="mt-card__stock">
        {if $Artikel->inWarenkorbLegbar == 1 && $Artikel->nErscheinendesProdukt != 1 && isset($Artikel->Lageranzeige) && $Artikel->Lageranzeige->nStatus > 0 && ($Artikel->cLagerBeachten !== 'Y' || $Artikel->fLagerbestand > 0)}
            <span class="mt-card__dot" aria-hidden="true"></span>Lieferbar{if !empty($Artikel->cEstimatedDelivery)}, Lieferzeit {$Artikel->cEstimatedDelivery|escape:'html'}{elseif trim($Einstellungen.template.mt_listing.mt_card_delivery|default:'') !== ''}<span class="mt-card__delivery">, {trim($Einstellungen.template.mt_listing.mt_card_delivery)|escape:'html'}</span>{/if}
        {/if}
    </span>
{/if}
