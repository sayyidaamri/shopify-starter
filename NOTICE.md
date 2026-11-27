# Notice: why this repo does not contain Horizon's code

[Shopify Horizon](https://github.com/Shopify/horizon) is published under Shopify's own licence. In short, it allows using the code to build themes for Shopify, and delivering a Horizon-based theme **directly to merchants for their own store**, but it does not allow listing, distributing or otherwise making a Horizon-derived theme available on any channel, including your own website or a public repository. Read the full text in Horizon's `LICENSE.md`.

So this public repo only holds original work by Amri Sayyida:

- `overlay/` – custom sections added on top of Horizon
- `scripts/new-theme.sh` – fetches the official Horizon from Shopify and applies the overlay
- `AGENTS.md` – build rules for AI agents

Each client theme created with the script should live in its **own private repo** and be delivered to that merchant only. This is not legal advice; check the current Horizon licence before each project.
