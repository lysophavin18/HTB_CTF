<?php

namespace Joomla\Plugin\System\Gatehouse\Workflow;

\defined('_JEXEC') or die;

final class GatehouseRenderer
{
    private GatehouseRepository $gatehouse;

    public function __construct(?GatehouseRepository $gatehouse = null)
    {
        $this->gatehouse = $gatehouse ?? new GatehouseRepository();
    }

    public function locked(): string
    {
        http_response_code(403);

        return $this->document($this->lockedPanel(), 'ready');
    }

    public function render(string $screen): string
    {
        $result = $screen === 'save'
            ? $this->gatehouse->importMonthlyForm($this->requestData())
            : null;

        return $this->document(
            $screen === 'board' ? $this->board() : $this->dispatch($result),
            $result['state'] ?? 'ready'
        );
    }

    private function document(string $content, string $state): string
    {
        return '<!doctype html>'
            . '<html lang="en">'
            . '<head>'
            . '<meta charset="utf-8">'
            . '<meta name="viewport" content="width=device-width, initial-scale=1">'
            . '<title>Eastreach Provision Office</title>'
            . '<link rel="stylesheet" href="/plugins/system/gatehouse/media/gatehouse.css">'
            . '<script defer src="/plugins/system/gatehouse/media/gatehouse.js"></script>'
            . '</head>'
            . '<body class="relief-page state-' . $this->esc($state) . '">'
            . $content
            . '</body>'
            . '</html>';
    }

    private function board(): string
    {
        $ledgerStrip = $this->ledgerStrip();
        $monthOptions = $this->monthlyOptions();
        $monthPanels = $this->monthlyPanels();
        $carousel = $this->assuranceCarousel();
        $wardMap = $this->wardMap();

        return <<<HTML
<div class="relief-site">
  <header class="site-header">
    <a class="brand" href="/" aria-label="Eastreach Provision Office">
      <img class="brand-icon" src="/plugins/system/gatehouse/media/images/eastreach-mark.png" alt="">
      <span>
        <strong>Eastreach Provision Office</strong>
      </span>
    </a>
  </header>

  <main>
    <section class="hero" style="--hero-image: url('/plugins/system/gatehouse/media/images/relief-yard.webp')">
      <div class="hero-copy">
        <h1>Ward supply updates</h1>
      </div>
    </section>

    {$carousel}

    {$wardMap}

    {$ledgerStrip}

    <section id="monthly" class="monthly-section" aria-label="Monthly goods status">
      <div class="section-head">
        <div>
          <h2>Monthly goods</h2>
        </div>
        <label class="month-picker">
          <span>Month</span>
          <select data-month-select>
            {$monthOptions}
          </select>
        </label>
      </div>
      <div class="month-panels">
        {$monthPanels}
      </div>
    </section>

  </main>
</div>
HTML;
    }

    private function assuranceCarousel(): string
    {
        $slides = [
            [
                'image' => '/plugins/system/gatehouse/media/images/cta-handoff.webp',
                'alt' => 'Provision lords handing bread and bundled supplies to ward families beside a loaded winter cart',
                'title' => 'Together, the wards stand',
                'body' => 'The provision lords place bread and blankets directly into ward hands.',
            ],
            [
                'image' => '/plugins/system/gatehouse/media/images/cta-carriers.webp',
                'alt' => 'Provision officials meeting wagon carriers in a torchlit winter supply yard',
                'title' => 'Every carrier has a route',
                'body' => 'Gate crews meet the drivers before each cart leaves for the wards.',
            ],
            [
                'image' => '/plugins/system/gatehouse/media/images/cta-unloading.webp',
                'alt' => 'Provision leaders helping carriers unload crates, grain sacks, firewood, and blankets at public tables',
                'title' => 'Goods move before nightfall',
                'body' => 'Grain, water, coal, medicine, and firewood are checked at the yard.',
            ],
            [
                'image' => '/plugins/system/gatehouse/media/images/cta-kitchens.webp',
                'alt' => 'Senior officials serving bread and soup to residents inside a warm stone winter kitchen',
                'title' => 'Hot meals through the frost',
                'body' => 'Bread and soup are served while fresh stores arrive at the doors.',
            ],
            [
                'image' => '/plugins/system/gatehouse/media/images/cta-bridge.webp',
                'alt' => 'Provision lords greeting cart drivers at a snowy city bridge as wagons carry supplies into the wards',
                'title' => 'No hearth stands alone',
                'body' => 'Bridge convoys carry the last ward loads under city guard.',
            ],
        ];

        $slideHtml = '';
        $dotHtml = '';

        foreach ($slides as $index => $slide) {
            $active = $index === 0 ? ' is-active' : '';
            $hidden = $index === 0 ? 'false' : 'true';
            $pressed = $index === 0 ? 'true' : 'false';

            $slideHtml .= '<article class="carousel-slide' . $active . '" data-carousel-slide aria-hidden="' . $hidden . '">'
                . '<img src="' . $slide['image'] . '" alt="' . $this->esc($slide['alt']) . '">'
                . '<div class="carousel-copy">'
                . '<h2>' . $this->esc($slide['title']) . '</h2>'
                . '<p>' . $this->esc($slide['body']) . '</p>'
                . '</div>'
                . '</article>';

            $dotHtml .= '<button class="carousel-dot' . $active . '" type="button" data-carousel-dot data-carousel-index="' . $this->esc((string) $index) . '" aria-label="Show notice ' . $this->esc((string) ($index + 1)) . '" aria-pressed="' . $pressed . '"></button>';
        }

        return '<section id="assurances" class="cta-carousel" aria-label="Council assurances" data-carousel>'
            . '<div class="carousel-stage">' . $slideHtml . '</div>'
            . '<div class="carousel-controls">'
            . '<button class="carousel-control" type="button" data-carousel-prev aria-label="Previous notice"><span aria-hidden="true">&lt;</span></button>'
            . '<button class="carousel-control" type="button" data-carousel-next aria-label="Next notice"><span aria-hidden="true">&gt;</span></button>'
            . '</div>'
            . '<div class="carousel-dots" aria-label="Carousel notices">' . $dotHtml . '</div>'
            . '</section>';
    }

