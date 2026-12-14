{extends file="{$parentTemplateDir}layout/header_logo.tpl"}

{* Logo: eigenes Shoplogo, sonst Shopname als Wortmarke (NOVA-Standardlogo zeigen wir nicht) *}
{block name='layout-header-logo-logo'}
    {assign var='mtLogoUrl' value=$ShopLogoURL|default:''}
    {assign var='mtLogoAlt' value=$Einstellungen.template.mt_logo.mt_logo_alt|default:''}
    {if $mtLogoAlt === ''}{assign var='mtLogoAlt' value="{$Einstellungen.global.global_shopname} {lang key='startpage' section='breadcrumb'}"}{/if}
    <div id="logo" class="logo-wrapper" itemprop="publisher" itemscope itemtype="https://schema.org/Organization">
        <span itemprop="name" class="d-none">{$meta_publisher}</span>
        <meta itemprop="url" content="{$ShopHomeURL}">
        {if $mtLogoUrl !== '' && strpos($mtLogoUrl, 'Nova-Logo') === false}
            <meta itemprop="logo" content="{$mtLogoUrl}">
            <a class="navbar-brand" href="{$ShopHomeURL}">
                <img src="{$mtLogoUrl}" alt="{$mtLogoAlt|escape:'html'}" id="shop-logo" width="180" height="50">
            </a>
        {else}
            <a class="navbar-brand" href="{$ShopHomeURL}" aria-label="{$mtLogoAlt|escape:'html'}">
                <span class="mt-wordmark">{$Einstellungen.global.global_shopname|escape:'html'}</span>
            </a>
        {/if}
    </div>
{/block}
