# Datenschutz: MGD Notification Center (JTL-Shop 5)

**Entwurf, bitte anwaltlich prüfen lassen.** Grundlage ist nur der Programmcode. Was auf den Gegenstellen (Servern) passiert, wurde nicht geprüft.

## Kurz gesagt

- Meldungen können an alle oder an einzelne Kunden gerichtet sein.
- Die Daten liegen in deiner Shop-Datenbank.
- **Die Meldungen bleiben auch nach dem Deinstallieren erhalten.**
- Die Meldung „Installation melden“ an theme.michael-gahn.de ist **ab Werk eingeschaltet**.

## Welche Daten werden gespeichert?

| Daten | Wo |
|---|---|
| Titel, Text, Linkziel, Zeitpunkte einer Meldung | Tabelle `xplugin_mgd_notifications` |
| Kundennummer (interne ID), gelesen am, ausgeblendet am | Tabelle `xplugin_mgd_notification_recipients` |
| Installations-ID, Schlüssel, Zwischenspeicher | Dateien im Ordner `templates_c` |

Beim Anlegen einer persönlichen Meldung kann der Kunde über seine E-Mail-Adresse gesucht werden. Gespeichert wird nur die interne Kundennummer. Was du in Titel und Text schreibst, liegt so in der Datenbank.

## Was passiert beim Deinstallieren?

- Der Eintrag auf der Plattform wird gelöscht (wenn sie erreichbar ist).
- Die beiden Meldungs-Tabellen werden **absichtlich nicht gelöscht**. Wenn du sie loswerden willst, musst du sie selbst entfernen (vorher sichern).
- Wählst du „Daten löschen“, werden Datenordner und Katalogbilder entfernt.

## Was geht wohin?

Die Meldungen und Kundendaten bleiben laut Code im Shop. Vom Server deines Shops gehen folgende Verbindungen aus:

| Zweck und Zeitpunkt | Ziel-Adresse | Gesendete Angaben |
|---|---|---|
| Installation melden: beim Installieren, Aktivieren, Aktualisieren, dann höchstens 1x am Tag in der Verwaltung | `https://theme.michael-gahn.de/api/v1/updates/mgd-notification-center.json` | Installations-ID, Shopsystem, Shop-Domain, Plugin-Version, später zusätzlich der vergebene Schlüssel |
| Abmelden: Schalter aus oder Deinstallation | `https://theme.michael-gahn.de/api/v1/installs` | Produktname, Installations-ID, Schlüssel |
| Update-Prüfung | `https://theme.michael-gahn.de/plugin-updates/mgd-notification-center.json` | keine Shopdaten |
| Update herunterladen, nur auf Klick | github.com | keine Shopdaten |
| Liste „Weitere Plugins“ samt Bildern | `https://theme.michael-gahn.de/api/v1/recommendations/jtl5.json` | keine Shopdaten |
| Konto verbinden: Statusabfrage, Verbinden und Trennen | `https://theme.michael-gahn.de/api/connect/…` | Produktname, Installations-ID, Schlüssel. Beim Verbinden ruft die Plattform zur Bestätigung deinen Shop auf. |

Eine Lizenzprüfung und eine Feedback-Funktion wurden für dieses Plugin im Code nicht gefunden.

**Abschalten:** In der Verwaltung des Plugins den Schalter „Installation melden“ ausschalten.

## Cookies und Browser-Speicher

- Shop-Besucher: Im Browser (localStorage) werden Kennungen gelesener oder ausgeblendeter Meldungen gemerkt. Beim Markieren wird das übliche Sitzungs-Token von JTL-Shop mitgeschickt.

## Textbaustein für die Datenschutzerklärung

> **Mitteilungen im Shop**
> Verantwortlich ist [Name und Anschrift]. Wir zeigen Mitteilungen in unserem Shop an. Bei Mitteilungen an angemeldete Kunden speichern wir Ihre Kundennummer sowie, wann Sie eine Mitteilung gelesen oder ausgeblendet haben. Ihr Browser merkt sich außerdem lokal, welche allgemeinen Mitteilungen Sie schon gesehen haben. Speicherdauer: [Dauer oder Löschregel]. Rechtsgrundlage: [bitte prüfen lassen].

## Nicht geprüft

- Speicherdauer, Protokolle und Empfänger auf theme.michael-gahn.de und github.com.
- Ob beim Löschen eines Kundenkontos die Meldungen mitgelöscht werden. Im geprüften Code wurde dafür nichts gefunden.
- Fassung 1.31 des gemeinsamen Grundbausteins: Felder an der Fassung 1.25 abgelesen, hier nicht einzeln nachgeprüft.
