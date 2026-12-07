# NCKLSTORE — handoff for another Claude

Paste this whole file into the new Claude, and attach the ZIP (index.html + img/ folder).

> CURRENT DESIGN (read first): "NCKLSTORE 2", see the last section of this file. Where older design notes disagree, the last section wins. Keep `img/` AND `fx/` next to index.html.

## What this is
NCKLSTORE: a Georgian-language single-page online store for keyboards and mice.
It is one self-contained `index.html` (HTML + CSS + JS, no backend) that loads product photos from `img/`.
Currently 14 products (keyboards, mice, controllers & other devices):
- Keyboards: Epomaker RT75 (₾179.99, was 289.99), Aula F75 (149.99 / 269.99), Epomaker Hack70 (159.99 / 229.99), Attack Shark R86HE Magnetic (179.99 / 319.99), Redragon EISA K768 PRO (149.99 / 219.99), Redragon TERRAFLARE K762 PRO (149.99 / 219.99), Kemove K98E (169.99 / 239.99)
- Mice: Yunzii M2 (149.99 / 229.99), Yunzii M1 (89.99 / 129.99), ATK Blazing Sky Phantom (239.99 / 319.99), ATK Blazing Sky F1 V3 Ultimate+ Frosted (139.99 / 219.99)

## First step for the new Claude
1. Take `index.html` and the `img/` folder exactly as they are. Do NOT rewrite the site from scratch.
2. Publish it as a web page/artifact (keep `img/...` relative paths working), or open it locally.
3. Make further changes by editing `index.html` only. Product data lives in the `PRODUCTS` array.

## Design and behaviour that must stay
- Dark premium design: bg #0B0D12, cards #141821, accents #4D7CFE -> #8B5CF6 (gradient), single dark theme, reduced-motion respected.
- Language: Georgian. Prices in ₾.
- Logo "NCKLSTORE" (NCKL white + STORE accent), sticky header with nav: კლავიატურები / მაუსები / დაგვიკავშირდით / რჩეულები / cart, search box.
- Hero with 2-second photo crossfade of products; the caption shows name + price and clicking opens that product.
- Separate Keyboards and Mice sections; product cards with brand, name, price, struck-out old price, small red "აქცია" label top-left of the photo, discount % pill next to price, green "ახალი" dot label next to the brand, heart (favorites), "კალათაში" button.
- Hover on a card: overlay with 3 short key specs and a "+ კალათაში" button.
- Clicking a card opens a full Product Details Page at hash `#p-<id>` (e.g. `#p-rt75`): breadcrumbs, big gallery with thumbnails and arrows, click-to-zoom lightbox with +/- and arrows, price/discount, stock "მარაგშია" (all assumed in stock), description, key-facts grid, quantity +/-, add to cart, buy, favorites, full tech-spec list, related products. Browser Back returns to the same scroll position.
- Cart drawer with a 3-step indicator (კალათა / მონაცემები / გაგზავნა), coupon support, checkout form with name, surname, address, phone, optional comment (no payment).
- Order sending: tries an automatic email via FormSubmit to zarquanikolozi@gmail.com; if that fails, the screen offers "Gmail-ით გაგზავნა" (Gmail compose link), "WhatsApp-ით გაგზავნა" (wa.me/995568703660) and copy-text. There is no backend, so orders cannot be verified server-side.
- Spin-the-wheel on first visit: email required; prize weights 10% = 90, 0% = 6, 5% = 2, 20% = 2, 30% = 0 (no odds shown to the user, plain font); the won percentage is applied to the cart automatically (no code entry); bottom-left button changes to "კუპონი −X% · გამოყენება" opening the cart. Limited to one spin per browser (localStorage).
- Contact window: phone +995 568 703 660, email zarquanikolozi@gmail.com.
- Trust block above the footer (no payment needed, exact specs, we will call, help).
- Favorites, search, filters; cart/favorites/spin state in localStorage (always wrapped in try/catch).

## Rules we followed for product content
- Specs are copied from official product pages; contradictory or unstated items are omitted rather than guessed.
- Photos are cut out (background removed) where the original had a plain background; infographic/lifestyle photos stay as originals.
- Old (crossed-out) prices were set by the shop owner's request.

## Open items / ideas
- Real stock status per product (add `stock:false` to a product to show "out of stock").
- Real prices for items that were placeholders earlier, and real delivery/warranty text for the trust block.
- A real backend or hosting (Netlify / Cloudflare Pages) for reliable automatic orders and coupon verification.
- Convert images to WebP for faster loading.
- Alternative red-orange theme was tried and reverted (user preferred the original blue-violet).

