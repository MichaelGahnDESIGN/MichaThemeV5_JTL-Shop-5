{* Vorteils-Leiste - Texte aus den Vertrauens-Hinweisen (Footer), Schalter Vorteils-Leiste (home_usp) + Vertrauens-Hinweise *}
{if $Einstellungen.template.mt_footer.mt_footer_trust === 'Y' && ($Einstellungen.template.mt_hero.mt_home_usp|default:'Y') === 'Y'}
    {assign var='mtUsp' value=[]}
    {foreach from=['mt_trust_1', 'mt_trust_2', 'mt_trust_3'] item=k}
        {if trim($Einstellungen.template.mt_footer.$k|default:'') !== ''}{append var='mtUsp' value=trim($Einstellungen.template.mt_footer.$k)}{/if}
    {/foreach}
    {if $mtUsp|count > 0}
        <section class="mt-usp mt-usp--strip" aria-label="Ihre Vorteile">
            <ul class="mt-usp__list" role="list">
                {foreach $mtUsp as $t}
                    <li class="mt-usp__item"><svg class="mt-usp__icon" aria-hidden="true" focusable="false" viewBox="0 0 24 24"><path d="M20 6 9 17l-5-5"/></svg><span>{$t|escape:'html'}</span></li>
                {/foreach}
            </ul>
        </section>
    {/if}
{/if}
