{* runde Hauptkategorien, max 8, erst ab 2 - Bild aus der Kategorie, ohne Bild grauer Kreis *}
{get_category_array categoryId=0 assign='mtCats'}
{assign var='mtCatList' value=[]}
{if !empty($mtCats)}
    {foreach $mtCats as $mtCat}
        {if $mtCat->isOrphaned() === false && $mtCatList|count < 8}{append var='mtCatList' value=$mtCat}{/if}
    {/foreach}
{/if}
{if $mtCatList|count >= 2 && ($Einstellungen.template.mt_hero.mt_home_categories|default:'Y') === 'Y'}
    <section class="mt-tiles mt-tiles--round" aria-labelledby="mt-home-cats">
        <h2 id="mt-home-cats">Kategorien</h2>
        <ul class="mt-tiles__grid" role="list">
            {foreach $mtCatList as $mtCat}
                {assign var='mtImg' value=$mtCat->getImageURL()}
                <li class="mt-tiles__item">
                    <a class="mt-tiles__link" href="{$mtCat->getURL()|escape:'html'}">
                        <span class="mt-tiles__media">
                            {if $mtImg !== '' && strpos($mtImg, $smarty.const.BILD_KEIN_KATEGORIEBILD_VORHANDEN) === false}
                                <img class="mt-tiles__img" src="{$mtImg|escape:'html'}" alt="" loading="lazy" width="160" height="160">
                            {/if}
                        </span>
                        <span class="mt-tiles__title">{$mtCat->getShortName()|escape:'html'}</span>
                    </a>
                </li>
            {/foreach}
        </ul>
    </section>
{/if}
