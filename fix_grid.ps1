$inputFile  = 'c:\Users\PC\Desktop\FOLDER\LEVI Store\produits.html'
$outputFile = $inputFile

# Read original and keep everything up to (and including) the opening grid div
$raw = [System.IO.File]::ReadAllText($inputFile, [System.Text.Encoding]::UTF8)

# Cut at the opening grid div tag
$marker = '<div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-6" id="products-grid">'
$idx = $raw.IndexOf($marker)
$header = $raw.Substring(0, $idx + $marker.Length)

$footer = @'

      <!-- P1 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="4999" data-name="Intel Core i9-13900K">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Nouveau</span><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Intel Core i9-13900K</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">4,999 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P2 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="4499" data-name="AMD Ryzen 9 7950X">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">AMD Ryzen 9 7950X</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">4,499 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P3 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="2999" data-name="Intel Core i7-13700K">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-700 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">-10%</span><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Intel Core i7-13700K</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">2,999 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P4 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="2199" data-name="AMD Ryzen 7 7700X">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">AMD Ryzen 7 7700X</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">2,199 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P5 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="1899" data-name="Intel Core i5-13600K">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Nouveau</span><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Intel Core i5-13600K</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">1,899 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P6 CPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Processeurs" data-price="1599" data-name="AMD Ryzen 5 7600X">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-microchip text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">AMD Ryzen 5 7600X</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Processeurs</p><div class="text-xl font-bold text-brand-500 mb-3">1,599 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P7 GPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Cartes Graphiques" data-price="15999" data-name="NVIDIA RTX 4090">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Nouveau</span><i class="fas fa-desktop text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">NVIDIA RTX 4090</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Cartes Graphiques</p><div class="text-xl font-bold text-brand-500 mb-3">15,999 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P8 GPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Cartes Graphiques" data-price="9999" data-name="NVIDIA RTX 4080 Super">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-desktop text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">NVIDIA RTX 4080 Super</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Cartes Graphiques</p><div class="text-xl font-bold text-brand-500 mb-3">9,999 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P9 GPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Cartes Graphiques" data-price="7499" data-name="AMD RX 7900 XTX">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-700 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Promo</span><i class="fas fa-desktop text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">AMD RX 7900 XTX</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Cartes Graphiques</p><div class="text-xl font-bold text-brand-500 mb-3">7,499 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P10 GPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Cartes Graphiques" data-price="5999" data-name="NVIDIA RTX 4070 Ti">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-desktop text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">NVIDIA RTX 4070 Ti</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Cartes Graphiques</p><div class="text-xl font-bold text-brand-500 mb-3">5,999 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P11 GPU -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Cartes Graphiques" data-price="3499" data-name="NVIDIA RTX 4060 Ti">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Nouveau</span><i class="fas fa-desktop text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">NVIDIA RTX 4060 Ti</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Cartes Graphiques</p><div class="text-xl font-bold text-brand-500 mb-3">3,499 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P12 RAM -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Memoire RAM" data-price="1299" data-name="Corsair Vengeance 32GB">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-700 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Promo</span><i class="fas fa-memory text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Corsair Vengeance 32GB</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Memoire RAM</p><div class="text-xl font-bold text-brand-500 mb-3">1,299 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P13 RAM -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Memoire RAM" data-price="899" data-name="G.Skill Trident Z 16GB">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-memory text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">G.Skill Trident Z 16GB</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Memoire RAM</p><div class="text-xl font-bold text-brand-500 mb-3">899 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P14 RAM -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Memoire RAM" data-price="2199" data-name="Corsair Dominator 64GB">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><span class="absolute top-3 left-3 bg-brand-500 text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">Nouveau</span><i class="fas fa-memory text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Corsair Dominator 64GB</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Memoire RAM</p><div class="text-xl font-bold text-brand-500 mb-3">2,199 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
      <!-- P15 RAM -->
      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="Memoire RAM" data-price="1599" data-name="Kingston Fury 32GB">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative"><i class="fas fa-memory text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">Kingston Fury 32GB</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">Memoire RAM</p><div class="text-xl font-bold text-brand-500 mb-3">1,599 MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
      </div>
    </div>
  </div>
</section>
<footer class="bg-gray-900 dark:bg-[#050508] text-gray-400 py-10 border-t border-gray-800">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 text-center">
    <a href="index.html" class="text-2xl font-extrabold text-white">LEVI<span class="text-brand-500">Store</span></a>
    <p class="mt-3 text-sm">2024 LEVI Store. Tous droits reserves.</p>
  </div>
</footer>
</body>
</html>
'@

$result = $header + $footer
[System.IO.File]::WriteAllText($outputFile, $result, [System.Text.Encoding]::UTF8)
Write-Host "SUCCESS - File written with $((Get-Content $outputFile).Count) lines"
