/* ========================================
   LEVI Store - JavaScript
   ======================================== */

// ---------- 1. Menu Mobile ----------
document.addEventListener('DOMContentLoaded', () => {
    const menuToggle = document.querySelector('.menu-toggle');
    const mobileNav = document.querySelector('.mobile-nav');
    const mobileOverlay = document.querySelector('.mobile-overlay');

    if (!menuToggle || !mobileNav) return;

    const toggleMenu = () => {
        const isOpen = mobileNav.classList.contains('translate-x-0');
        if (isOpen) {
            mobileNav.classList.remove('translate-x-0');
            mobileNav.classList.add('translate-x-full');
            mobileOverlay.classList.add('hidden');
            mobileOverlay.classList.remove('opacity-100');
            mobileOverlay.classList.add('opacity-0');
            menuToggle.classList.remove('active');
            document.body.style.overflow = '';
        } else {
            mobileNav.classList.add('translate-x-0');
            mobileNav.classList.remove('translate-x-full');
            mobileOverlay.classList.remove('hidden');
            requestAnimationFrame(() => {
                mobileOverlay.classList.remove('opacity-0');
                mobileOverlay.classList.add('opacity-100');
            });
            menuToggle.classList.add('active');
            document.body.style.overflow = 'hidden';
        }
    };

    menuToggle.addEventListener('click', toggleMenu);
    mobileOverlay?.addEventListener('click', toggleMenu);

    mobileNav.querySelectorAll('a').forEach(link => {
        link.addEventListener('click', toggleMenu);
    });
});

// ---------- 2. Dark Mode ----------
document.addEventListener('DOMContentLoaded', () => {
    const toggles = document.querySelectorAll('.dark-mode-toggle');
    const html = document.documentElement;

    const savedTheme = localStorage.getItem('theme');
    if (savedTheme === 'dark') {
        html.classList.add('dark');
    } else if (savedTheme === 'light') {
        html.classList.remove('dark');
    } else if (window.matchMedia('(prefers-color-scheme: dark)').matches) {
        html.classList.add('dark');
    }

    toggles.forEach(btn => {
        btn.addEventListener('click', () => {
            html.classList.toggle('dark');
            localStorage.setItem('theme', html.classList.contains('dark') ? 'dark' : 'light');
        });
    });
});

// ---------- 3. Hero Carousel ----------
document.addEventListener('DOMContentLoaded', () => {
    const slides = document.querySelectorAll('.hero-slide');
    const dots = document.querySelectorAll('.slider-dot');
    const prevBtn = document.querySelector('.slider-prev');
    const nextBtn = document.querySelector('.slider-next');

    if (slides.length === 0) return;

    let current = 0;
    let interval;

    const update = () => {
        slides.forEach((s, i) => {
            s.classList.toggle('active', i === current);
        });
        dots.forEach((d, i) => {
            if (i === current) {
                d.classList.add('bg-brand-500', 'scale-125', 'ring-2', 'ring-brand-500/30');
                d.classList.remove('bg-gray-300', 'dark:bg-white/20');
            } else {
                d.classList.remove('bg-brand-500', 'scale-125', 'ring-2', 'ring-brand-500/30');
                d.classList.add('bg-gray-300', 'dark:bg-white/20');
            }
        });
    };

    const next = () => { current = (current + 1) % slides.length; update(); };
    const prev = () => { current = (current - 1 + slides.length) % slides.length; update(); };

    nextBtn?.addEventListener('click', () => { next(); reset(); });
    prevBtn?.addEventListener('click', () => { prev(); reset(); });

    dots.forEach((dot, i) => {
        dot.addEventListener('click', () => { current = i; update(); reset(); });
    });

    const start = () => interval = setInterval(next, 4000);
    const reset = () => { clearInterval(interval); start(); };

    update();
    start();
});

