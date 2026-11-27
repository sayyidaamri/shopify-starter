# Rules for AI agents building Shopify themes with shopify-starter

A build prompt names a **mode** (Clone or Own version) and one or more **reference repos** (static HTML/CSS/JS sites under github.com/sayyidaamri).

## Set up (always)
1. Clone `github.com/sayyidaamri/shopify-starter` and run `./scripts/new-theme.sh <new-folder>`. This clones the official **Shopify Horizon** theme and adds the overlay sections from this repo.
2. Push the result to a **new private repo**. Do not publish a Horizon-based theme publicly: its licence only allows delivery directly to a merchant for their own store (see `NOTICE.md`).
3. Clone every reference repo and read its real markup, CSS and JS before writing code.

## Structure
- Keep Horizon's architecture: `layout/`, `sections/`, `blocks/`, `snippets/`, `templates/*.json`, `config/settings_schema.json`, `locales/`.
- **Each reference section** → a new section file `sections/<brand>-<name>.liquid` (or a theme block in `blocks/` when it should nest inside Horizon sections). Use `{% stylesheet %}` / `{% javascript %}` inside the file or a dedicated asset in `assets/`.
- **Everything editable in the theme editor**: copy, images, links and lists go into section/block `settings` and `blocks`, never hard-coded.
- **Products, collections, prices and cart** always come from Shopify objects (`product`, `collection`, `cart`, `routes`), never from static HTML.
- **Repeated content** (FAQ, features, testimonials, team) → section blocks, or metaobjects when it is shared across pages.
- Page layouts → `templates/*.json` (add the new sections there in the right order).
- Design tokens → map the reference colours and fonts to `config/settings_data.json` (colour schemes, typography) before writing custom CSS.
- Overlay sections ready to use: `starter-hero`, `starter-feature-grid`, `starter-faq`.

## Checks
- Run `shopify theme check` and fix errors.
- Preview with `shopify theme dev --store <store>.myshopify.com`; push as an unpublished theme with `shopify theme push --unpublished`.
- Log every asset in `ASSETS.md`. Shopify themes cannot be hosted on Vercel.

## Mode: Clone
- Rebuild the reference site 1:1 as a Shopify theme: **same layout, sections, motion, copy, images, video, audio and pages**.
- Upload the reference images and video as theme assets or to Files, set them as section defaults, and recreate the reference products/collections as sample data if the store is empty.
- Change only the technical structure. Do not redesign, rename or rewrite anything.

## Mode: Own version
- Build an original theme from the brief, reusing each reference repo's structure and engine for its role.
- Replace the reference identity: brand, copy, logo, images, locations, prices.
- Assets: photos from Unsplash, video from Pexels or Mixkit, sound from Mixkit, Freesound (CC0) or Pixabay. Sound never autoplays and has a visible toggle.
- Note in the README which patterns came from which reference repo.
