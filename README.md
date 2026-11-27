# shopify-starter

Production starter for Shopify themes built on the official **[Shopify Horizon](https://github.com/Shopify/horizon)** theme.

This repo is an **overlay**: custom sections plus a setup script and AI build rules. It does not contain Horizon's code (see `NOTICE.md`); the script pulls Horizon straight from Shopify for each new project.

## Quick start

Requirements: Git, [Shopify CLI](https://shopify.dev/docs/storefronts/themes/tools/cli), a Shopify Partner account or development store.

```bash
git clone https://github.com/sayyidaamri/shopify-starter
cd shopify-starter
./scripts/new-theme.sh ../client-theme          # latest Horizon
# or pin a version: ./scripts/new-theme.sh ../client-theme v4.5.0

cd ../client-theme
git remote add origin <new-PRIVATE-repo-url>
git push -u origin HEAD
shopify theme dev --store your-store.myshopify.com
```

Horizon stays configured as the `upstream` remote, so you can pull its updates later:

```bash
git fetch upstream && git merge upstream/main
```

## What the overlay adds

| Section | What it does |
|---|---|
| `starter-hero` | Full-bleed image or video, eyebrow, heading, text, two buttons, overlay and height controls |
| `starter-feature-grid` | Heading + repeatable feature blocks (icon, title, text), 2–4 columns |
| `starter-faq` | Accordion from blocks, with FAQPage JSON-LD |

All settings are editable in the theme editor. Add more sections to `overlay/sections/` and they are copied into every new theme.

## Structure

```
overlay/sections/     Custom sections copied into each new theme
scripts/new-theme.sh  Horizon + overlay → new theme folder
AGENTS.md             Rules for AI agents (Clone and Own version modes)
NOTICE.md             Licence notes
```

## Tech suggestions for a real production store

- **Workflow**: connect the client theme repo to the store with the Shopify GitHub integration so pushes sync to an unpublished theme; publish after review.
- **Quality**: run Theme Check in CI ([theme-check-action](https://github.com/Shopify/theme-check-action)) and Lighthouse CI on preview links.
- **Content**: use metaobjects and metafields for shared content (FAQs, size guides, store info) instead of duplicating section blocks.
- **Apps**: prefer app blocks / theme app extensions over pasted scripts to keep the theme upgrade-safe.
- **Performance**: keep custom JS small, lazy-load below-the-fold media, and use Shopify's responsive `image_url` widths.