// ---------- 4. Panier / Cart System ----------
document.addEventListener('DOMContentLoaded', () => {
    // Retrieve and migrate cart state from older sessions
    let cart = JSON.parse(localStorage.getItem('levi_cart')) || [];
    
    // Schema Migration (English keys to French keys)
    cart = cart.map(item => {
        if (item.name && !item.nom) {
            return {
                id: item.id || item.name.toLowerCase().replace(/[^a-z0-9]/g, '-'),
                nom: item.name,
                prix: item.price || 0,
                quantite: item.qty || 1,
                image: item.image || (item.icon ? `assets/img/products/${item.icon.replace('fa-', '')}.png` : 'assets/img/products/cpu.png'),
                categorie: item.category || 'Composants'
            };
        }
        return item;
    });

    const saveCart = () => {
        localStorage.setItem('levi_cart', JSON.stringify(cart));
        updateCartCount();
    };

    const updateCartCount = () => {
        const count = cart.reduce((sum, item) => sum + item.quantite, 0);
        document.querySelectorAll('.cart-count').forEach(el => {
            el.textContent = count;
        });
    };

    const parsePrice = (text) => {
        const num = text.replace(/[^0-9]/g, '');
        return parseInt(num, 10) || 0;
    };

    const formatPrice = (num) => {
        return num.toLocaleString('fr-FR') + ' MAD';
    };

    // --- Dynamic Toast Notification System ---
    const injectToastContainer = () => {
        if (document.getElementById('toast-container')) return;
        
        const container = document.createElement('div');
        container.id = 'toast-container';
        container.className = 'fixed bottom-6 right-6 z-[9999] flex flex-col gap-3 pointer-events-none max-w-sm w-full px-4 sm:px-0';
        document.body.appendChild(container);

        if (!document.getElementById('toast-custom-styles')) {
            const style = document.createElement('style');
            style.id = 'toast-custom-styles';
            style.textContent = `
                @keyframes toast-slide-in {
                    from { transform: translateX(120%); opacity: 0; }
                    to { transform: translateX(0); opacity: 1; }
                }
                @keyframes toast-slide-out {
                    from { transform: translateX(0); opacity: 1; }
                    to { transform: translateX(120%); opacity: 0; }
                }
                .toast-enter {
                    animation: toast-slide-in 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                }
                .toast-exit {
                    animation: toast-slide-out 0.4s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                }
            `;
            document.head.appendChild(style);
        }
    };

    const showToast = (product) => {
        injectToastContainer();
        const container = document.getElementById('toast-container');

        const toast = document.createElement('div');
        toast.className = 'toast-enter pointer-events-auto flex items-center gap-4 bg-white dark:bg-[#1a1a20] text-gray-800 dark:text-white px-4 py-3.5 rounded-2xl shadow-[0_10px_30px_rgba(0,0,0,0.15)] dark:shadow-[0_10px_30px_rgba(0,0,0,0.3)] border border-gray-100 dark:border-gray-800 border-l-4 border-l-brand-500 w-full transition-all';
        
        toast.innerHTML = `
            <div class="w-11 h-11 rounded-xl bg-gray-50 dark:bg-white/5 flex items-center justify-center overflow-hidden flex-shrink-0 border border-gray-100 dark:border-gray-800">
                <img src="${product.image}" alt="${product.nom}" class="w-full h-full object-cover">
            </div>
            <div class="flex-grow">
                <h4 class="text-sm font-bold text-gray-900 dark:text-white line-clamp-1">${product.nom}</h4>
                <p class="text-xs text-brand-500 font-semibold flex items-center gap-1.5 mt-0.5">
                    Produit ajouté au panier ✓
                </p>
            </div>
            <button class="text-gray-400 hover:text-gray-600 dark:hover:text-gray-200 transition-colors self-start p-1" aria-label="Fermer">
                <i class="fas fa-times text-xs"></i>
            </button>
        `;

        // Click close trigger
        toast.querySelector('button').addEventListener('click', () => {
            toast.classList.remove('toast-enter');
            toast.classList.add('toast-exit');
            toast.addEventListener('animationend', () => {
                toast.remove();
            });
        });

        container.appendChild(toast);

        // Auto destroy after 4 seconds
        setTimeout(() => {
            if (toast.parentElement) {
                toast.classList.remove('toast-enter');
                toast.classList.add('toast-exit');
                toast.addEventListener('animationend', () => {
                    toast.remove();
                });
            }
        }, 4000);
    };

    // --- Dynamic Stock & State Synchronizer ---
    const syncProductButtons = () => {
        document.querySelectorAll('.product-card').forEach(card => {
            const btn = card.querySelector('button');
            if (!btn) return;
            
            const id = card.dataset.id || card.dataset.name.toLowerCase().replace(/[^a-z0-9]/g, '-');
            const stock = parseInt(card.dataset.stock);
            
            // If stock is NaN (not set), treat it as infinite/large (e.g. 99)
            const maxStock = isNaN(stock) ? 99 : stock;
            
            const inCart = cart.find(item => item.id === id);
            const qtyInCart = inCart ? inCart.quantite : 0;

            if (maxStock === 0) {
                // Out of stock initially
                btn.disabled = true;
                btn.innerHTML = 'Rupture de stock <i class="fas fa-ban ml-2"></i>';
                btn.className = 'w-full py-2.5 rounded-xl border-2 border-gray-200 bg-gray-100 text-gray-400 dark:border-gray-800 dark:bg-gray-800/40 dark:text-gray-600 cursor-not-allowed pointer-events-none transition-all flex items-center justify-center gap-2';
            } else if (qtyInCart >= maxStock) {
                // Out of stock because quantity in cart equals stock limit
                btn.disabled = true;
                btn.innerHTML = 'Rupture de stock <i class="fas fa-ban ml-2"></i>';
                btn.className = 'w-full py-2.5 rounded-xl border-2 border-gray-200 bg-gray-100 text-gray-400 dark:border-gray-800 dark:bg-gray-800/40 dark:text-gray-600 cursor-not-allowed pointer-events-none transition-all flex items-center justify-center gap-2';
            } else {
                // Normal operational state
                btn.disabled = false;
                btn.innerHTML = 'Ajouter au panier <i class="fas fa-shopping-cart text-sm"></i>';
                btn.className = 'w-full py-2.5 rounded-xl border-2 border-brand-500 text-brand-500 font-semibold hover:bg-brand-500 hover:text-white transition-all flex items-center justify-center gap-2';
            }
        });
    };

    // Listen for clicks on the buttons
    document.querySelectorAll('.product-card button').forEach(btn => {
        btn.addEventListener('click', (e) => {
            const card = e.currentTarget.closest('.product-card');
            if (!card) return;

            const id = card.dataset.id || card.dataset.name.toLowerCase().replace(/[^a-z0-9]/g, '-');
            const nom = card.dataset.name || card.querySelector('h3')?.textContent.trim() || 'Produit';
            const priceText = card.dataset.price || card.querySelector('.text-brand-500')?.textContent.trim() || '0 MAD';
            const prix = parsePrice(priceText);
            const image = card.dataset.image || card.querySelector('img')?.getAttribute('src') || 'assets/img/products/cpu.png';
            const categorie = card.dataset.category || card.querySelector('p')?.textContent.trim() || 'Composants';
            
            const stock = parseInt(card.dataset.stock);
            const maxStock = isNaN(stock) ? 99 : stock;

            // Double check guard for inventory limit
            const existing = cart.find(item => item.id === id);
            const currentQty = existing ? existing.quantite : 0;
            if (maxStock === 0 || currentQty >= maxStock) return;

            // --- 1. Loading State ---
            btn.disabled = true;
            btn.innerHTML = '<i class="fas fa-circle-notch fa-spin mr-2"></i> Ajout en cours...';
            btn.className = 'w-full py-2.5 rounded-xl border-2 border-brand-400 text-brand-500 font-semibold transition-all flex items-center justify-center gap-2 cursor-wait';

            // Simulate server / API response delay (500ms)
            setTimeout(() => {
                // --- 2. Add to Local Storage State ---
                const inCartItem = cart.find(item => item.id === id);
                if (inCartItem) {
                    inCartItem.quantite += 1;
                } else {
                    cart.push({ id, nom, prix, quantite: 1, image, categorie });
                }
                saveCart();

                // Trigger visual Toast notification
                showToast({ id, nom, prix, image });

                // --- 3. Success State ---
                btn.innerHTML = '<i class="fas fa-check mr-2"></i> Ajouté !';
                btn.className = 'w-full py-2.5 rounded-xl border-2 border-green-500 bg-green-500 text-white font-semibold transition-all flex items-center justify-center gap-2';

                // --- 4. Revert state after 2 seconds ---
                setTimeout(() => {
                    syncProductButtons();
                }, 2000);

            }, 500);
        });
    });

    // Panier page functionality
    const cartTableBody = document.querySelector('table tbody');
    if (cartTableBody && window.location.pathname.includes('panier')) {
        const renderCart = () => {
            cartTableBody.innerHTML = '';
            let subtotal = 0;

            if (cart.length === 0) {
                cartTableBody.innerHTML = `
                    <tr>
                        <td colspan="5" class="px-6 py-12 text-center text-gray-500 dark:text-gray-400">
                            <i class="fas fa-shopping-cart text-4xl mb-4 text-brand-500/40"></i>
                            <p>Votre panier est vide.</p>
                            <a href="produits.html" class="inline-block mt-4 text-brand-500 hover:underline">Découvrir nos produits</a>
                        </td>
                    </tr>
                `;
            } else {
                cart.forEach((item, index) => {
                    const total = item.prix * item.quantite;
                    subtotal += total;
                    const row = document.createElement('tr');
                    row.className = 'group border-b border-gray-100 dark:border-gray-800';
                    row.innerHTML = `
                        <td class="px-6 py-5">
                            <div class="flex items-center gap-4">
                                <img src="${item.image}" alt="${item.nom}" class="w-12 h-12 object-cover rounded-xl border border-gray-200 dark:border-gray-800 shadow-sm">
                                <div>
                                    <h4 class="font-semibold text-gray-900 dark:text-white text-sm">${item.nom}</h4>
                                    <p class="text-xs text-gray-500 dark:text-gray-400">${item.categorie}</p>
                                </div>
                            </div>
                        </td>
                        <td class="px-6 py-5 text-gray-700 dark:text-gray-300">${formatPrice(item.prix)}</td>
                        <td class="px-6 py-5">
                            <input type="number" value="${item.quantite}" min="1" data-index="${index}" class="cart-qty w-14 px-2 py-2 text-center bg-gray-50 dark:bg-[#0a0a0f] border border-gray-200 dark:border-gray-700 rounded-lg text-gray-900 dark:text-gray-200 focus:outline-none focus:border-brand-500">
                        </td>
                        <td class="px-6 py-5 font-semibold text-gray-900 dark:text-white">${formatPrice(total)}</td>
                        <td class="px-6 py-5">
                            <button class="cart-remove w-9 h-9 flex items-center justify-center text-red-500 hover:bg-red-50 dark:hover:bg-red-500/10 rounded-lg transition-colors" data-index="${index}">
                                <i class="fas fa-trash"></i>
                            </button>
                        </td>
                    `;
                    cartTableBody.appendChild(row);
                });
            }

            // Update summary
            const tva = Math.round(subtotal * 0.20);
            const total = subtotal + tva;

            const summaryContainer = document.querySelector('.lg\\:col-span-1');
            if (summaryContainer) {
                const rows = summaryContainer.querySelectorAll('.flex.justify-between');
                if (rows[0]) rows[0].querySelector('span:last-child').textContent = formatPrice(subtotal);
                if (rows[2]) rows[2].querySelector('span:last-child').textContent = formatPrice(tva);
                const totalEl = summaryContainer.querySelector('.flex.justify-between.pt-5');
                if (totalEl) totalEl.querySelector('span:last-child').textContent = formatPrice(total);
            }

            // Re-attach quantity listeners
            cartTableBody.querySelectorAll('.cart-qty').forEach(input => {
                input.addEventListener('change', (e) => {
                    const idx = parseInt(e.target.dataset.index);
                    const val = parseInt(e.target.value);
                    if (val < 1) {
                        cart.splice(idx, 1);
                    } else {
                        cart[idx].quantite = val;
                    }
                    saveCart();
                    renderCart();
                });
            });

            // Re-attach removal listeners
            cartTableBody.querySelectorAll('.cart-remove').forEach(btn => {
                btn.addEventListener('click', (e) => {
                    const idx = parseInt(e.currentTarget.dataset.index);
                    cart.splice(idx, 1);
                    saveCart();
                    renderCart();
                });
            });
        };

        renderCart();

        // Checkout button
        const checkoutBtn = document.querySelector('button.w-full.mt-6, button[class*="from-brand-500"]');
        if (checkoutBtn && checkoutBtn.textContent.includes('Passer')) {
            checkoutBtn.addEventListener('click', () => {
                if (cart.length === 0) {
                    alert('Votre panier est vide !');
                } else {
                    alert('Commande passée avec succès ! Merci pour votre achat.');
                    cart = [];
                    saveCart();
                    renderCart();
                }
            });
        }
    }

    // Initial button state sync & count sync on load
    syncProductButtons();
    updateCartCount();
});

