$html = Get-Content 'produits.html' -Raw -Encoding UTF8

$start = $html.IndexOf('<div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6" id="products-grid">')
$end = $html.IndexOf('</section>', $start)

$before = $html.Substring(0, $start + 85)
$after = $html.Substring($end)

$products = @(
    @{n='Intel Core i9-13900K';c='Processeurs';p='4999';b='Nouveau';i='cpu.png'},
    @{n='AMD Ryzen 9 7950X';c='Processeurs';p='4499';b='';i='cpu.png'},
    @{n='Intel Core i7-13700K';c='Processeurs';p='2999';b='-10%';i='cpu.png'},
    @{n='AMD Ryzen 7 7700X';c='Processeurs';p='2199';b='';i='cpu.png'},
    @{n='Intel Core i5-13600K';c='Processeurs';p='1899';b='Nouveau';i='cpu.png'},
    @{n='AMD Ryzen 5 7600X';c='Processeurs';p='1599';b='';i='cpu.png'},
    @{n='NVIDIA RTX 4090';c='Cartes Graphiques';p='15999';b='Nouveau';i='gpu.png'},
    @{n='NVIDIA RTX 4080 Super';c='Cartes Graphiques';p='9999';b='';i='gpu.png'},
    @{n='AMD RX 7900 XTX';c='Cartes Graphiques';p='7499';b='Promo';i='gpu.png'},
    @{n='NVIDIA RTX 4070 Ti';c='Cartes Graphiques';p='5999';b='';i='gpu.png'},
    @{n='NVIDIA RTX 4060 Ti';c='Cartes Graphiques';p='3499';b='Nouveau';i='gpu.png'},
    @{n='Corsair Vengeance 32GB';c='Mémoire RAM';p='1299';b='Promo';i='ram.png'},
    @{n='G.Skill Trident Z 16GB';c='Mémoire RAM';p='899';b='';i='ram.png'},
    @{n='Corsair Dominator 64GB';c='Mémoire RAM';p='2199';b='Nouveau';i='ram.png'},
    @{n='Kingston Fury 32GB';c='Mémoire RAM';p='1599';b='';i='ram.png'}
)

$grid = ''
foreach ($p in $products) {
    $badge = ''
    if ($p.b) {
        $badge = "`n          <span class=`"absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase z-10`">$($p.b)</span>"
    }

    $formattedPrice = "{0:N0}" -f [int]$p.p
    $formattedPrice = $formattedPrice.Replace(" ", ",")

    $grid += @"

      <!-- $($p.n) -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="$($p.c)" data-price="$($p.p)" data-name="$($p.n)">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative overflow-hidden">$badge
          <img src="assets/img/products/$($p.i)" alt="$($p.n)" class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500">
        </div>
        <div class="p-5">
          <h3 class="font-semibold text-gray-900 dark:text-white mb-1">$($p.n)</h3>
          <p class="text-xs text-gray-500 uppercase tracking-widest mb-2">$($p.c)</p>
          <div class="text-xl font-bold text-brand-500 mb-3">$formattedPrice MAD</div>
          <button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button>
        </div>
      </div>
"@
}

$newHtml = $before + $grid + "`n    </div>`n  " + $after
[System.IO.File]::WriteAllText('produits.html', $newHtml, [System.Text.Encoding]::UTF8)
Write-Host "Done"
