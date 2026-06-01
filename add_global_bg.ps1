$files = @("produits.html", "contact.html", "a-propos.html", "panier.html")

$bgHtml = @"
<!-- GLOBAL VIDEO BACKGROUND -->
<div class="fixed inset-0 w-full h-full z-[-1] pointer-events-none">
  <video class="absolute inset-0 w-full h-full object-cover opacity-50 dark:opacity-50" autoplay muted loop playsinline>
    <source src="https://videos.pexels.com/video-files/852395/852395-hd_1920_1080_30fps.mp4" type="video/mp4">
  </video>
  <div class="absolute inset-0 bg-gray-50/80 dark:bg-[#050508]/85 backdrop-blur-[2px]"></div>
  <div class="absolute inset-0 pointer-events-none opacity-10 dark:opacity-30" style="background: repeating-linear-gradient(transparent, transparent 2px, #000 2px, #000 4px);"></div>
</div>
"@

foreach ($f in $files) {
    if (Test-Path $f) {
        $c = Get-Content $f -Raw -Encoding UTF8
        
        # Remove any existing global background if we already added it in testing
        $c = $c -replace '(?s)<!-- GLOBAL VIDEO BACKGROUND -->.*?</div>\s*</div>\s*</div>', ''
        
        # Make the page background transparent so the video shows through
        $c = $c -replace 'bg-gray-50 text-gray-800 dark:bg-\[#0a0a0f\]', 'bg-transparent text-gray-800 dark:bg-transparent'
        $c = $c -replace 'bg-white dark:bg-\[#08080a\]', 'bg-white/80 dark:bg-[#08080a]/80 backdrop-blur-md'
        $c = $c -replace 'bg-gray-50 dark:bg-\[#0a0a0f\]', 'bg-gray-50/80 dark:bg-[#0a0a0f]/80 backdrop-blur-md'
        $c = $c -replace 'bg-gray-50 dark:bg-\[#0f0f13\]', 'bg-gray-50/80 dark:bg-[#0f0f13]/80 backdrop-blur-md'
        
        # Inject right after body
        $c = $c -replace '(?i)(<body[^>]*>)', "`$1`n$bgHtml"
        
        Set-Content $f -Value $c -Encoding UTF8
    }
}
Write-Host "Global backgrounds added."
