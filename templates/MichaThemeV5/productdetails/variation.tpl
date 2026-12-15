{extends file="{$parentTemplateDir}productdetails/variation.tpl"}

{* Auswahlliste > Knöpfe: gleiches Markup wie NOVA-Textswatches, das JTL-Varianten-JS kennt das schon. Nicht lieferbar bleibt sichtbar (blass, durchgestrichen) *}
{block name='productdetails-variation-select-outer'}
    {if ($Einstellungen.template.mt_detail.mt_variant_buttons|default:'Y') !== 'Y'}
        {$smarty.block.parent}
    {else}
        {formrow class="swatches textswatches mt-variant-buttons"}
            {foreach name=Variationswerte from=$Variation->Werte key=y item=Variationswert}
                {assign var=bSelected value=false}
                {if isset($oVariationKombi_arr[$Variationswert->kEigenschaft])}
                    {assign var=bSelected value=in_array($Variationswert->kEigenschaftWert, $oVariationKombi_arr[$Variationswert->kEigenschaft])}
                {/if}
                {if isset($oEigenschaftWertEdit_arr[$Variationswert->kEigenschaft])}
                    {assign var=bSelected value=($Variationswert->kEigenschaftWert == $oEigenschaftWertEdit_arr[$Variationswert->kEigenschaft]->kEigenschaftWert)}
                {/if}
                {if ($Artikel->kVaterArtikel > 0 || $Artikel->nIstVater == 1) && $Artikel->nVariationOhneFreifeldAnzahl == 1 &&
                $Einstellungen.global.artikeldetails_variationswertlager == 3 &&
                !empty($Artikel->VariationenOhneFreifeld[$i]->Werte[$y]->nNichtLieferbar) && $Artikel->VariationenOhneFreifeld[$i]->Werte[$y]->nNichtLieferbar == 1}
                    {* JTL-Einstellung: ganz ausblenden *}
                {else}
                    {col class='col-auto'}
                        <label class="variation swatches swatches-text{if $bSelected} active{/if} {if $Variationswert->notExists}swatches-not-in-stock{elseif !$Variationswert->inStock}swatches-sold-out{/if}"
                               data-type="swatch"
                               data-original="{$Variationswert->cName}"
                               data-key="{$Variationswert->kEigenschaft}"
                               data-value="{$Variationswert->kEigenschaftWert}"
                               for="{if isset($smallView) && $smallView}a-{$Artikel->kArtikel}{/if}vt{$Variationswert->kEigenschaftWert}"
                               {if !empty($Variationswert->getImage(\JTL\Media\Image::SIZE_XS))}
                                   data-list='{prepare_image_details item=$Variationswert json=true}'
                               {/if}
                               {if $Variationswert->notExists}
                                   title="{lang key='notAvailableInSelection'}"
                                   data-title="{$Variationswert->cName} - {lang key='notAvailableInSelection'}"
                                   data-toggle="tooltip"
                               {elseif $Variationswert->inStock}
                                   data-title="{$Variationswert->cName}"
                               {else}
                                   title="{lang key='ampelRot'}"
                                   data-title="{$Variationswert->cName} - {lang key='ampelRot'}"
                                   data-toggle="tooltip"
                                   data-stock="out-of-stock"
                               {/if}
                               {if isset($Variationswert->oVariationsKombi)}
                                   data-ref="{$Variationswert->oVariationsKombi->kArtikel}"
                               {/if}>
                            <input type="radio"
                                   class="control-hidden"
                                   name="eigenschaftwert[{$Variation->kEigenschaft}]"
                                   id="{if isset($smallView) && $smallView}a-{$Artikel->kArtikel}{/if}vt{$Variationswert->kEigenschaftWert}"
                                   value="{$Variationswert->kEigenschaftWert}"
                                   {if $bSelected}checked="checked"{/if}
                                   {if $smarty.foreach.Variationswerte.index === 0 && !$showMatrix} required{/if}
                                   />
                            <span class="label-variation">{$Variationswert->cName}</span>
                            {include file='productdetails/variation_value.tpl' hideVariationValue=true}
                            {if $Variationswert->notExists || !$Variationswert->inStock}<span class="sr-only"> – nicht lieferbar</span>{/if}
                        </label>
                    {/col}
                {/if}
            {/foreach}
        {/formrow}
    {/if}
{/block}
