$files = @("produits.html", "contact.html", "a-propos.html", "panier.html")
foreach ($f in $files) {
    if (Test-Path $f) {
        $c = Get-Content $f -Raw -Encoding UTF8
        if ($c -match '(?s)<!-- PAGE HEADER -->.*?<h1[^>]*>(.*?)</h1>.*?<p[^>]*>(.*?)</p>.*?</section>') {
            $h1 = $matches[1]
            $p = $matches[2]
            
            $newHeader = @"
  <!-- PAGE HEADER -->
  <section class="relative pt-24 pb-20 text-center border-b border-gray-100 dark:border-gray-800 transition-colors overflow-hidden">
    <!-- Video Background -->
    <video class="absolute inset-0 w-full h-full object-cover z-0 opacity-50 dark:opacity-70" autoplay muted loop playsinline>
      <source src="https://videos.pexels.com/video-files/852395/852395-hd_1920_1080_30fps.mp4" type="video/mp4">
    </video>
    <!-- Overlay -->
    <div class="absolute inset-0 bg-gray-50/80 dark:bg-[#050508]/85 backdrop-blur-[2px] z-10"></div>
    <!-- Scanlines -->
    <div class="absolute inset-0 z-10 pointer-events-none opacity-10 dark:opacity-30" style="background: repeating-linear-gradient(transparent, transparent 2px, #000 2px, #000 4px);"></div>
    
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-20">
      <h1 class="text-4xl sm:text-5xl font-extrabold text-gray-900 dark:text-white mb-3 tracking-tight">$h1</h1>
      <p class="text-lg text-gray-600 dark:text-gray-400">$p</p>
    </div>
  </section>
"@
            $c = $c -replace '(?s)<!-- PAGE HEADER -->.*?</section>', $newHeader
            Set-Content $f -Value $c -Encoding UTF8
        }
    }
}
Write-Host "Headers updated."