    private function wardMap(): string
    {
        $wards = $this->wardData();
        $markers = '';
        $cards = '';

        foreach ($wards as $index => $ward) {
            $active = $index === 0 ? ' is-active' : '';
            $hidden = $index === 0 ? 'false' : 'true';
            $pressed = $index === 0 ? 'true' : 'false';

            $markers .= '<button class="ward-marker' . $active . '" type="button" data-ward-target="' . $this->esc($ward['slug']) . '" aria-pressed="' . $pressed . '" style="--x:' . $this->esc((string) $ward['x']) . '%;--y:' . $this->esc((string) $ward['y']) . '%">'
                . '<span>' . $this->esc($ward['label']) . '</span>'
                . '</button>';

            $cards .= '<article class="ward-card' . $active . '" data-ward-card="' . $this->esc($ward['slug']) . '" aria-hidden="' . $hidden . '">'
                . '<h3>' . $this->esc($ward['label']) . '</h3>'
                . '<p class="ward-promise">' . $this->esc($ward['promise']) . '</p>'
                . '<dl>'
                . '<div><dt>Kitchen</dt><dd>' . $this->esc($ward['kitchen']) . '</dd></div>'
                . '<div><dt>Carrier route</dt><dd>' . $this->esc($ward['route']) . '</dd></div>'
                . '<div><dt>Public allotment</dt><dd>' . $this->esc($ward['allotment']) . '</dd></div>'
                . '</dl>'
                . '</article>';
        }

        return '<section id="wards" class="ward-map-section" aria-label="Ward supply map" data-ward-map>'
            . '<div class="section-head">'
            . '<div><h2>Ward map</h2></div>'
            . '</div>'
            . '<div class="ward-map-layout">'
            . '<figure class="ward-map-canvas">'
            . '<img src="/plugins/system/gatehouse/media/images/ward-map-eastreach.webp" alt="Illustrated winter map of Eastreach routes">'
            . $markers
            . '</figure>'
            . '<div class="ward-detail-panel">' . $cards . '</div>'
            . '</div>'  
            . '</section>';
    }

