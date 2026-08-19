# YieldFeeds Listings Widget — Google Tag Manager template

Official Google Tag Manager web template for [YieldFeeds](https://yieldfeeds.com), a feed-based CPC advertising platform. Publishers use this tag to place a native listings carousel on their site and earn per click, without writing code.

## What the tag does

Loads `https://yieldfeeds.com/embed.js` and renders an image-card carousel into a container on your page. The widget:

- sizes itself to its container — cards fit the available width, swipeable through the pool of listings;
- counts an impression only when a card actually enters the viewport;
- collapses to zero height when no ads are available, so your layout is never disturbed;
- isolates its own styling (Shadow DOM) and never reads or writes your page outside its container.

## Setup

1. **Templates → Tag Templates → New**, open the overflow menu → **Import**, select `template.tpl`, then **Save**.
2. **Tags → New**, choose *YieldFeeds Listings Widget*.
3. Enter your **Placement ID** from the YieldFeeds publisher dashboard.
4. Either set a **Container CSS selector** (the widget mounts inside the first matching element), or leave it blank and add `<div data-yieldfeeds="YOUR_PLACEMENT_ID"></div>` to your page where the ads should appear.
5. Optionally tick **Disable visitor id storage** for consent-gated setups (see Privacy below).
6. Trigger on the pages that should show ads, then publish.

## Configuration

| Field | Required | Description |
| --- | --- | --- |
| Placement ID | yes | Identifies your ad slot; issued in the YieldFeeds publisher dashboard. |
| Container CSS selector | no | Mounts the widget inside the first matching element. Leave blank to use a `data-yieldfeeds` div instead. |
| Disable visitor id storage | no | Suppresses the first-party `localStorage` identifier described below. |

## Permissions

- **Inject script** — `https://yieldfeeds.com/embed.js`, the widget loader.
- **Access globals** — `yieldfeeds.mount` (execute only), used to mount into your chosen container selector.

## Privacy

By default the widget stores one random identifier in first-party `localStorage` under the key `yf_id`, used solely to de-duplicate repeat clicks so advertisers are not billed twice for the same visitor. No cookies, no third-party storage, no personal data. IP addresses are hashed before storage and never retained in raw form. Tick **Disable visitor id storage** (or add `data-yf-noid` to the container element) to switch it off entirely; click de-duplication then falls back to a server-side hash.

## Support

Open an issue in this repository, or contact the YieldFeeds team through [yieldfeeds.com](https://yieldfeeds.com).

## License

Apache License 2.0 — see [LICENSE](LICENSE).
