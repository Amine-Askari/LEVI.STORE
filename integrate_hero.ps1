$index = Get-Content 'index.html' -Raw -Encoding UTF8
$heroDoc = Get-Content 'hero_video.html' -Raw -Encoding UTF8

# Extract CSS
$cssStart = $heroDoc.IndexOf('<style>')
$cssEnd = $heroDoc.IndexOf('</style>') + 8
$css = $heroDoc.Substring($cssStart, $cssEnd - $cssStart)

# Extract HTML (section hero)
$htmlStart = $heroDoc.IndexOf('<section class="hero">')
$htmlEnd = $heroDoc.IndexOf('</section>') + 10
$html = $heroDoc.Substring($htmlStart, $htmlEnd - $htmlStart)

# Extract JS
$jsStart = $heroDoc.IndexOf('<script>')
$jsEnd = $heroDoc.IndexOf('</script>') + 9
$js = $heroDoc.Substring($jsStart, $jsEnd - $jsStart)

# Inject CSS into index.html before </head>
$index = $index -replace '</head>', "`n    $css`n</head>"

# Replace old hero carousel with new hero section
# Find start of old hero
$oldStartIdx = $index.IndexOf('<!-- HERO CAROUSEL -->')
# Find end of old hero
$oldEndIdx = $index.IndexOf('</section>', $oldStartIdx) + 10
if ($oldStartIdx -ne -1 -and $oldEndIdx -ne -1) {
    $index = $index.Remove($oldStartIdx, $oldEndIdx - $oldStartIdx)
    $index = $index.Insert($oldStartIdx, "<!-- HERO VIDEO CYBERPUNK -->`n" + $html)
}

# Inject JS into index.html before </body>
$index = $index -replace '</body>', "`n$js`n</body>"

Set-Content 'index.html' -Value $index -Encoding UTF8
Write-Host "Integration complete."
