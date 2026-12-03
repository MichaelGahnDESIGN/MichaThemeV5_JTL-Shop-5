<?php

declare(strict_types=1);

// Suchfeld Breite Test, läuft ohne JTL
require __DIR__ . '/../src/Search/SearchConfig.php';

use Plugin\MGDSucheJTLShop\Search\SearchConfig;

$fails = 0;
function width(mixed $value): int
{
    $plugin = new class ($value) {
        public function __construct(private mixed $v) {}
        public function getConfig(): object
        {
            return new class ($this->v) {
                public function __construct(private mixed $v) {}
                public function getValue(string $k): mixed { return $k === 'mgd_search_max_width' ? $this->v : null; }
            };
        }
    };

    return (new SearchConfig($plugin))->maximumWidth();
}

foreach ([[null, 600], ['', 600], ['abc', 600], ['600', 600], ['900', 900], ['0', 0], ['-5', 0], ['50', 200], ['99999', 2000]] as [$in, $want]) {
    $got = width($in);
    echo ($got === $want ? 'OK   ' : 'FAIL ') . var_export($in, true) . " > $got (soll $want)\n";
    $fails += $got === $want ? 0 : 1;
}
$info = (string) file_get_contents(__DIR__ . '/../info.xml');
$ok = preg_match('#<Setting type="number" initialValue="600"[^>]*>.*?<ValueName>mgd_search_max_width</ValueName>#s', $info) === 1;
echo ($ok ? 'OK   ' : 'FAIL ') . "info.xml Standard 600\n";
exit($fails === 0 && $ok ? 0 : 1);
