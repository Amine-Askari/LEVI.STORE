$p = Get-Content 'produits.html' -Raw -Encoding UTF8
$hStart = $p.IndexOf('<header')
$hEnd = $p.IndexOf('</header>') + 9
$p = $p.Remove($hStart, $hEnd - $hStart)

$index = Get-Content 'index.html' -Raw -Encoding UTF8
$iStart = $index.IndexOf('<header')
$iEnd = $index.IndexOf('</header>') + 9
$header = $index.Substring($iStart, $iEnd - $iStart)

$header = $header -replace 'class="nav-link active text-brand-500 font-semibold text-\[15px\] py-2">Accueil</a>', 'class="nav-link text-gray-600 dark:text-gray-400 hover:text-brand-500 font-medium text-[15px] py-2 transition-colors">Accueil</a>'
$header = $header -replace 'class="nav-link text-gray-600 dark:text-gray-400 hover:text-brand-500 font-medium text-\[15px\] py-2 transition-colors">Produits</a>', 'class="nav-link active text-brand-500 font-semibold text-[15px] py-2">Produits</a>'

$p = $p.Insert($hStart, $header)
Set-Content 'produits.html' -Value $p -Encoding UTF8
Write-Host "Done"