## Changes 2026-11-30
- Stock: every product shows "მარაგშია: 1 ცალი" and quantity is capped at stock (default 1; set `stock:N` or `stock:false` per product).
- Wheel weights now: 5% = 50, 0% = 30, 10% = 20, 20% = 0, 30% = 0.
- Images converted to WebP (img/*.webp, max 1600px); paths in index.html updated.
- Added favicon (inline SVG + favicon-32.png), apple-touch-icon.png, meta description, Open Graph/Twitter tags with og.jpg (1200x630). On a real domain change og:image to an absolute URL.
- WhatsApp link (Instagram/YouTube removed by owner) in footer, PDP footer and contact window — edit the `SOCIAL` array.
- Coupon protection: codes are NCKL<pct>-XXXX-SSSS, signed for the % and the email; a coupon counts only if valid and its % has weight > 0. Each win is logged to the owner via FormSubmit. Owner check page: `#kupon`.
- Added Kemove K98E (id k98e, 7 photos img/k98e-1..7.webp; photo 1 cut out). Specs from kemove.com product page + official infographics (size 390 × 140 mm, foam layers).
- Added ATK Blazing Sky F1 V3 Ultimate+ (Frosted Edition), id f1v3, 2 photos. Weight shown as 38 g by owner's request (atk.store lists 41 ±3 g for Frosted). Ambiguous items (battery mAh, latency, MCU, switches, skates) omitted.
- Added Controllers section (cat 'gp', #controllers, nav link) and GameSir T7 Pro Sugar Whirl (id t7pro, 129.99 / 249.99, 7 photos incl. video frame). Specs from gamesir.com. Hamburger menu breakpoint moved to 900px so the longer nav fits.
- Phone layout (<=600px / <=900px header): one-row header with icon-only favorites/cart, compact hero buttons, 1-column trust block, horizontal thumbnail strip, stacked specs, sticky bottom buy bar on product pages (.pbar, moved to <body>), 16px inputs (no iOS zoom), toasts at top, smaller wheel button (hidden on product pages).
- Hosting (GitHub ZaRQuAa/ncklstore, Railway project ncklstore, Caddy Dockerfile): branch main -> service web, https://web-production-4f4eb5eb.up.railway.app (old design); branch v2 -> service ncklstore-2, https://ncklstore-2-production.up.railway.app (this design). Pushes auto-deploy.
- SEO / link previews: html lang="ka", descriptive title + description, canonical, og:locale, Twitter tags, OnlineStore + ItemList JSON-LD in index.html. Per-product share pages p/<id>/index.html (own title, description, og:type product, Product JSON-LD with GEL price) that redirect to /#p-<id>; share images share/<id>.jpg (1200x630). robots.txt + sitemap.xml. Product page has a "გაზიარება" button that shares /p/<id>/. Regenerate p/, share/, sitemap after product changes (generator script was tools/seo.py in the build workspace).
- Added Headsets section (cat 'hs', #headsets, nav link) and Royal Kludge HG101 (id hg101, 129.99 / 214.99, 12 photos). Specs from rkgaming.shop + official parameter image. Hamburger menu now from 1120px down (nav has 5 links).
- Brand filter chips and the product-count line were removed at the owner's request (search and favorites still filter).
- Headsets section merged into 'კონტროლერები & სხვა მოწყობილობები' (#controllers, nav 'კონტროლერები & სხვა'). That grid shows cat 'gp', 'hs' and 'other' — put new non-keyboard/non-mouse items there.
- Removed ATK Blazing Sky Phantom (id atk) with its photos and share page.
- Added XREAL xbx a01+ AR glasses (id xbxa01, cat 'other', 549.99 / 849.99, 6 photos). Specs from tutorials.xreal.com/docs/glasses/xbxa01/spec/.
- Added Attack Shark R5 Ultra Carbon Fiber (id r5ultra, mouse, 169.99 / 229.99, 8 photos). Specs from attackshark.com + official infographics; IPS omitted (page text 650 vs infographic 750).
- 2026-12-07 PHOSPHOR-style redesign (kept NCKLSTORE blue-violet): Sometype Mono font, grain, binary 0/1 text decode (data-scr), 25-segment loader (once per session), CRT-monitor hero with boot text and "dive into the screen" on click/scroll, phosphor statement, sticky 3D keyboard showcase (three.js 0.169 from jsDelivr, keyboard rebuilt from each product's `art` data; falls back to the real photo) with one panel per keyboard, brand marquee that flips with scroll direction, 3D product carousel (all products), cursor bubble. Theme CSS/JS appended at the end of index.html (search "PHOSPHOR-style"). window.NCKL exposes PRODUCTS/factsOf/gel/showPDP for it.
- Showcase now spins the real product photos (CSS 3D tilt driven by scroll + mouse); three.js model removed.
- Statement slogan: 'NCKLSTORE → მაღაზია, სადაც ხარისხი ფასით არ იზომება.' Phone: showcase becomes one card per keyboard with its own photo (tilts on scroll), compact wheel button, smaller statement. Keyboard grid (#keyboards) is hidden unless searching/filtering (body.filtering); nav 'კლავიატურები' goes to #phxShow.
- Animations: headline = big 'ხარისხი' + one small line; auto-typing NCKLSTORE keycaps (tap to press + screen glitch); floating keycaps around the CRT; CRT tilts with pointer (desktop) / scroll (phone) and glitches every 2 s; product cards reveal with a scanline wipe and tilt in 3D under the pointer; heading underline sweep; button ripple.

## NCKLSTORE 2 redesign, 2026-12-07 (replaces the PHOSPHOR look)
- Full-screen product slider: one slide per product, giant model word behind the product, floating 3D pieces from `fx/<id>-a|b|c.webp`, measured panel wipe, autoplay 3.6 s, swipe / arrows / tabs.
- Night palette (#0c0d12, blue #4D7CFE / #3f68ee, violet) mixed with a colour per product. Dark rules are the last CSS block ("mix: the first site's night palette").
- Per-product look (colour, word, hero photo) is the `LOOK` map; `CUT` lists transparent photos. A new product needs a PRODUCTS entry, a LOOK entry and three fx images.
- Product page has a WhatsApp buy button with a ready message (`waText`), coupon included when valid.
- Wheel opens 8 s after the first visit. Keyboards grid is always visible; CRT, loader, showcase and carousel were removed.
- Added FIFINE AmpliTank Ampli1/SC1 (id ampli1, cat 'other', 149.99 / 229.99, 8 photos img/sc1-*.webp). Specs from fifinemicrophone.com + official images; mic gain is the spec table's >45 dB (an infographic says 50 dB). share/*.jpg regenerated in the slider look.
