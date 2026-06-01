import re

# Read index.html for shared components
with open('index.html', 'r', encoding='utf-8') as f:
    idx = f.read()

# Extract head (up to </head>)
head_match = re.search(r'(<head>.*?</head>)', idx, re.DOTALL)
head = head_match.group(1) if head_match else ''
head = head.replace('<title>LEVI Store - Votre Boutique d\'Informatique</title>', '<title>Produits - LEVI Store</title>')
head = head.replace('<script src="script.js" defer></script>', '<script src="assets/js/script.js" defer></script>')
# Add filter styles
head = head.replace('</style>', '.cat-btn.active{background:#20c997;color:#fff;border-color:#20c997}\n.product-card{transition:all .3s}\n.product-card.hidden{display:none}\n</style>')

# Extract header
header_match = re.search(r'(<!-- HEADER -->.*?<!-- /HEADER -->)', idx, re.DOTALL)
if not header_match:
    header_match = re.search(r'(<!-- HEADER -->.*?</header>)', idx, re.DOTALL)
header = header_match.group(1) if header_match else ''

# Fix nav active state
header = header.replace('href="index.html" class="nav-link active', 'href="index.html" class="nav-link')
header = header.replace('href="produits.html" class="nav-link ', 'href="produits.html" class="nav-link active ')

# Extract mobile nav
mob_match = re.search(r'(<!-- MOBILE MENU -->.*?</nav>)', idx, re.DOTALL)
if not mob_match:
    mob_match = re.search(r'(<!-- MOBILE MENU -->.*?/nav>)', idx, re.DOTALL)
mobile_nav = mob_match.group(1) if mob_match else ''

# Fix mobile nav active
mobile_nav = mobile_nav.replace('href="index.html" class="', 'href="index.html" class="')
mobile_nav = mobile_nav.replace('href="produits.html" class="flex items-center gap-3 py-3 px-4 text-brand-500', 'href="produits.html" class="flex items-center gap-3 py-3 px-4 text-brand-500')
# Fix mobile nav - make Produits active
mobile_nav = mobile_nav.replace('href="index.html" class="flex items-center gap-3 py-3 px-4 text-brand-500 font-semibold rounded-xl bg-brand-50', 'href="index.html" class="flex items-center gap-3 py-3 px-4 text-gray-700 dark:text-gray-300 font-medium rounded-xl hover:bg-gray-100 dark:hover:bg-white/5 transition-colors"')
mobile_nav = mobile_nav.replace('href="produits.html" class="flex items-center gap-3 py-3 px-4 text-gray-700 dark:text-gray-300 font-medium rounded-xl hover:bg-gray-100 dark:hover:bg-white/5 transition-colors"', 'href="produits.html" class="flex items-center gap-3 py-3 px-4 text-brand-500 font-semibold rounded-xl bg-brand-50 dark:bg-brand-500/10"')

# Extract footer
foot_match = re.search(r'(<!-- FOOTER -->.*?</html>)', idx, re.DOTALL)
footer = foot_match.group(1) if foot_match else '</body></html>'

# Product data: (category, icon_class, [(name, price, badge), ...])
products_data = [
    ("Processeurs", "fa-microchip", [
        ("Intel Core i9-13900K", 4999, "Nouveau"),
        ("AMD Ryzen 9 7950X", 4499, None),
        ("Intel Core i7-13700K", 2999, "-10%"),
        ("AMD Ryzen 7 7700X", 2199, None),
        ("Intel Core i5-13600K", 1899, "Nouveau"),
        ("AMD Ryzen 5 7600X", 1599, None),
    ]),
    ("Cartes Graphiques", "fa-desktop", [
        ("NVIDIA RTX 4090", 15999, "Nouveau"),
        ("NVIDIA RTX 4080 Super", 9999, None),
        ("AMD RX 7900 XTX", 7499, "Promo"),
        ("NVIDIA RTX 4070 Ti", 5999, None),
        ("NVIDIA RTX 4060 Ti", 3499, "Nouveau"),
    ]),
    ("Mémoire RAM", "fa-memory", [
        ("Corsair Vengeance 32GB", 1299, "Promo"),
        ("G.Skill Trident Z 16GB", 899, None),
        ("Corsair Dominator 64GB", 2199, "Nouveau"),
        ("Kingston Fury 32GB", 1599, None),
    ]),
    ("Cartes Mères", "fa-server", [
        ("ASUS ROG Strix Z790", 3499, "Nouveau"),
        ("MSI MPG B650", 2199, None),
        ("Gigabyte X670 AORUS", 2899, "Promo"),
        ("ASUS TUF Gaming B550", 1499, None),
    ]),
    ("Stockage", "fa-hdd", [
        ("Samsung 990 Pro 2TB", 1699, "Nouveau"),
        ("WD Black SN850X 1TB", 899, None),
        ("Seagate FireCuda 4TB", 1299, "Promo"),
        ("Samsung 980 Pro 1TB", 799, None),
        ("Crucial MX500 2TB", 1099, None),
    ]),
    ("Alimentation", "fa-plug", [
        ("Corsair RM1000x", 1499, "Nouveau"),
        ("Seasonic Focus GX850", 1199, None),
        ("EVGA SuperNOVA 750W", 999, "Promo"),
        ("be quiet! Dark Power 850", 1399, None),
    ]),
]

