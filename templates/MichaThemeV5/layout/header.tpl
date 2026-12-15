{extends file="{$parentTemplateDir}layout/header.tpl"}

{block name='layout-header-head-meta' append}
    {* Header-Aufbau kommt aus unserem Header-Layout, nicht aus dem NOVA-Schalter (alte Shops haben da oft noch N)
       classic/centered = Logo | Suche | Symbole + Menue in eigener Zeile, compact = eine Zeile. Muss vor head-resources stehen *}
    {assign var='mtHdrLayout' value=$Einstellungen.template.mt_header.mt_header_layout|default:'classic'}
    {if $mtHdrLayout === 'compact'}
        {$Einstellungen.template.header.menu_single_row = 'N'}
    {else}
        {$Einstellungen.template.header.menu_single_row = 'Y'}
        {if $mtHdrLayout === 'centered'}
            {$Einstellungen.template.header.menu_logo_centered = 'Y'}
        {else}
            {$Einstellungen.template.header.menu_logo_centered = 'N'}
        {/if}
        {$Einstellungen.template.header.menu_search_position = 'center'}
    {/if}
    {include file='snippets/mt-config.tpl'}
    <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-init.js"></script>
    {if $Einstellungen.template.mt_performance.mt_perf_preload_fonts === 'Y'}
        <link rel="preload" href="{$ShopURL}/{$currentTemplateDir}mt/fonts/inter-latin-400-normal.woff2" as="font" type="font/woff2" crossorigin>
    {/if}
    <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-theme.js" defer></script>
    <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-legal.js" defer></script>
    {if in_array($nSeitenTyp, [$smarty.const.PAGE_ARTIKEL, $smarty.const.PAGE_WARENKORB, $smarty.const.PAGE_MEINKONTO, $smarty.const.PAGE_LOGIN, $smarty.const.PAGE_REGISTRIERUNG, $smarty.const.PAGE_PASSWORTVERGESSEN], true)}<script src="{$ShopURL}/{$currentTemplateDir}mt/mt-buybox.js?v=2513" defer></script>{/if}
    <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-jtl.js?v=64cf5b358e18" defer></script>
    <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-content-contrast.js?v=4d7b779ea512" defer></script>
    {* Glocke: Skript nur mit aktivem Plugin und gewählter Platzierung *}
    {if $mtNotificationsAvailable === true && ($Einstellungen.template.mt_notification.mt_notification_placement|default:'none') !== 'none'}
        <script src="{$ShopURL}/{$currentTemplateDir}mt/mt-notification-center.js" defer></script>
    {/if}
{/block}

{* CSS erst nach NOVA, sonst gewinnt dessen Body-Farbe (gleiche Spezifitaet, spaeter geladen) *}
{block name='layout-header-head-resources' append}
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-fonts.css">
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-tokens.css">
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-base.css">
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-jtl.css?v=2513">
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-header.css?v=255b">{* Header 2.6 *}
    <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-legal.css">
    {if $mtNotificationsAvailable === true && ($Einstellungen.template.mt_notification.mt_notification_placement|default:'none') !== 'none'}
        <link rel="stylesheet" href="{$ShopURL}/{$currentTemplateDir}mt/mt-notification-center.css">
    {/if}
    {* Eigene Farben - Block kommt aus Bootstrap.php, nur geprüfte Hex-Werte *}
    {if isset($mtColorCss) && $mtColorCss !== ''}
        <style id="mt-color-overrides">{$mtColorCss|strip_tags nofilter}</style>
    {/if}
{/block}

{block name='layout-header-header' prepend}
    <a class="mt-skip" href="#mt-main">Zum Inhalt springen</a>
    {if $Einstellungen.template.mt_header.mt_announcement === 'Y' && $Einstellungen.template.mt_header.mt_announcement_text !== ''}
        <div class="mt-announcement" role="note">{$Einstellungen.template.mt_header.mt_announcement_text|escape:'html'}</div>
    {/if}
    {* Schalter sitzt bei den Icons (header_nav_icons.tpl), nur im Checkout (ohne Icons) bleibt die eigene Zeile *}
    {if $Einstellungen.template.mt_colors.mt_mode_toggle === 'Y' && ($Einstellungen.template.mt_colors.mt_mode_toggle_place|default:'header') === 'header'}
        <div class="mt-mode-wrap">
            {include file='snippets/mt-mode-toggle.tpl' place='header'}
        </div>
    {/if}
    {if $mtNotificationsAvailable === true && $Einstellungen.template.mt_notification.mt_notification_placement === 'menu'}
        {include file='snippets/mt-notification-center.tpl' placement='menu'}
    {/if}
{/block}

{* Startseite 2.5.7: Vorteils-Leiste direkt unterm Kopf, runde Kategorien oben im Inhalt (vor OPC + Slidern) *}
{block name='layout-header-main-wrapper-starttag' prepend}
    {if $nSeitenTyp === $smarty.const.PAGE_STARTSEITE}
        <div class="container-fluid container-fluid-xl mt-usp-wrap">{include file='snippets/mt-home-usp.tpl'}</div>
    {/if}
{/block}
{block name='layout-header-content-starttag' append}
    {if $nSeitenTyp === $smarty.const.PAGE_STARTSEITE}
        <div class="container-fluid container-fluid-xl">{include file='snippets/mt-home-cats.tpl'}</div>
    {/if}
{/block}
