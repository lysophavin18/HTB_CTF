<?php

namespace Joomla\Plugin\System\Gatehouse\Workflow;

\defined('_JEXEC') or die;

final class GatehouseRepository
{
    private const DEFAULT_MONTHS = [
        ['slug' => 'october-2025', 'label' => 'October 2025', 'packages' => 2140],
        ['slug' => 'november-2025', 'label' => 'November 2025', 'packages' => 2320],
        ['slug' => 'december-2025', 'label' => 'December 2025', 'packages' => 2480],
        ['slug' => 'january-2026', 'label' => 'January 2026', 'packages' => 2560],
        ['slug' => 'february-2026', 'label' => 'February 2026', 'packages' => 2380],
        ['slug' => 'march-2026', 'label' => 'March 2026', 'packages' => 2190],
        ['slug' => 'april-2026', 'label' => 'April 2026', 'packages' => 2070],
        ['slug' => 'may-2026', 'label' => 'May 2026', 'packages' => 1940],
        ['slug' => 'june-2026', 'label' => 'June 2026', 'packages' => 1810],
    ];

    private const SUPPLY_MIX = [
        ['cargo_type' => 'Grain sacks', 'ratio' => 0.20],
        ['cargo_type' => 'Flour barrels', 'ratio' => 0.12],
        ['cargo_type' => 'Bean sacks', 'ratio' => 0.10],
        ['cargo_type' => 'Root vegetable crates', 'ratio' => 0.09],
        ['cargo_type' => 'Salted fish casks', 'ratio' => 0.07],
        ['cargo_type' => 'Clean water barrels', 'ratio' => 0.08],
        ['cargo_type' => 'Lamp oil barrels', 'ratio' => 0.05],
        ['cargo_type' => 'Coal baskets', 'ratio' => 0.10],
        ['cargo_type' => 'Firewood bundles', 'ratio' => 0.08],
        ['cargo_type' => 'Wool blankets', 'ratio' => 0.06],
        ['cargo_type' => 'Medicine crates', 'ratio' => 0.03],
        ['cargo_type' => 'Soap bundles', 'ratio' => 0.02],
    ];

    public function monthlyGoods(): array
    {
        return $this->storedMonthlyGoods() ?: $this->defaultMonthlyGoods();
    }

    private function defaultMonthlyGoods(): array
    {
        $months = [];

        foreach (self::DEFAULT_MONTHS as $month) {
            $months[] = [
                'slug' => $month['slug'],
                'label' => $month['label'],
                'summary' => 'Completed',
                'items' => $this->itemsFromPackageCount((int) $month['packages'], 'Delivered'),
            ];
        }

        return $months;
    }

    public function importMonthlyLedger(string $ledger): array
    {
        if (trim($ledger) === '') {
            return $this->result('rejected', 'FAILED', 'Update could not be processed.');
        }

        $data = @unserialize($ledger);

        if (!is_array($data)) {
            return $this->result('rejected', 'FAILED', 'Update could not be processed.');
        }

        return $this->importMonthlyRecords($data);
    }

    public function importMonthlyForm(array $request): array
    {
        $labels = $request['month'] ?? [];
        $packages = $request['packages'] ?? [];

        if (!is_array($labels) || !is_array($packages)) {
            return $this->result('rejected', 'FAILED', 'Update could not be processed.');
        }

        $records = [];

        foreach ($labels as $index => $label) {
            $records[] = [
                'month' => (string) $label,
                'packages' => (int) ($packages[$index] ?? 0),
            ];
        }

        return $this->importMonthlyRecords($records);
    }

    private function importMonthlyRecords(array $records): array
    {
        $months = $this->normalizeMonthlyGoods($records);

        if ($months === []) {
            return $this->result('rejected', 'FAILED', 'No valid month records were submitted.');
        }

        $this->saveMonthlyGoods($months);

        return $this->result('accepted', 'UPDATED', count($months) . ' month records updated.');
    }

    private function clean(string $value): string
    {
        $value = str_replace("\0", '', $value);
        $value = preg_replace('/[\r\n\t]+/', ' ', $value) ?? $value;

        return trim(substr($value, 0, 180));
    }

    private function storedMonthlyGoods(): array
    {
        $path = $this->monthlyGoodsPath();

        if (!is_file($path)) {
            return [];
        }

        $contents = file_get_contents($path);
        $data = is_string($contents) ? json_decode($contents, true) : null;

        return is_array($data) ? $this->normalizeMonthlyGoods($data) : [];
    }

    private function saveMonthlyGoods(array $months): void
    {
        $path = $this->monthlyGoodsPath();
        $dir = dirname($path);

        if (!is_dir($dir)) {
            @mkdir($dir, 0755, true);
        }

        @file_put_contents($path, json_encode($months, JSON_PRETTY_PRINT | JSON_UNESCAPED_SLASHES), LOCK_EX);
    }

    private function normalizeMonthlyGoods(array $source): array
    {
        $months = [];

        foreach ($source as $entry) {
            if (!is_array($entry)) {
                continue;
            }

            $label = $this->clean((string) ($entry['month'] ?? $entry['label'] ?? ''));

            if ($label === '') {
                continue;
            }

            $packages = $entry['packages'] ?? null;
            $items = [];

            if ($packages !== null) {
                $items = $this->itemsFromPackageCount(max(0, (int) $packages));
            } elseif (isset($entry['items']) && is_array($entry['items'])) {
                foreach ($entry['items'] as $item) {
                    if (!is_array($item)) {
                        continue;
                    }

                    $cargoType = $this->clean((string) ($item['cargo_type'] ?? 'Supply packages'));

                    $items[] = [
                        'cargo_type' => $cargoType !== '' ? $cargoType : 'Supply packages',
                        'units' => max(0, (int) ($item['units'] ?? 0)),
                        'status' => $this->clean((string) ($item['status'] ?? 'Received')) ?: 'Received',
                    ];
                }
            }

            if ($items === []) {
                continue;
            }

            $months[] = [
                'slug' => $this->slugify($label),
                'label' => $label,
                'summary' => $this->clean((string) ($entry['summary'] ?? 'Received')) ?: 'Received',
                'items' => $items,
            ];
        }

        return $months;
    }

    private function itemsFromPackageCount(int $packages, string $status = 'Received'): array
    {
        $items = [];
        $remaining = max(0, $packages);
        $lastIndex = count(self::SUPPLY_MIX) - 1;

        foreach (self::SUPPLY_MIX as $index => $item) {
            $units = $index === $lastIndex
                ? $remaining
                : max(0, (int) round($packages * (float) $item['ratio']));

            $units = min($remaining, $units);
            $remaining = max(0, $remaining - $units);

            $items[] = [
                'cargo_type' => $item['cargo_type'],
                'units' => $units,
                'status' => $status,
            ];
        }

        return $items;
    }

    private function monthlyGoodsPath(): string
    {
        return '/var/www/html/tmp/provision-monthly-goods.json';
    }

    private function slugify(string $value): string
    {
        $slug = strtolower(trim($value));
        $slug = preg_replace('/[^a-z0-9]+/', '-', $slug) ?? '';
        $slug = trim($slug, '-');

        return $slug !== '' ? $slug : 'month-' . substr(hash('sha256', $value), 0, 8);
    }

    private function result(string $state, string $label, string $message): array
    {
        return [
            'state' => $state,
            'label' => $label,
            'message' => $message,
        ];
    }
}
