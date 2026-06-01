$files = @('produits.html', 'panier.html', 'contact.html', 'a-propos.html', 'admin.html')

foreach ($f in $files) {
    if (Test-Path $f) {
        $content = Get-Content $f -Raw -Encoding UTF8
        
        # Header text logo
        $content = $content -replace '<a href="index\.html" class="text-2xl font-extrabold tracking-tight text-gray-900 dark:text-white">LEVI<span class="text-brand-500">Store</span></a>', '<a href="index.html" class="flex items-center"><img src="assets/img/logo.svg" alt="Antigravité" class="h-[50px] sm:h-[60px] w-auto"></a>'
        
        # Header text logo admin
        $content = $content -replace '<div class="logo">L<span>S</span> Admin</div>', '<div class="logo"><img src="assets/img/logo.svg" alt="Antigravité" style="height:40px; margin:auto"></div>'
        $content = $content -replace '<h1>LEVI<span>Store</span></h1>', '<h1><img src="assets/img/logo.svg" alt="Antigravité" style="height:60px; margin:0 auto 10px"></h1>'
        
        # Footer text logo type 1
        $content = $content -replace '<h3 class="text-2xl font-bold text-gray-900 dark:text-white mb-4">LEVI<span class="text-brand-500">Store</span></h3>', '<a href="index.html" class="inline-block mb-4"><img src="assets/img/logo.svg" alt="Antigravité" class="h-[50px] sm:h-[60px] w-auto"></a>'
        
        # Footer text logo type 2
        $content = $content -replace '<a href="index\.html" class="text-2xl font-extrabold text-white">LEVI<span class="text-brand-500">Store</span></a>', '<a href="index.html" class="inline-block mb-4"><img src="assets/img/logo.svg" alt="Antigravité" class="h-[50px] sm:h-[60px] w-auto"></a>'

        Set-Content $f -Value $content -Encoding UTF8
    }
}

# Update index.html where logo already exists but needs resizing
if (Test-Path 'index.html') {
    $idx = Get-Content 'index.html' -Raw -Encoding UTF8
    $idx = $idx -replace 'class="h-8 w-auto"', 'class="h-[50px] sm:h-[60px] w-auto"'
    Set-Content 'index.html' -Value $idx -Encoding UTF8
}

Write-Host "Logo update complete."