# Build page content
body_open = '<body class="bg-gray-50 text-gray-800 dark:bg-[#0a0a0f] dark:text-gray-200 font-sans transition-colors duration-300">'

page_header = '''<!-- PAGE HEADER -->
<section class="relative bg-gradient-to-b from-gray-50 to-gray-100 dark:from-[#050508] dark:to-[#0a0a0f] pt-24 pb-20 text-center border-b border-gray-100 dark:border-gray-800 transition-colors overflow-hidden">
  <div class="absolute inset-0 pointer-events-none">
    <div class="absolute top-1/2 left-1/2 -translate-x-1/2 -translate-y-1/2 w-[500px] h-[500px] bg-brand-400/5 rounded-full blur-3xl"></div>
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 relative z-10">
    <h1 class="text-4xl sm:text-5xl font-extrabold text-gray-900 dark:text-white mb-3 tracking-tight">Nos <span class="text-brand-500">Produits</span></h1>
    <p class="text-lg text-gray-500 dark:text-gray-400">Découvrez notre large gamme de composants informatiques</p>
  </div>
</section>
'''

category_buttons = '''<!-- CATEGORY BUTTONS -->
<section class="pt-10 pb-6 bg-gray-50 dark:bg-[#0a0a0f] transition-colors">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex flex-wrap justify-center gap-3" id="category-filters">
      <button class="cat-btn active px-5 py-2.5 rounded-full border-2 border-brand-500 bg-brand-500 text-white font-semibold text-sm transition-all hover:shadow-lg" data-cat="all">Tous</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Processeurs"><i class="fas fa-microchip mr-2"></i>CPU</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Cartes Graphiques"><i class="fas fa-desktop mr-2"></i>GPU</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Mémoire RAM"><i class="fas fa-memory mr-2"></i>RAM</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Cartes Mères"><i class="fas fa-server mr-2"></i>Cartes Mères</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Stockage"><i class="fas fa-hdd mr-2"></i>SSD</button>
      <button class="cat-btn px-5 py-2.5 rounded-full border-2 border-gray-200 dark:border-gray-700 bg-white dark:bg-[#1a1a20] text-gray-700 dark:text-gray-300 font-semibold text-sm transition-all hover:border-brand-500 hover:text-brand-500" data-cat="Alimentation"><i class="fas fa-plug mr-2"></i>PSU</button>
    </div>
</section>
'''

products_section_start = '''<!-- PRODUCTS -->
<section class="py-8 bg-gray-50 dark:bg-[#0a0a0f] transition-colors">
  <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
    <div class="flex flex-col sm:flex-row justify-between items-stretch sm:items-center gap-4 mb-8 p-5 bg-white dark:bg-[#1a1a20] rounded-xl border border-gray-100 dark:border-gray-800 shadow-sm">
      <select id="sort-select" class="px-5 py-3 bg-gray-50 dark:bg-[#0a0a0f] border border-gray-200 dark:border-gray-700 rounded-lg text-sm text-gray-700 dark:text-gray-300 min-w-[160px] focus:outline-none focus:border-brand-500">
        <option value="default">Tri par défaut</option>
        <option value="price-asc">Prix: croissant</option>
        <option value="price-desc">Prix: décroissant</option>
        <option value="name">Nom A-Z</option>
      </select>
      <div class="flex gap-2">
        <input type="text" id="search-input" placeholder="Rechercher..." class="px-5 py-3 bg-gray-50 dark:bg-[#0a0a0f] border border-gray-200 dark:border-gray-700 rounded-lg text-sm text-gray-700 dark:text-gray-300 w-full sm:w-64 focus:outline-none focus:border-brand-500">
        <button id="search-btn" class="px-5 py-3 bg-brand-500 text-white rounded-lg font-semibold hover:bg-brand-600 transition-colors"><i class="fas fa-search"></i></button>
      </div>
    <p id="product-count" class="text-sm text-gray-500 dark:text-gray-400 mb-6"></p>
    <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-6" id="products-grid">
'''

