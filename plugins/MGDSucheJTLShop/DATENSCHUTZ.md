# Datenschutz: MGD Suche (JTL-Shop 5)

**Entwurf, bitte anwaltlich prüfen lassen.** Grundlage ist nur der Programmcode. Was auf den Gegenstellen (Servern) passiert, wurde nicht geprüft.

## Kurz gesagt

- Im geprüften Code wurde kein Speichern und kein Weitersenden von Suchbegriffen an andere Anbieter gefunden. Die Suche selbst führt JTL-Shop aus.
- Die Meldung „Installation melden“ an theme.michael-gahn.de ist **ab Werk eingeschaltet**.

## Welche Daten werden gespeichert?

| Daten | Wo |
|---|---|
| Deine Einstellungen für die Suche | Plugin-Einstellungen in der Shop-Datenbank |
| Zufällige Installations-ID, Schlüssel, Zeitpunkt der letzten Meldung, Zwischenspeicher | Dateien im Ordner `templates_c` |
| Zwischengespeicherte Plugin-Liste und Bilder | Shop und `mediafiles/mgd-kit-catalog` |

Eigene Datenbanktabellen wurden nicht gefunden. JTL-Shop kann Suchanfragen selbst speichern, das gehört nicht zu diesem Plugin.

## Was passiert beim Deinstallieren?

- Der Eintrag auf der Plattform wird gelöscht (wenn sie erreichbar ist).
- Wählst du „Daten löschen“: Datenordner und Katalogbilder werden entfernt.
- Wählst du „Daten behalten“: die Daten bleiben im Shop.

## Was geht wohin?

Alle Verbindungen in dieser Tabelle startet der Server deines Shops. Die Gegenstelle sieht dabei technisch bedingt die IP-Adresse des Servers und eine Programmkennung.

| Zweck und Zeitpunkt | Ziel-Adresse | Gesendete Angaben |
|---|---|---|
| Installation melden: beim Installieren, Aktivieren, Aktualisieren, dann höchstens 1x am Tag in der Verwaltung | `https://theme.michael-gahn.de/api/v1/updates/mgd-suche.json` | Installations-ID, Shopsystem, Shop-Domain, Plugin-Version, später zusätzlich der vergebene Schlüssel |
| Abmelden: Schalter aus oder Deinstallation | `https://theme.michael-gahn.de/api/v1/installs` | Produktname, Installations-ID, Schlüssel |
| Update-Prüfung | `https://theme.michael-gahn.de/plugin-updates/mgd-suche.json` | keine Shopdaten |
| Update herunterladen, nur auf Klick | github.com | keine Shopdaten |
| Plugin-Liste | `https://theme.michael-gahn.de/api/catalog/plugins.json` und `…/api/v1/recommendations/jtl5.json` | keine Shopdaten |
| Konto verbinden: Statusabfrage, Verbinden und Trennen | `https://theme.michael-gahn.de/api/connect/…` | Produktname, Installations-ID, Schlüssel. Beim Verbinden ruft die Plattform zur Bestätigung deinen Shop auf. |

Eine Lizenzprüfung und eine Feedback-Funktion wurden für dieses Plugin im Code nicht gefunden.

**Abschalten:** In der Verwaltung des Plugins den Schalter „Installation melden“ ausschalten.

## Cookies und Browser-Speicher

- Shop-Besucher: Im Plugin-Code wurden keine Cookies und kein Browser-Speicher gefunden.

## Textbaustein für die Datenschutzerklärung

> **Suche im Shop**
> Verantwortlich ist [Name und Anschrift]. Wenn Sie in unserem Shop suchen, verarbeitet unser Shopsystem Ihre Eingabe, um passende Ergebnisse anzuzeigen. Die Sucherweiterung übermittelt Ihre Suchbegriffe nicht an ihren Anbieter. Angaben zur Speicherung von Suchanfragen durch das Shopsystem: [ergänzen].

## Nicht geprüft

- Speicherdauer, Protokolle und Empfänger auf theme.michael-gahn.de und github.com.
- Speicherung von Suchanfragen durch JTL-Shop selbst.
- Fassung 1.24 des gemeinsamen Grundbausteins: Felder an der Fassung 1.25 abgelesen, hier nicht einzeln nachgeprüft.
