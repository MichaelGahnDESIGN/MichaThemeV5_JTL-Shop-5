# MichaThemeV5 für JTL-Shop 5

Theme von Michael Gahn DESIGN mit Hell-/Dunkelmodus, vielen Optionen und rechtssicherer Ausrichtung für DE und EU.

**Status:** fertige Version 2.5.20.

## Version 2.5.20 herunterladen

**Fertige Version.** Bitte vor jedem Update eine Sicherung machen. Am besten zuerst in einem Testshop ausprobieren. Geprüft wurde zuletzt 0.6.1 als natives Update mit JTL-Shop 5.8.2 und PHP 8.5.12. Dabei blieben 94 Einstellungen erhalten. [Abnahme und Grenzen](docs/NATIVE-ABNAHME-061.md).

- **Empfohlen – Begleitplugin mit vollständigem Template:** [MichaThemeV5-plugin-2.5.20.zip](https://github.com/MichaelGahnDESIGN/MichaThemeV5_JTL-Shop-5/releases/download/v2.5.20/MichaThemeV5-plugin-2.5.20.zip). In JTL unter Plugins hochladen. Danach das Template im Info-Tab einrichten.
- **Für die manuelle Dateikopie:** [michatheme-v5-jtl5-2.5.20.zip](https://github.com/MichaelGahnDESIGN/MichaThemeV5_JTL-Shop-5/releases/download/v2.5.20/michatheme-v5-jtl5-2.5.20.zip). Darin sind das Template, das Begleitplugin und das Notification Center. Die Plugins werden nicht von allein installiert.
- Zu beiden ZIPs gibt es eine `.sha256`-Datei (Prüfsumme) im [Release v2.5.20](https://github.com/MichaelGahnDESIGN/MichaThemeV5_JTL-Shop-5/releases/tag/v2.5.20). Das Plugin **MGD Suche** ist ein eigenes Paket und nicht in diesen ZIPs.

Neu in 1.6.0: Das Begleitplugin hat einen Reiter „Übersicht“ und eine Liste „Weitere Plugins“. Neu in 1.5.0: Das Begleitplugin meldet sich höchstens einmal am Tag bei theme.michael-gahn.de. So sehen wir, wie viele Shops es nutzen. Du kannst das abschalten (siehe „Datenschutz: Aktiv-Meldung“). Alle Änderungen stehen im [Changelog](CHANGELOG.md) · [Installation und Update](docs/INSTALL.md).

## Datenschutz: Aktiv-Meldung

Ab Version 1.5.0 meldet sich das Begleitplugin MichaThemeV5 bei theme.michael-gahn.de. Das passiert einmal beim Installieren, Aktivieren oder Aktualisieren. Danach höchstens einmal am Tag, und nur wenn jemand im JTL-Admin arbeitet. Im Shop (bei deinen Besuchern) passiert nichts.

**Was wird gesendet?** Nur diese fünf Dinge:

1. Plugin-Name (`michatheme-v5`)
2. Version (zum Beispiel `1.5.0`)
3. Shopsystem (`jtl5`)
4. Domain deines Shops
5. Eine zufällige Installations-ID (eine Zufallszahl, sie sagt nichts über dich aus)

Keine Kundendaten, keine Bestellungen, keine E-Mail-Adressen, keine Shop-Inhalte.

**So schaltest du es ab:**

1. JTL-Admin öffnen.
2. Plugins › MichaThemeV5 › Tab „Übersicht“ › Bereich „Installation melden“.
3. Den Haken bei „Installation bei Michael Gahn DESIGN melden“ entfernen.
4. Auf „Speichern“ klicken.

Danach wird nichts mehr gesendet, und der Eintrag bei uns wird gelöscht. Das Plugin und das Template funktionieren genauso weiter.

## Favicon (ab Version 1.5.1, Logo ab 1.5.2)

Das Favicon ist das kleine Bild im Browser-Tab.

- Ab Werk zeigt das Template das Michael-Gahn-DESIGN-Logo.
- Eigenes Favicon:
  1. JTL-Admin öffnen.
  2. Darstellung › Templates › MichaThemeV5 › Einstellungen.
  3. Im Abschnitt „Theme“ bei „Eigenes Favicon“ ein Bild hochladen (PNG oder JPG, am besten quadratisch, mindestens 192 × 192 Pixel).
  4. Speichern.
- Entfernst du dein eigenes Favicon wieder, erscheint automatisch wieder das Logo.
- Dein eigenes Favicon bleibt erhalten, wenn das Begleitplugin das Template aktualisiert.

## Funktionen

34 Free-Funktionen sind aufgeführt (fertig oder noch in Arbeit, den Stand zeigt die Liste). Dieses Repo enthält ausschließlich die kostenlosen Funktionen.
Die vollständige Liste mit Status steht in [`docs/FEATURES.md`](docs/FEATURES.md), offene Punkte in [`TODO.md`](TODO.md).

## Zusätzliche JTL-Shop-Plugins

- [`MGD Suche`](docs/MGD-SUCHE.md) – ergänzt die native JTL-Suche um datensparsame Merkmal-Hinweise, direkte Merkmalfilter und eine visuelle, zentral über theme.michael-gahn.de gepflegte Plugin-Kollektion im Backend.

## Installation

Getestet mit JTL-Shop 5.8.2. Bitte vorher eine Sicherung machen und zuerst in einem Test-Shop ausprobieren. Die Schritte stehen in [`docs/INSTALL.md`](docs/INSTALL.md).

**Glocke (Notification Center):** Standardmäßig aus. Sie erscheint nur, wenn zwei Dinge stimmen: Das Plugin `MichaThemeV5NotificationCenter` (Ordner `plugins/`) ist separat installiert und aktiv, und unter Einstellungen, Benachrichtigungen, Platzierung ist eine Platzierung gewählt. Ab Plugin-Version 2.1.2 legt es seine Tabellen selbst an und hat einen Bereich „Updates“. Meldungen schreibst Du im JTL-Admin im Plugin. Mehr dazu in [`docs/NOTIFICATION-CENTER.md`](docs/NOTIFICATION-CENTER.md).

## Aussehen (ab Version 0.3.0)

Hell: Weiß und Hellgrau. Dunkel: Anthrazit. Der Standard-Akzent ist Rot und lässt sich in den Theme-Einstellungen ändern. Rot steht nur bei bedienbaren Dingen (Kaufen-Button, Menüpunkt, Seitenzahl). Alle anderen Buttons sind neutral. Der Hell/Dunkel-Umschalter sitzt standardmäßig in der Kopfzeile.

## Farben und Colorpicker

Der Colorpicker ist ein Farbwähler. Er hat eine Farbfläche, einen Farbton-Regler und ein Feld für den HEX-Wert (zum Beispiel `#c8161a`) mit Kopieren-Knopf. Dazu kommt eine Palette für bis zu 12 gespeicherte Farben und eine Warnung, wenn Text auf deinen Farben schlecht lesbar wäre.

Eingebunden ist er in der Einstellungsseite des Plugins MichaThemeV5: bei WooCommerce ab Plugin 0.5.0, bei JTL-Shop 5 ab Plugin 0.5.1 und bei Shopware 6 im Admin-Modul ab 0.5.1. Dort gibt es 16 Farbfelder je Hell und Dunkel. Ohne Plugin wählst du die Akzentfarbe wie bisher aus der Liste oder als eigene Farbe (HEX-Wert) in den Theme-Einstellungen. Bei Shopify gibt es den Colorpicker nicht: Der Theme-Editor hat einen eigenen Farbwähler, und gespeicherte Paletten sind dort nicht möglich.

Ehrlich gesagt: Der Colorpicker wurde bisher nur in Test- und Demo-Umgebungen geprüft.

## Icon-Leiste in der Kopfzeile (ab Version 0.4.0)

Von links nach rechts: Hell/Dunkel-Schalter, Glocke, Merkliste, Favoriten, Konto, Warenkorb. Die Suche bleibt in der Mitte.

- **Hell/Dunkel-Schalter:** In der Kopfzeile nur ein Symbol (ohne Text). Den Ort ändern: Darstellung, Template, MichaThemeV5, Einstellungen, Bereich Farben, „Ort des Hell/Dunkel-Schalters“ (Header, Footer oder Benutzerkonto).
- **Glocke:** Kommt vom Plugin MichaThemeV5NotificationCenter. Standard ist aus. Sie erscheint nur mit aktivem Plugin, gewählter Platzierung „In der Icon-Leiste (Header)“ und mindestens einem echten Eintrag.
- **Merkliste:** Das ist die normale JTL-Wunschliste. Das Symbol erscheint nur, wenn etwas drauf liegt (und NOVA die Wunschliste zeigt: angemeldeter Kunde, in JTL eingeschaltet).
- **Favoriten:** Eine eigene Herz-Liste im Browser des Besuchers. Nichts geht an den Shop. Abschaltbar bei „Favoriten (Herz-Liste) anzeigen“ im Bereich Header.

Mehr dazu: [`docs/INSTALL.md`](docs/INSTALL.md).

## Plugin MichaThemeV5 (ab Version 0.5.1)

Das Plugin gibt dem Template eine übersichtliche Einstellungsseite. Es ist freiwillig: Das Template läuft auch ohne Plugin, dann stellst du alles wie bisher unter Darstellung, Template ein. Die Werte liegen am selben Ort wie die normalen Template-Einstellungen, es wird nichts umgezogen.

Das Plugin hat ab Version 1.6.0 diese Tabs: **Übersicht** (Info, Updates, Weitere Plugins, Schalter „Installation melden“), Einstellungen, Lizenzen, **Weitere Plugins**, Info und Demo-Inhalte. Die alten Tabs „Plugin-Empfehlungen“ und „Updates“ gibt es nicht mehr, ihr Inhalt steht in der Übersicht:

1. **Einstellungen**: oben die **Design-Presets** (Standard, Glas, Kompakt), ein Klick setzt mehrere Einstellungen, vorher wird gesichert. Darunter alle Optionen mit Suche. In der Gruppe „Eigene Farben“ stellst du 16 Farben getrennt für Hell und Dunkel ein, mit Farbwähler, Palette für 12 Farben und Warnung bei schlecht lesbarem Text. Leer heißt: Standard des Templates. Dazu kommt das Layout: **Kartenstil** (flach, mit Rahmen, mit Schatten), **Flächenstil** (einfarbig oder Glas) und **Inhaltsbreite** (schmal, normal, breit).
2. **Lizenzen**: Lizenzcode einfügen und prüfen. Ohne Code läuft alles in der Free-Version.
3. **Weitere Plugins** (früher „Plugin-Empfehlungen“): weitere Plugins von Michael Gahn DESIGN. Es wird nichts automatisch installiert.
4. **Info**: Versionen, Template einrichten (mit Rückfrage und ZIP-Sicherung), Sicherung der Einstellungen und Changelog.

Die Schritte zum Installieren stehen in [`docs/INSTALL.md`](docs/INSTALL.md). Das Theme und sein Begleitplugin sind im eigenen Demo-Shop mit JTL-Shop 5.8.2 nativ installiert und aktualisiert. Die aktuelle Hell-/Dunkelkorrektur wurde dort im Browser geprüft. [Prüfumfang, Ergebnisse und verbleibende Grenzen](docs/HELL-DUNKEL-PRUEFUNG.md).

## Demo-Inhalte (ab Version 0.6.0)

Das Plugin kann 16 Beispielartikel in 4 Kategorien mit 48 Platzhalterbildern anlegen. Nach dem Plugin-Update gibt es dafür im Plugin-Menü den Tab **Demo-Inhalte**. Per Konsole geht es auch: `php plugins/MichaThemeV5/src/Generated/demo-cli.php import`, `status` oder `remove` (mit `--yes` ohne Rückfrage).

Entfernen löscht nur markierte Demo-Einträge. Vor der Nutzung bitte ein Backup des Shops machen. Ehrlich gesagt: per Konsole auf JTL-Shop 5.8.0 erprobt, die Backend-Seite noch nicht im Admin geprüft.

## Updates

Der Bereich **Updates** steht im Tab **Übersicht** (bis 1.5.x war es ein eigener Tab). Dort siehst du, ob es eine neue Version gibt. Es wird **nie** etwas automatisch installiert.

So geht es, Schritt für Schritt:

1. Öffne im Backend Plugins, MichaThemeV5, Tab **Übersicht**, Bereich „Updates“.
2. Setze das Häkchen bei „Update-Prüfung einschalten“ und klicke auf Speichern. Ohne dieses Häkchen fragt das Plugin nie nach Updates.
3. Oder klicke auf „Jetzt nach Updates suchen“. Das gilt nur für diese eine Abfrage.
4. Gibt es ein Update, setze das Häkchen bei der Bestätigung und klicke auf „Paket herunterladen und prüfen“.
5. Das Plugin prüft Signatur, Prüfsumme und Inhalt des Pakets. Es packt nichts aus und ändert keine Dateien im Plugin-Ordner.
6. Klicke auf „Geprüftes Paket als ZIP speichern“ und mache eine Datensicherung deines Shops.
7. Lade die ZIP-Datei selbst in der JTL-Pluginverwaltung hoch. Dort macht JTL das Update.

Was dabei an den Update-Server von Michael Gahn DESIGN geht: die IP-Adresse deines Servers. Keine Besucher-, Kunden- oder Bestelldaten.

Wer darf das? Wer in JTL das Recht für die Pluginverwaltung hat.

So arbeitet der Update-Kanal:

- Der Update-Kanal arbeitet im einfachen Modus: Eine kleine Textdatei auf theme.michael-gahn.de (`plugin-updates/michatheme-v5.json`) nennt Version und SHA-256-Prüfsumme, das ZIP kommt von GitHub, die Prüfsumme wird beim Download nachgerechnet. Das ist eine Prüfsumme, keine Signatur.
- Die signierte Variante (mit Schlüsseln in `update/root-keys.json`) ist vorbereitet, aber noch nicht aktiv.

Der Code des Update Clients liegt in `plugins/MichaThemeV5/src/Update` und wird automatisch erzeugt. Bitte nicht von Hand ändern. Der Test dazu: `php tests/update-smoke.php`.

## Weitere Funktionen (Pro)

Dieses Repo enthält nur die kostenlosen Funktionen (Free). Pro-Funktionen und Erweiterungen werden separat und privat ausgeliefert und sind nicht Teil dieses Repos; Informationen, Kauf und Verwaltung unter https://theme.michael-gahn.de (Konto erforderlich).

## Rechtliches

Alle rechtlichen Angaben sind technische Hinweise zum Stand der Erstellung und keine Rechtsberatung. Vor Veröffentlichung von einer Anwältin oder einem Anwalt prüfen lassen.

<!-- MGD-RELATED:START -->
## Skill-Empfehlungen

## Verwandte MGD Projekte

<details><summary>Alle MGD-Skills und Werkzeuge anzeigen</summary>

| Projekt | Befehl | Wofür |
|---|---|---|
| [MGD_Todo_SKILL](https://github.com/MichaelGahnDESIGN/MGD_Todo_SKILL) | `/todo` | Aufgabenliste in einer HTML-Datei, dazu /board, /wissen, /fragenkatalog, /prozesse |
| [MGD_DEV_SKILL](https://github.com/MichaelGahnDESIGN/MGD_DEV_SKILL) | `/dev` | Release, Sync, Backup, Cleanup, Tests und Wissensdokumentation |
| [MGD_Autopilot_SKILL](https://github.com/MichaelGahnDESIGN/MGD_Autopilot_SKILL) | `/autopilot` | Projektziele sicher unbeaufsichtigt abarbeiten |
| [MGD_Backup_SKILL](https://github.com/MichaelGahnDESIGN/MGD_Backup_SKILL) | `/backup` | Backups lokal, NAS und Cloud mit Prüfsummen |
| [MGD_AI-Thread](https://github.com/MichaelGahnDESIGN/MGD_AI-Thread) | `/thread` | Ehrliche Übergabe, bevor das Kontextfenster voll ist |
| [MGD_ProjectClean_SKILL](https://github.com/MichaelGahnDESIGN/MGD_ProjectClean_SKILL) | `/projectclean` | Abschluss und Aufräumen: Version, Tests, Commit, Doku, Backup |
| [MGD_Living-Documentation](https://github.com/MichaelGahnDESIGN/MGD_Living-Documentation) | `/doku` | Lebendige Dokumentation: keine Entscheidung geht verloren |
| [MGD_BugReport_SKILL](https://github.com/MichaelGahnDESIGN/MGD_BugReport_SKILL) | `/bugreport` | Handbuch für Bug-Reports, Feedback und QA in Apps |
| [MGD_AI-PlayTest_SKILL](https://github.com/MichaelGahnDESIGN/MGD_AI-PlayTest_SKILL) | `/playtest` | Test aus Nutzerperspektive für KI-gebaute Funktionen |
| [MGD_AI-Testaccount_SKILL](https://github.com/MichaelGahnDESIGN/MGD_AI-Testaccount_SKILL) | `/testaccount` | Testkonten per Plus-Adresse mit klaren Sicherheitsregeln |
| [MGD_Software-Updater_SKILL](https://github.com/MichaelGahnDESIGN/MGD_Software-Updater_SKILL) | `/software-updater` | Update-Systeme planen und umsetzen |
| [MGD_Divi5-Dev_SKILL](https://github.com/MichaelGahnDESIGN/MGD_Divi5-Dev_SKILL) | `/divi` | WordPress und Divi 5: Animationen, Plugins, Child-Themes |
| [MGD_JTL-OPC_SKILL](https://github.com/MichaelGahnDESIGN/MGD_JTL-OPC_SKILL) | `/jtl-opc` | JTL-Shop-5-Seiten im OnPage Composer automatisch befüllen |
| [MGD-SEO](https://github.com/MichaelGahnDESIGN/MGD-SEO) | `/seo` | SEO-Skill mit lokalem Prüfkern |
| [MGD-Motion-Graphics-Video-Skill](https://github.com/MichaelGahnDESIGN/MGD-Motion-Graphics-Video-Skill) | `/mgd-video` | Reels, YouTube, Werbefilme und Animationen |
| [MGD-Foundry-VTT_Skill](https://github.com/MichaelGahnDESIGN/MGD-Foundry-VTT_Skill) | `/vttl-notizbuch` | Foundry VTT und D&D-Notizbücher |
| [MGD_AI-Basic-Projektordner_TOOL](https://github.com/MichaelGahnDESIGN/MGD_AI-Basic-Projektordner_TOOL) | `Vorlage` | Projektordner für ChatGPT Codex, Cowork und Claude Code |
| [MGD_Docker_Projektbuilder](https://github.com/MichaelGahnDESIGN/MGD_Docker_Projektbuilder) | `Generator` | Docker-Plattform-Gerüste aus sechs Fragen |
| [MGD_Claude-Codex_MCP](https://github.com/MichaelGahnDESIGN/MGD_Claude-Codex_MCP) | `MCP` | Lokales MCP für Aufgaben, Chat und Übergaben zwischen KI-Agenten |

</details>

Mit `/skill-update` (im Todo-Skill) holst du alle lokal installierten MGD-Skills auf den neuesten Stand.
<!-- MGD-RELATED:END -->

Alle MGD-Plugins für WordPress, Shopware, JTL und Shopify findest du im Katalog: [theme.michael-gahn.de/plugins](https://theme.michael-gahn.de/plugins).

<!-- MGD-USAGE-SUPPORT:START -->
> [!CAUTION]
> **Nutzung auf eigene Gefahr**
>
> Die Nutzung dieses Projekts erfolgt auf eigene Verantwortung. Prüfe Funktionen, Anleitungen und Ergebnisse für deinen konkreten Einsatzzweck und sichere betroffene Daten vor Änderungen. Tests und Beispiele können nicht alle Systemumgebungen und Anwendungsfälle abdecken.

> [!TIP]
> **Support durch Michael Gahn DESIGN**
>
> Unterstützung bei Einrichtung, individuellen Anpassungen und Fehleranalyse erhältst du bei [Michael Gahn DESIGN](https://michael-gahn.de/kontakt/) oder per E-Mail an [Anfrage@Michael-Gahn.de](mailto:Anfrage@Michael-Gahn.de). Der Support kann kostenpflichtig sein; Umfang und Kosten werden vorab abgestimmt.
<!-- MGD-USAGE-SUPPORT:END -->

<!-- MGD-LEGAL -->
---

## Lizenz

Alle Rechte vorbehalten, Copyright (c) 2026 Michael Gahn DESIGN (siehe Datei [`LICENSE`](LICENSE)). Das Theme ist kein Open Source.

- Alle Rechte vorbehalten heißt: Was nicht ausdrücklich erlaubt ist, ist ohne Rückfrage nicht erlaubt, zum Beispiel Weitergeben, Verkaufen oder verändert Veröffentlichen. Wer das Theme in einem Shop einsetzen möchte, fragt bitte vorher kurz nach.
- Die mitgelieferten Schriften stehen unter der SIL Open Font License (OFL). Die Lizenztexte liegen im Ordner `templates/MichaThemeV5/mt/fonts` (Dateien `LICENSE-*.txt`).
- JTL-Shop und das Eltern-Template NOVA gehören nicht zu diesem Repo und behalten ihre eigenen Lizenzen. Das Gleiche gilt für anderen Fremdcode.

Das ist keine Rechtsberatung; die Lizenzfrage wird noch rechtlich geprüft.

## Impressum

**Angaben gemäß § 5 DDG (Digitale-Dienste-Gesetz)**

Michael Gahn DESIGN  
Michael Gahn  
Dr.-Theodor-Brugsch Str. 12  
08529 Plauen  
Sachsen  
Deutschland

Tel.: +49 (0) 151 59156639  
E-Mail: Anfrage@Michael-Gahn.de

Umsatzsteuer-Identifikationsnummer gemäß § 27 a Umsatzsteuergesetz:  
Ust-ID: DE288143343

Wir sind zur Teilnahme an einem Streitbeilegungsverfahren vor einer Verbraucherschlichtungsstelle weder verpflichtet noch bereit.

**Redaktionell verantwortlich:**

Michael Gahn DESIGN  
Michael Gahn  
Dr.-Theodor-Brugsch Str. 12  
08529 Plauen  
Sachsen  
Deutschland

Tel.: +49 (0) 151 59156639  
E-Mail: Anfrage@Michael-Gahn.de
<!-- /MGD-LEGAL -->


## Lizenzvertrag und Dienste (Entwurf)

Dieses Produkt ist proprietär und steht unter dem **MGD-Lizenzvertrag**: https://theme.michael-gahn.de/lizenzvertrag (ab Veröffentlichung). Updates und Support: Konto auf https://theme.michael-gahn.de, Bedingungen unter /nutzungsbedingungen. Die kostenlosen Funktionen laufen auch ohne Konto weiter.

_Entwurf, anwaltlich zu prüfen._