    private function wardData(): array
    {
        return [
            [
                'slug' => 'high-keep',
                'label' => 'High Keep',
                'x' => 47,
                'y' => 25,
                'promise' => 'Storehouses remain under steady watch.',
                'kitchen' => 'Keep kitchen, dawn to dusk',
                'route' => 'North granary carts',
                'allotment' => 'Bread, oil, blankets',
                'share' => 0.11,
            ],
            [
                'slug' => 'market-ring',
                'label' => 'Market Ring',
                'x' => 51,
                'y' => 47,
                'promise' => 'Market tables receive fresh loads each bell.',
                'kitchen' => 'Central soup hall',
                'route' => 'Inner ring carriers',
                'allotment' => 'Grain, beans, root crates',
                'share' => 0.18,
            ],
            [
                'slug' => 'lower-ward',
                'label' => 'Lower Ward',
                'x' => 30,
                'y' => 55,
                'promise' => 'Bread carts are assigned through the lower streets.',
                'kitchen' => 'Lower ward ovens',
                'route' => 'West gate cart line',
                'allotment' => 'Bread, coal, water',
                'share' => 0.17,
            ],
            [
                'slug' => 'rivergate',
                'label' => 'Rivergate',
                'x' => 75,
                'y' => 40,
                'promise' => 'Bridge carts carry sealed ward loads.',
                'kitchen' => 'Bridgehouse kitchen',
                'route' => 'River bridge carriers',
                'allotment' => 'Fish casks, water, flour',
                'share' => 0.12,
            ],
            [
                'slug' => 'south-infirmary',
                'label' => 'South Infirmary',
                'x' => 63,
                'y' => 62,
                'promise' => 'Medicine crates move first to infirmary doors.',
                'kitchen' => 'Infirmary broth room',
                'route' => 'South road porters',
                'allotment' => 'Medicine, soap, blankets',
                'share' => 0.10,
            ],
            [
                'slug' => 'harbor-quay',
                'label' => 'Harbor Quay',
                'x' => 72,
                'y' => 77,
                'promise' => 'Quay crews receive hot meals and dry stores.',
                'kitchen' => 'Harbor pot line',
                'route' => 'Quay sledge route',
                'allotment' => 'Fish, firewood, oil',
                'share' => 0.13,
            ],
            [
                'slug' => 'cinderhouse',
                'label' => 'Cinderhouse',
                'x' => 45,
                'y' => 75,
                'promise' => 'Coal baskets keep the ward hearths burning.',
                'kitchen' => 'Cinderhouse kettles',
                'route' => 'Kiln lane carriers',
                'allotment' => 'Coal, firewood, grain',
                'share' => 0.09,
            ],
            [
                'slug' => 'weavers-row',
                'label' => 'Weavers Row',
                'x' => 24,
                'y' => 72,
                'promise' => 'Blankets and bread are set aside for every loom house.',
                'kitchen' => 'Weavers hall kitchen',
                'route' => 'West shelter carriers',
                'allotment' => 'Blankets, flour, soap',
                'share' => 0.10,
            ],
        ];
    }

    private function dispatch(?array $result): string
    {
        $adminForm = $this->adminForm();
        $statusPanel = $this->adminStatusPanel($result);

        return <<<HTML
<div class="relief-site">
  <header class="site-header">
    <a class="brand" href="/" aria-label="Eastreach Provision Office">
      <img class="brand-icon" src="/plugins/system/gatehouse/media/images/eastreach-mark.png" alt="">
      <span>
        <strong>Eastreach Provision Office</strong>
        <small>Admin</small>
      </span>
    </a>
  </header>

  <main>
    <section class="dispatch-hero">
      <p class="eyebrow">Admin desk</p>
      <h1>Monthly supply editor</h1>
    </section>

    <section id="dispatch" class="posting-section">
      <div class="posting-copy">
        <p class="eyebrow">Supply records</p>
        <h2>Set monthly package totals</h2>
      </div>
      <div class="posting-panel">
        {$adminForm}
        {$statusPanel}
      </div>
    </section>
  </main>
</div>
HTML;
    }

    private function monthlyOptions(): string
    {
        $html = '';

        foreach ($this->gatehouse->monthlyGoods() as $index => $month) {
            $selected = $index === 0 ? ' selected' : '';
            $html .= '<option value="' . $this->esc($month['slug']) . '"' . $selected . '>'
                . $this->esc($month['label'])
                . '</option>';
        }

        return $html;
    }

    private function monthlyPanels(): string
    {
        $html = '';
        $wards = $this->wardData();

        foreach ($this->gatehouse->monthlyGoods() as $index => $month) {
            foreach ($wards as $wardIndex => $ward) {
                $active = $index === 0 && $wardIndex === 0 ? ' is-active' : '';
                $html .= '<div class="month-panel' . $active . '" data-month-panel="' . $this->esc($month['slug']) . '" data-ward-panel="' . $this->esc($ward['slug']) . '" aria-hidden="' . ($active === '' ? 'true' : 'false') . '">'
                    . '<div class="month-panel-head"><span>' . $this->esc($month['label']) . '</span><strong>' . $this->esc($ward['label']) . '</strong></div>'
                    . '<div class="goods-grid">';

                foreach ($this->wardMonthItems($month['items'], $ward, $index) as $item) {
                    $html .= '<article class="goods-card">'
                        . '<img src="' . $this->cargoIcon($item['cargo_type']) . '" alt="">'
                        . '<div><span>' . $this->esc($item['cargo_type']) . '</span>'
                        . '<strong>' . $this->esc((string) $item['units']) . ' units</strong>'
                        . '<small>' . $this->esc($item['status']) . '</small></div>'
                        . '</article>';
                }

                $html .= '</div></div>';
            }
        }

        return $html;
    }

