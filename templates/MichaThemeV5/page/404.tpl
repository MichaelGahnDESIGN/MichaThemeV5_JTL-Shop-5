{extends file="{$parent_template_path}/page/404.tpl"}

{* 404 ohne Sackgasse: grosse Zahl, Suche, Hauptkategorien als Pillen, Startseite. Darunter bleibt die NOVA-Sitemap *}
{block name='page-404' prepend}
    <div class="mt-404 container">
        <p class="mt-404__num" aria-hidden="true">404</p>
        <h1>{if !empty($Link->getTitle())}{$Link->getTitle()}{else}{lang key='pageNotFound' section='global'}{/if}</h1>
        <p class="mt-404__text">{if $smarty.session.cISOSprache === 'ger'}Vielleicht wurde sie verschoben. Such einfach, was du brauchst, oder stöbere in den Kategorien.{else}It may have moved. Search for what you need or browse the categories.{/if}</p>
        <form class="mt-404__search" action="{$ShopURL}/" method="get" role="search">
            <label class="sr-only" for="mt-search-404">{lang key='search'}</label>
            <input type="search" id="mt-search-404" name="qs" class="form-control" placeholder="{lang key='search'}">
            <button type="submit" class="btn btn-primary">{lang key='search'}</button>
        </form>
        {if isset($oKategorieliste->elemente) && $oKategorieliste->elemente|count > 0}
            <nav class="mt-404__cats" aria-label="{lang key='sitemapKats'}">
                <ul role="list">
                    {foreach $oKategorieliste->elemente as $mtCat}{if $mtCat@iteration > 6}{break}{/if}<li><a href="{$mtCat->getURL()}">{$mtCat->getShortName()}</a></li>{/foreach}
                </ul>
            </nav>
        {/if}
        <p><a class="mt-404__home" href="{$ShopURL}/">{if $smarty.session.cISOSprache === 'ger'}Zur Startseite{else}Back to the home page{/if}</a></p>
    </div>
{/block}
