<?php
declare(strict_types=1);
namespace Plugin\MichaThemeV5NotificationCenter;

use JTL\Events\Dispatcher;
use JTL\Helpers\Form;
use JTL\Plugin\Bootstrapper;
use JTL\Session\Frontend;
use JTL\Shop;
use Plugin\MichaThemeV5NotificationCenter\Kit\Platform\Jtl\Setup;

/** Registriert das Paket. Geschäftslogik liegt in der Bridge und nie im Theme. */
final class Bootstrap extends Bootstrapper
{
    public function boot(Dispatcher $dispatcher): void
    {
        parent::boot($dispatcher);
        // Konto verbinden: Domain-Prüfung /?mgd_verify=… beantworten (Baukasten 1.20)
        // eigenes try, darf den Shop nie umwerfen
        try {
            Setup::answerVerify();
        } catch (\Throwable) {
            // egal, Shop läuft weiter
        }
        // Theme prüft class_exists(..., false), darum hier immer laden
        require_once __DIR__ . '/src/NotificationBridge.php';
        require_once __DIR__ . '/src/NotificationActions.php';
        try {
            $config = $this->getPlugin()->getConfig();
            NotificationBridge::configure((int) ($config->getValue('mgd_nc_visible_limit') ?: 5), (string) ($config->getValue('mgd_nc_icon') ?: 'bell'));
        } catch (\Throwable) {
            // Standardwerte bleiben
        }
        // Anmeldung max 1x am Tag, nur im Admin
        if (Setup::isBackend()) {
            $this->kit()?->ping();
        }
        // Gelesen/Ausblenden übers JTL-IO, nur mit gültigem Token
        $dispatcher->listen('shop.hook.' . \HOOK_IO_HANDLE_REQUEST, static function (array $args): void {
            // nicht doppelt anmelden, sonst wirft JTL eine Exception
            if ($args['io']->exists('mgdNotificationAction')) {
                return;
            }
            $args['io']->register('mgdNotificationAction', static function (string $action = '', int|string $id = 0, string $token = ''): array {
                if (!Form::validateToken($token)) {
                    return ['success' => false, 'error' => 'token'];
                }
                $customerId = (int) (Frontend::getCustomer()->getID() ?? 0);
                $count = NotificationActions::handle(Shop::Container()->getDB(), $customerId, $action, (int) $id);

                return $count === null ? ['success' => false] : ['success' => true, 'count' => $count];
            });
        });
    }

    public function installed(): void
    {
        parent::installed();
        $this->kit()?->ping(true);
    }

    public function enabled(): void
    {
        parent::enabled();
        $this->kit()?->ping(true);
    }

    public function updated($oldVersion, $newVersion): void
    {
        parent::updated($oldVersion, $newVersion);
        // JTL hat hier noch die alte Version gespeichert
        $this->kit(array('version' => (string) $newVersion))?->ping(true);
    }

    public function uninstalled(bool $deleteData = true): void
    {
        // Eintrag auf der Plattform löschen
        try {
            $this->kit()?->uninstall($deleteData);
        } catch (\Throwable) {
            // egal
        }
        parent::uninstalled($deleteData);
    }

    // Tabs Übersicht und Weitere Plugins: adminmenu/*.php rufen Setup::renderTab( ... ) auf
    // Baukasten, null wenn was fehlt - darf nie was kaputt machen
    private function kit(array $extra = []): ?object
    {
        try {
            return Setup::forShop($this->getPlugin(), $extra + array('legacyFolders' => array('mgd_notification_center_update')));
        } catch (\Throwable) {
            return null;
        }
    }
}
