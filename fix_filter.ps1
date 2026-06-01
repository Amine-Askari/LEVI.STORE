$f = 'c:\Users\PC\Desktop\FOLDER\LEVI Store\produits.html'
$c = [System.IO.File]::ReadAllText($f, [System.Text.Encoding]::UTF8)

# The filter div (line 105) is never closed before the product-count p tag.
# We need to insert </div> right before the product-count paragraph.

$search = '<p id="product-count"'
$replace = '</div>' + "`r`n    " + '<p id="product-count"'

$c2 = $c.Replace($search, $replace)

if ($c2 -ne $c) {
    [System.IO.File]::WriteAllText($f, $c2, [System.Text.Encoding]::UTF8)
    Write-Host "SUCCESS - filter div closed properly"
} else {
    Write-Host "ERROR - pattern not found"
}
