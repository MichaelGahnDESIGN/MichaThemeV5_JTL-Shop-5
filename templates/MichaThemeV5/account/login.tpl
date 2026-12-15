{extends file="{$parentTemplateDir}account/login.tpl"}

{* Login: Anmelden links, ruhige Flaeche "Neu hier?" rechts. Formular selbst bleibt von NOVA *}
{block name='account-login-form'}
    <div class="mt-login">
        <div class="mt-login__main">{$smarty.block.parent}</div>
        {if !($showTwoFAForm|default:false)}
            {$mtEn = ($smarty.session.cISOSprache|default:'ger') === 'eng'}
            <aside class="mt-login__new">
                <h2 class="h3">{lang key='newHere'}</h2>
                <ul>
                    <li>{if $mtEn}See your orders any time{else}Bestellungen jederzeit ansehen{/if}</li>
                    <li>{if $mtEn}Saved addresses, faster checkout{else}Adressen gespeichert, schneller zur Kasse{/if}</li>
                    <li>{if $mtEn}Wish list on every device{else}Merkliste auf jedem Gerät{/if}</li>
                </ul>
                <a class="btn btn-outline-primary btn-block mt-login__reg" href="{get_static_route id='registrieren.php'}">{lang key='registerNow'}</a>
            </aside>
        {/if}
    </div>
{/block}