// ---------- 5. Product Filtering & Sorting ----------
document.addEventListener('DOMContentLoaded', () => {
    const categoryBtns = document.querySelectorAll('.cat-btn');
    const productCards = document.querySelectorAll('.product-card');
    const productsGrid = document.getElementById('products-grid');
    const productCount = document.getElementById('product-count');
    const searchInput = document.getElementById('search-input');
    const sortSelect = document.getElementById('sort-select');

    if (!productsGrid || productCards.length === 0) return;

    let currentCategory = 'all';
    let searchQuery = '';
    let currentSort = 'default';

    // Helper function to update products visibility
    const updateProducts = () => {
        let count = 0;
        let visibleCards = [];

        productCards.forEach(card => {
            // Check for category using data-category, default to 'all' if not present
            const category = card.dataset.category || 'all';
            const name = card.dataset.name ? card.dataset.name.toLowerCase() : '';
            
            // For RAM, there seems to be a strange character "MÃ©moire RAM", handle encoding issue safely
            // In the HTML it is `data-category="MÃ©moire RAM"` but button is `data-cat="Mémoire RAM"`
            const cleanCategory = category.replace("Ã©", "é");
            
            const matchCategory = currentCategory === 'all' || cleanCategory === currentCategory || category === currentCategory;
            const matchSearch = name.includes(searchQuery);

            if (matchCategory && matchSearch) {
                card.classList.remove('hidden');
                visibleCards.push(card);
                count++;
            } else {
                card.classList.add('hidden');
            }
        });

        // Sorting
        if (currentSort !== 'default') {
            visibleCards.sort((a, b) => {
                const priceA = parseFloat(a.dataset.price || 0);
                const priceB = parseFloat(b.dataset.price || 0);
                const nameA = (a.dataset.name || '').toLowerCase();
                const nameB = (b.dataset.name || '').toLowerCase();

                if (currentSort === 'price-asc') return priceA - priceB;
                if (currentSort === 'price-desc') return priceB - priceA;
                if (currentSort === 'name') return nameA.localeCompare(nameB);
                return 0;
            });

            // Re-append to grid in sorted order
            visibleCards.forEach(card => productsGrid.appendChild(card));
        }

        // Update product count text
        if (productCount) {
            productCount.textContent = `Affichage de ${count} produit${count !== 1 ? 's' : ''}`;
        }
    };

    // Category Buttons Logic
    categoryBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            // Toggle active styling
            categoryBtns.forEach(b => {
                b.classList.remove('active', 'bg-brand-500', 'text-white');
                // The non-active classes will naturally take over via CSS, but let's make sure inline Tailwind classes are handled if they exist
            });
            
            // Only add active. The CSS takes care of the !important overrides
            btn.classList.add('active');

            currentCategory = btn.dataset.cat;
            updateProducts();
        });
    });

    // Search Logic
    if (searchInput) {
        searchInput.addEventListener('input', (e) => {
            searchQuery = e.target.value.toLowerCase();
            updateProducts();
        });
    }

    // Sort Logic
    if (sortSelect) {
        sortSelect.addEventListener('change', (e) => {
            currentSort = e.target.value;
            updateProducts();
        });
    }

    // Initial render
    updateProducts();
});