# Build product cards
product_cards = ""
for cat, icon, items in products_data:
    for name, price, badge in items:
        badge_html = ""
        if badge:
            bg = "brand-700" if badge == "Promo" else ("brand-500" if badge == "Nouveau" else "brand-700")
            badge_html = f'<span class="absolute top-3 left-3 bg-{bg} text-white text-[11px] font-bold px-3 py-1 rounded-full uppercase">{badge}</span>'
        price_str = f"{price:,}".replace(",", " ")
        card = f'''      <div class="product-card group bg-white dark:bg-[#1a1a20] rounded-2xl overflow-hidden border border-gray-100 dark:border-gray-800 shadow-sm hover:shadow-xl hover:-translate-y-2 hover:border-brand-500/30 transition-all" data-category="{cat}" data-price="{price}" data-name="{name}">
        <div class="h-52 bg-gradient-to-br from-gray-100 to-gray-200 dark:from-[#1e1e26] dark:to-[#15151a] flex items-center justify-center relative">{badge_html}<i class="fas {icon} text-5xl text-brand-500/50 group-hover:scale-105 transition-all"></i></div>
        <div class="p-5"><h3 class="font-semibold text-gray-900 dark:text-white mb-1">{name}</h3><p class="text-xs text-gray-500 uppercase tracking-widest mb-2">{cat}</p><div class="text-xl font-bold text-brand-500 mb-3">{price_str} MAD</div><button class="w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all">Ajouter au panier</button></div>
'''
        product_cards += card

products_section_end = '''    </div>
</section>
'''

filter_script = '''
<script>
(function(){
  const grid = document.getElementById('products-grid');
  if(!grid) return;
  const cards = Array.from(document.querySelectorAll('.product-card'));
  const countEl = document.getElementById('product-count');
  const searchInput = document.getElementById('search-input');
  const searchBtn = document.getElementById('search-btn');
  const sortSelect = document.getElementById('sort-select');
  const catBtns = document.querySelectorAll('.cat-btn');

  let currentCat = 'all';
  let currentSearch = '';

  function updateCount(visible) {
    if(countEl) countEl.textContent = visible.length + ' produit' + (visible.length > 1 ? 's' : '') + ' trouvé' + (visible.length > 1 ? 's' : '');
  }

  function filterAndSort() {
    let visible = cards.filter(c => {
      const catMatch = currentCat === 'all' || c.dataset.category === currentCat;
      const searchMatch = !currentSearch || c.dataset.name.toLowerCase().includes(currentSearch.toLowerCase()) || c.dataset.category.toLowerCase().includes(currentSearch.toLowerCase());
      return catMatch && searchMatch;
    });

    const sortVal = sortSelect ? sortSelect.value : 'default';
    if(sortVal === 'price-asc') visible.sort((a,b) => parseInt(a.dataset.price) - parseInt(b.dataset.price));
    else if(sortVal === 'price-desc') visible.sort((a,b) => parseInt(b.dataset.price) - parseInt(a.dataset.price));
    else if(sortVal === 'name') visible.sort((a,b) => a.dataset.name.localeCompare(b.dataset.name));

    cards.forEach(c => c.classList.add('hidden'));
    visible.forEach(c => { c.classList.remove('hidden'); grid.appendChild(c); });
    updateCount(visible);
  }

  catBtns.forEach(btn => {
    btn.addEventListener('click', () => {
      catBtns.forEach(b => { b.classList.remove('active'); b.classList.remove('bg-brand-500','text-white','border-brand-500'); b.classList.add('bg-white','dark:bg-[#1a1a20]','text-gray-700','dark:text-gray-300','border-gray-200','dark:border-gray-700'); });
      btn.classList.add('active');
      btn.classList.remove('bg-white','dark:bg-[#1a1a20]','text-gray-700','dark:text-gray-300','border-gray-200','dark:border-gray-700');
      btn.classList.add('bg-brand-500','text-white','border-brand-500');
      currentCat = btn.dataset.cat;
      filterAndSort();
    });
  });

  function doSearch() { currentSearch = searchInput ? searchInput.value.trim() : ''; filterAndSort(); }
  if(searchBtn) searchBtn.addEventListener('click', doSearch);
  if(searchInput) searchInput.addEventListener('keyup', (e) => { if(e.key === 'Enter') doSearch(); });
  if(sortSelect) sortSelect.addEventListener('change', filterAndSort);

  filterAndSort();
})();
</script>
'''

# Assemble final HTML
html = f'''<!DOCTYPE html>
<html lang="fr" class="scroll-smooth">
{head}
{body_open}

{header}

{mobile_nav}

{page_header}

{category_buttons}

{products_section_start}
{product_cards}
{products_section_end}

{footer.replace('</body>', filter_script + '</body>')}
'''

with open('produits.html', 'w', encoding='utf-8') as f:
    f.write(html)

print("produits.html generated successfully!")
print(f"Total products: {len(cards)}")
