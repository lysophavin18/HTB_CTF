<?php

namespace Joomla\Plugin\System\Gatehouse\Extension;

use Joomla\CMS\Event\Application\AfterInitialiseEvent;
use Joomla\CMS\Event\Application\AfterRouteEvent;
use Joomla\CMS\Plugin\CMSPlugin;
use Joomla\Event\SubscriberInterface;
use Joomla\Plugin\System\Gatehouse\Workflow\GatehouseRepository;
use Joomla\Plugin\System\Gatehouse\Workflow\GatehouseRenderer;

\defined('_JEXEC') or die;

final class Gatehouse extends CMSPlugin implements SubscriberInterface
{
    public static function getSubscribedEvents(): array
    {
        return [
            'onAfterInitialise' => 'onAfterInitialise',
            'onAfterRoute' => 'onAfterRoute',
        ];
    }

    public function onAfterRoute(AfterRouteEvent $event): void
    {
        $app = $event->getApplication();

        if (!$this->isAdminImportContext($app)) {
            return;
        }

        $ledger = $app->getInput()->getRaw('ledger', '');

        if (!is_string($ledger) || trim($ledger) === '') {
            return;
        }

        (new GatehouseRepository())->importMonthlyLedger($ledger);
    }

    public function onAfterInitialise(AfterInitialiseEvent $event): void
    {
        $app = $event->getApplication();
        $screen = $this->screen($app);

        if ($screen === '') {
            return;
        }

        $app->setHeader('Content-Type', 'text/html; charset=utf-8', true);

        $renderer = new GatehouseRenderer();

        if ($screen !== 'board' && $this->isGuest($app)) {
            echo $renderer->locked();

            $app->close();

            return;
        }

        echo $renderer->render($screen);

        $app->close();
    }

    private function screen($app): string
    {
        if ($app->getName() !== 'site') {
            return '';
        }

        $input = $app->getInput();
        $screen = $input->getCmd('provision', '');

        if (in_array($screen, ['dispatch', 'save'], true)) {
            return $screen;
        }

        if ($screen === '' && $input->getCmd('option', '') === '' && in_array($this->requestPath($app), ['/', '/index.php'], true)) {
            return 'board';
        }

        return '';
    }

    private function isAdminImportContext($app): bool
    {
        if (!$app->isClient('administrator')) {
            return false;
        }

        $input = $app->getInput();

        return $input->getCmd('option') === 'com_provision'
            && $input->getCmd('view') === 'dispatch'
            && $input->getCmd('task') === 'ledger.import';
    }

    private function isGuest($app): bool
    {
        $user = method_exists($app, 'getIdentity') ? $app->getIdentity() : null;

        return $user === null || (bool) $user->guest;
    }

    private function requestPath($app): string
    {
        $uri = $app->getInput()->server->getString('REQUEST_URI', '/');
        $path = parse_url($uri, PHP_URL_PATH);

        return is_string($path) && $path !== '' ? $path : '/';
    }
}