// ---------- 6. AI Filtering Assistant ----------
document.addEventListener('DOMContentLoaded', () => {
    const fab       = document.getElementById('ai-fab');
    const panel     = document.getElementById('ai-panel');
    const closeBtn  = document.getElementById('ai-close');
    const input     = document.getElementById('ai-input');
    const sendBtn   = document.getElementById('ai-send');
    const messages  = document.getElementById('ai-messages');
    const chips     = document.querySelectorAll('.ai-chip');

    if (!fab || !panel) return;

    // ── Toggle panel ──────────────────────────────────────────
    const openPanel  = () => { panel.classList.add('open'); input && input.focus(); };
    const closePanel = () => panel.classList.remove('open');

    fab.addEventListener('click', () => {
        panel.classList.contains('open') ? closePanel() : openPanel();
    });
    closeBtn && closeBtn.addEventListener('click', closePanel);

    // Close if clicking outside
    document.addEventListener('click', (e) => {
        if (!panel.contains(e.target) && e.target !== fab && !fab.contains(e.target)) {
            closePanel();
        }
    });

    // ── Message helpers ────────────────────────────────────────
    const addMsg = (text, type = 'bot') => {
        const wrap = document.createElement('div');
        wrap.className = `ai-msg ${type}`;
        if (type === 'bot') {
            wrap.innerHTML = `<div class="msg-avatar">🤖</div><div class="bubble">${text}</div>`;
        } else {
            wrap.innerHTML = `<div class="bubble">${text}</div>`;
        }
        messages.appendChild(wrap);
        messages.scrollTop = messages.scrollHeight;
    };

    const showTyping = () => {
        const el = document.createElement('div');
        el.className = 'ai-msg bot';
        el.id = 'ai-typing';
        el.innerHTML = `<div class="msg-avatar">🤖</div>
            <div class="bubble" style="padding:0">
                <div class="typing-bubble"><span></span><span></span><span></span></div>
            </div>`;
        messages.appendChild(el);
        messages.scrollTop = messages.scrollHeight;
        return el;
    };

    const removeTyping = () => {
        const el = document.getElementById('ai-typing');
        if (el) el.remove();
    };

    // ── NLP Engine ────────────────────────────────────────────
    // Maps keywords → category data-cat values
    const categoryMap = [
        { cat: 'Processeurs',     btn: 'CPU',         keywords: ['cpu','processeur','processor','i9','i7','i5','ryzen','intel','amd cpu'] },
        { cat: 'Cartes Graphiques', btn: 'GPU',       keywords: ['gpu','carte graphique','graphics','rtx','rx','nvidia','radeon','amd gpu','graphique'] },
        { cat: 'Mémoire RAM',     btn: 'RAM',         keywords: ['ram','mémoire','memoire','memory','ddr5','ddr4','dimm','vengeance','trident','fury'] },
        { cat: 'Cartes Mères',   btn: 'Cartes Mères', keywords: ['carte mère','carte mere','motherboard','mère','mere','rog','z790','b650','x670'] },
        { cat: 'Stockage',        btn: 'SSD',         keywords: ['ssd','stockage','storage','nvme','m.2','samsung 990','disque'] },
        { cat: 'Alimentation',    btn: 'PSU',         keywords: ['psu','alimentation','power supply','rm1000','corsair rm','watt'] },
    ];

    const sortMap = [
        { sort: 'price-asc',  keywords: ['moins cher','pas cher','croissant','ascending','low','cheap','budget','économique'] },
        { sort: 'price-desc', keywords: ['plus cher','cher','décroissant','descending','high','premium','expensive'] },
        { sort: 'name',       keywords: ['alphabétique','alphabet','a-z','nom','name'] },
        { sort: 'default',    keywords: ['défaut','default','normal','original','reset tri','réinitialiser'] },
    ];

    const resetKeywords = ['tout','tous','all','afficher tout','reset','réinitialiser','toutes les catégories','complet','all products'];

    // Extract max price from text: "moins de 5000", "< 3000", "max 8000"
    const extractMaxPrice = (text) => {
        const patterns = [
            /moins\s+de\s+(\d[\d\s]*)/i,
            /max(?:imum)?\s*[:=]?\s*(\d[\d\s]*)/i,
            /inf[eé]rieur\s+[aà]\s+(\d[\d\s]*)/i,
            /<\s*(\d[\d\s]*)/,
            /en\s+dessous\s+de\s+(\d[\d\s]*)/i,
            /jusqu'[aà]\s+(\d[\d\s]*)/i,
            /budget\s+(\d[\d\s]*)/i,
        ];
        for (const p of patterns) {
            const m = text.match(p);
            if (m) return parseInt(m[1].replace(/\s/g,''), 10);
        }
        return null;
    };

    // ── Parse & Execute ───────────────────────────────────────
    const applyFilterFromAI = (raw) => {
        const q = raw.toLowerCase().trim();

        let detectedCategory = null;
        let detectedSort     = null;
        let detectedMaxPrice = extractMaxPrice(q);
        let isReset          = resetKeywords.some(k => q.includes(k));

        // Detect category
        for (const entry of categoryMap) {
            if (entry.keywords.some(k => q.includes(k))) {
                detectedCategory = entry;
                break;
            }
        }

        // Detect sort
        for (const entry of sortMap) {
            if (entry.keywords.some(k => q.includes(k))) {
                detectedSort = entry.sort;
                break;
            }
        }

        // Apply to page ─────────────────────────────
        const productCards = document.querySelectorAll('.product-card');
        const categoryBtns = document.querySelectorAll('.cat-btn');
        const sortSelect   = document.getElementById('sort-select');
        const productCount = document.getElementById('product-count');
        const productsGrid = document.getElementById('products-grid');

        if (!productsGrid) return { count: 0, category: 'inconnue', sort: null, maxPrice: null };

        // Reset active buttons
        categoryBtns.forEach(b => b.classList.remove('active'));

        // Determine active category
        let targetCat = null;
        if (isReset && !detectedCategory) {
            // Show all
            const allBtn = document.querySelector('.cat-btn[data-cat="all"]');
            if (allBtn) allBtn.classList.add('active');
        } else if (detectedCategory) {
            // Activate matching button
            categoryBtns.forEach(b => {
                if (b.dataset.cat === detectedCategory.btn || b.dataset.cat === detectedCategory.cat) {
                    b.classList.add('active');
                    targetCat = b.dataset.cat;
                }
            });
            if (!targetCat) targetCat = detectedCategory.cat;
        }

        // Apply sort
        if (detectedSort && sortSelect) {
            sortSelect.value = detectedSort;
        }

        // Filter & render
        let count = 0;
        let visibleCards = [];

        productCards.forEach(card => {
            const category = (card.dataset.category || '').replace('Ã©','é');
            const name     = (card.dataset.name || '').toLowerCase();
            const price    = parseInt(card.dataset.price || 0);

            let show = true;

            // Category filter
            if (!isReset || detectedCategory) {
                if (detectedCategory) {
                    show = show && (category === detectedCategory.cat || category.replace('Ã©','é') === detectedCategory.cat);
                }
            }

            // Price filter
            if (detectedMaxPrice) {
                show = show && price <= detectedMaxPrice;
            }

            if (show) {
                card.classList.remove('hidden');
                visibleCards.push(card);
                count++;
            } else {
                card.classList.add('hidden');
            }
        });

        // Apply sort order
        const sortVal = detectedSort || (sortSelect ? sortSelect.value : 'default');
        if (sortVal !== 'default') {
            visibleCards.sort((a,b) => {
                const pA = parseFloat(a.dataset.price||0), pB = parseFloat(b.dataset.price||0);
                const nA = (a.dataset.name||'').toLowerCase(), nB = (b.dataset.name||'').toLowerCase();
                if (sortVal === 'price-asc')  return pA - pB;
                if (sortVal === 'price-desc') return pB - pA;
                if (sortVal === 'name')       return nA.localeCompare(nB);
                return 0;
            });
            visibleCards.forEach(c => productsGrid.appendChild(c));
        }

        if (productCount) {
            productCount.textContent = `Affichage de ${count} produit${count !== 1 ? 's' : ''}`;
        }

        return {
            count,
            category: detectedCategory ? detectedCategory.btn : (isReset ? 'Tous' : null),
            sort: detectedSort,
            maxPrice: detectedMaxPrice
        };
    };

    // ── Build AI response text ─────────────────────────────────
    const buildResponse = ({ count, category, sort, maxPrice }) => {
        let reply = '';

        if (count === 0) {
            reply = `😔 Aucun produit ne correspond à votre recherche.
                <br><br>Essayez de modifier les filtres ou tapez <em>"tout afficher"</em>.`;
            return reply;
        }

        if (category && category !== 'null') {
            reply += `✅ Filtrage <strong>${category}</strong> appliqué.`;
        }
        if (maxPrice) {
            reply += ` Prix max : <strong>${maxPrice.toLocaleString('fr-FR')} MAD</strong>.`;
        }
        if (sort) {
            const sortLabels = { 'price-asc': '📉 Prix croissant', 'price-desc': '📈 Prix décroissant', 'name': '🔤 Alphabétique', 'default': '🔄 Par défaut' };
            reply += `<br>Tri : <strong>${sortLabels[sort] || sort}</strong>.`;
        }

        reply += `<br><br><span class="ai-result-tag">✦ ${count} produit${count > 1 ? 's' : ''} trouvé${count > 1 ? 's' : ''}</span>`;
        return reply || `Voici ${count} produit${count > 1 ? 's' : ''} pour vous ! 🎯`;
    };

    // ── Handle user query ─────────────────────────────────────
    const handleQuery = (query) => {
        if (!query.trim()) return;

        // Show user message
        addMsg(query, 'user');
        if (input) input.value = '';

        // Show typing
        const typing = showTyping();

        // Simulate processing delay
        setTimeout(() => {
            removeTyping();
            const result = applyFilterFromAI(query);
            const response = buildResponse(result);
            addMsg(response, 'bot');
        }, 600);
    };

    // ── Events ────────────────────────────────────────────────
    sendBtn && sendBtn.addEventListener('click', () => {
        handleQuery(input ? input.value : '');
    });

    input && input.addEventListener('keydown', (e) => {
        if (e.key === 'Enter') handleQuery(input.value);
    });

    chips.forEach(chip => {
        chip.addEventListener('click', (e) => {
            e.stopPropagation();
            handleQuery(chip.dataset.query);
        });
    });
});
