<?php

declare(strict_types=1);

namespace Plugin\MichaThemeV5NotificationCenter\Kit\Platform\Jtl;

use Plugin\MichaThemeV5NotificationCenter\Kit\Install\JsonFileStore;
use Plugin\MichaThemeV5NotificationCenter\Kit\Config\ConfigStore;

// Snapshots als Datei im Datenordner. Plugins mit eigener Tabelle erben davon und machen nur values()/save()
abstract class ConfigSnapshotStore implements ConfigStore
{
    public function __construct(private readonly string $snapFile)
    {
    }

    public function snapshots(): array
    {
        $d = (new JsonFileStore($this->snapFile))->load();

        return is_array($d['list'] ?? null) ? array_values($d['list']) : [];
    }

    public function saveSnapshots(array $snapshots): bool
    {
        try {
            (new JsonFileStore($this->snapFile))->save(['list' => $snapshots]);
            // leise kaputt (json) merkt man nur beim Zurücklesen
            return count($this->snapshots()) === count($snapshots);
        } catch (\Throwable) {
            return false;
        }
    }
}