    private function wardMonthItems(array $items, array $ward, int $monthIndex): array
    {
        $share = max(0.01, (float) ($ward['share'] ?? 0.12));
        $offset = (crc32((string) ($ward['slug'] ?? 'ward')) + $monthIndex) % 7;
        $modifier = 0.94 + ($offset * 0.02);
        $wardItems = [];

        foreach ($items as $item) {
            $units = max(0, (int) round(max(0, (int) ($item['units'] ?? 0)) * $share * $modifier));

            $wardItems[] = [
                'cargo_type' => (string) ($item['cargo_type'] ?? 'Supply packages'),
                'units' => $units,
                'status' => (string) ($item['status'] ?? 'Delivered'),
            ];
        }

        return $wardItems;
    }

    private function adminForm(): string
    {
        $rows = '';

        foreach ($this->gatehouse->monthlyGoods() as $month) {
            $packages = $this->monthPackages($month);

            $rows .= '<article class="admin-month-row">'
                . '<label><span>Month</span><input type="text" name="month[]" value="' . $this->esc($month['label']) . '"></label>'
                . '<label><span>Packages received</span><input type="number" name="packages[]" min="0" step="1" value="' . $this->esc((string) $packages) . '"></label>'
                . '</article>';
        }

        return '<form class="admin-supply-form" method="post" action="/index.php?provision=save" autocomplete="off">'
            . '<div class="admin-month-list">' . $rows . '</div>'
            . '<button type="submit">Update public page</button>'
            . '</form>';
    }

    private function ledgerStrip(): string
    {
        $months = $this->gatehouse->monthlyGoods();
        $packages = 0;

        foreach ($months as $month) {
            $packages += $this->monthPackages($month);
        }

        return '<section class="ledger-strip" aria-label="Supply totals">'
            . '<article><span>Months listed</span><strong>' . $this->esc((string) count($months)) . '</strong></article>'
            . '<article><span>Packages received</span><strong>' . $this->esc((string) $packages) . '</strong></article>'
            . '</section>';
    }

    private function adminStatusPanel(?array $result): string
    {
        $label = $result['label'] ?? 'READY';
        $message = $result['message'] ?? 'Set the month totals and submit.';
        $state = $result['state'] ?? 'ready';

        return '<section class="status-panel status-' . $this->esc($state) . '" aria-live="polite">'
            . '<span>Import status</span>'
            . '<strong>' . $this->esc($label) . '</strong>'
            . '<p>' . $this->esc($message) . '</p>'
            . '</section>';
    }

    private function monthPackages(array $month): int
    {
        $packages = 0;

        foreach (($month['items'] ?? []) as $item) {
            $packages += max(0, (int) ($item['units'] ?? 0));
        }

        return $packages;
    }

    private function lockedPanel(): string
    {
        return '<main class="missing-page">'
            . '<section class="missing-panel">'
            . '<p class="eyebrow">Staff sign-in required</p>'
            . '<h1>Dispatch desk is guarded</h1>'
            . '<div class="locked-actions">'
            . '<a class="return-link" href="/index.php?option=com_users&view=login">Sign in</a>'
            . '<a class="return-link secondary" href="/">Public page</a>'
            . '</div>'
            . '</section>'
            . '</main>';
    }

    private function cargoIcon(string $cargoType): string
    {
        $cargo = strtolower($cargoType);

        return match (true) {
            str_contains($cargo, 'medicine') || str_contains($cargo, 'soap') => '/plugins/system/gatehouse/media/images/cargo-medicine.png',
            str_contains($cargo, 'water') || str_contains($cargo, 'fish') || str_contains($cargo, 'brine') => '/plugins/system/gatehouse/media/images/cargo-brine.png',
            str_contains($cargo, 'oil') || str_contains($cargo, 'candle') => '/plugins/system/gatehouse/media/images/cargo-oil.png',
            str_contains($cargo, 'blanket') || str_contains($cargo, 'wool') => '/plugins/system/gatehouse/media/images/cargo-blankets.png',
            str_contains($cargo, 'coal') || str_contains($cargo, 'firewood') || str_contains($cargo, 'charcoal') => '/plugins/system/gatehouse/media/images/cargo-coal.png',
            default => '/plugins/system/gatehouse/media/images/cargo-grain.png',
        };
    }

    private function requestData(): array
    {
        $method = strtoupper((string) ($_SERVER['REQUEST_METHOD'] ?? 'GET'));

        return $method === 'POST' ? $_POST : $_GET;
    }

    private function esc(string $value): string
    {
        return htmlspecialchars($value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }
}
