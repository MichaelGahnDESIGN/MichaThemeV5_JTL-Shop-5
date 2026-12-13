# Datenschutz: MichaThemeV5 Template (JTL-Shop 5)

**Entwurf, bitte anwaltlich prüfen lassen.** Grundlage ist nur der Programmcode. Was auf den Gegenstellen (Servern) passiert, wurde nicht geprüft.

## Kurz gesagt

- Favoriten und Hell/Dunkel-Wahl bleiben im Browser des Besuchers.
- Videos von YouTube oder Vimeo werden erst nach einem Klick geladen.
- Schriften liegen beim Template, sie werden nicht von fremden Schriftdiensten geladen.
- Ist ein Lizenzcode eingetragen, wird er beim Anbieter geprüft.

## Welche Daten werden gespeichert?

| Daten | Wo |
|---|---|
| Template-Einstellungen, gegebenenfalls Lizenzcode | Shop-Datenbank |
| Ergebnis der Lizenzprüfung (zwischengespeichert) | Shop-Cache |
| Meldungen für die Glocke (nur mit dem Plugin „Notification Center“) | siehe Datenschutz-Datei dieses Plugins |

## Was passiert beim Deinstallieren?

Das Template hat laut geprüftem Code keine eigene Löschroutine. Was JTL-Shop beim Wechsel oder Löschen eines Templates entfernt, wurde nicht geprüft.

## Was geht wohin?

| Zweck und Zeitpunkt | Ziel-Adresse | Gesendete Angaben |
|---|---|---|
| Lizenzprüfung, nur mit eingetragenem Lizenzcode (vom Server, Ergebnis wird zwischengespeichert) | `https://theme.michael-gahn.de/api/license/verify` | Lizenzcode und Shop-Domain. Die Gegenstelle sieht die IP-Adresse des Servers. |
| Video abspielen, nur nach Klick des Besuchers (vom Browser) | `https://www.youtube-nocookie.com/…` oder `https://player.vimeo.com/…` | IP-Adresse und übliche Browserdaten des Besuchers |

Update-Prüfung und Meldung der Installation übernimmt das zugehörige Plugin „MichaThemeV5“, siehe dort. Eine Feedback-Funktion wurde nicht gefunden.

## Cookies und Browser-Speicher

| Eintrag (localStorage) | Inhalt |
|---|---|
| `mt-favs` | Liste der gemerkten Produkte |
| `mt-mode` | Hell oder dunkel, nur wenn der Besucher selbst umstellt |
| Einträge der Glocke | Kennungen gelesener oder ausgeblendeter Meldungen |

Das Template hat kein eigenes Cookie-Banner und setzt laut Code keine eigenen Cookies. Cookies von JTL-Shop selbst oder von YouTube und Vimeo nach dem Klick sind davon nicht erfasst.

## Textbaustein für die Datenschutzerklärung

> **Gemerkte Produkte und Darstellung**
> Verantwortlich ist [Name und Anschrift]. Wenn Sie Produkte merken oder zwischen heller und dunkler Darstellung wechseln, wird dies nur im lokalen Speicher Ihres Browsers abgelegt. Sie können die Einträge in Ihrem Browser löschen.
>
> **Videos**
> Videos von YouTube (Google) oder Vimeo werden erst geladen, wenn Sie auf den Start-Knopf klicken. Dann erhält der jeweilige Anbieter Ihre IP-Adresse und kann eigene Cookies oder Speichereinträge nutzen. Rechtsgrundlage ist Ihre Einwilligung durch den Klick [bitte prüfen lassen].

## Nicht geprüft

- Speicherdauer, Protokolle und Empfänger bei theme.michael-gahn.de, YouTube und Vimeo.
- Kind-Templates, eigene Anpassungen und eingebundene Inhalte in deinem Shop.
