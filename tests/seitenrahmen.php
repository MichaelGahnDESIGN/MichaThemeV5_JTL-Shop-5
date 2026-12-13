<?php

declare(strict_types=1);

// Theme Tabs haben denselben Kopf wie die Baukasten Seiten (Logo-Kachel, Titel, Satz, Hell/Dunkel), nur einmal
define('PFAD_ROOT', __DIR__ . '/');
require dirname(__DIR__) . '/plugins/MichaThemeV5/src/autoload.php';

use Plugin\MichaThemeV5\Admin\Page;

$fails = 0;
$ok = static function (string $n, bool $c) use (&$fails): void { echo ($c ? 'OK   ' : 'FEHL ') . $n . "\n"; $fails += $c ? 0 : 1; };

$html = Page::frameTab('Einstellungen', 'Farben <&> Schrift', '<p id="inhalt">Inhalt</p>');
$ok('ein Kopf mit Logo-Kachel', substr_count($html, '<header') === 1 && substr_count($html, '<svg class="mgd-tools-mark mgd-ui-mark"') === 1);
$ok('Titel + Satz escaped, mit Version', str_contains($html, '<h1>MichaThemeV5 Einstellungen</h1>') && preg_match('~<p>Farben &lt;&amp;&gt; Schrift\. Version \d+\.\d+\.\d+</p>~', $html) === 1);
$ok('Hell/Dunkel Umschalter im Kopf', preg_match('~<header[^>]*>.*?class="mgd-ui-mode.*?</header>~s', $html) === 1);
// ab Kit 1.24.0 hängt hinter dem Rahmen ein kleines Script (Busy-Knopf)
$ohneScript = preg_replace('~<script>(?:(?!<script>).)*</script>$~s', '', $html);
$ok('Inhalt im Rahmen hinter dem Kopf', str_contains($html, '<div class="mt-frame mgd-ui">') && strpos($html, 'id="inhalt"') > strpos($html, '</header>') && str_ends_with($ohneScript, '</div>'));
exit($fails === 0 ? 0 : 1);
