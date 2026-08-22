# YieldFeeds Listings Widget — Google Tag Manager template

Official Google Tag Manager web template for [YieldFeeds](https://yieldfeeds.com), a feed-based CPC advertising platform. Publishers use this tag to place a native listings carousel on their site and earn per click, without writing code.

## What the tag does

Loads `https://yieldfeeds.com/embed.js` and renders an image-card carousel on your page. The widget:

- sizes itself to its container — cards fit the available width, with arrows and swipe to page through the listings, wrapping around at both ends;
- counts an impression only when a card actually enters the viewport;
- refreshes itself on client-side route changes, so it keeps working on single-page apps and soft-navigation sites;
- collapses to zero height when no ads are available, so your layout is never disturbed;
- isolates its own styling (Shadow DOM) and never reads or writes your page outside its container.

## Setup

1. **Templates → Tag Templates → New**, open the overflow menu → **Import**, select `template.tpl`, then **Save**.
2. **Tags → New**, choose *YieldFeeds Listings Widget*.
3. Enter your **Placement ID** from the YieldFeeds publisher dashboard. That is the only field.
4. Give it the **Initialization - All Pages** trigger (or an Initialization trigger limited to the pages that should show ads), then publish.

> **Use Initialization - All Pages, not the plain "All Pages" trigger.** "All Pages" fires on the
> `gtm.js` event, which your *page's* GTM snippet pushes into `dataLayer` before the container
> script loads. If your site hand-rolls that snippet - particularly if it also loads GA4's
> `gtag/js` onto the same `dataLayer` - that queued event can be lost, and a tag triggered on it
> then never fires: no widget, and no request ever reaching YieldFeeds, so nothing shows up in
> your reporting either. `Initialization - All Pages` fires on `gtm.init`, which GTM synthesizes
> itself at container initialization, so it does not depend on the page pushing anything.
> Symptom to watch for: the widget renders in one browser but not another on the same page,
> while your other tags are unaffected.

The tag is safe to fire more than once, so extra triggers are free: `injectScript` uses a cache
key, so the widget script is fetched and executed only once per page, and `load()` is a no-op
against a container that is already mounted.

## Configuration

| Field | Required | Description |
| --- | --- | --- |
| Placement ID | yes | Identifies your ad slot; issued in the YieldFeeds publisher dashboard. |

Everything else about a placement — where on the page it renders, which card style it uses, and whether it stores a visitor id — is configured on the placement itself in your YieldFeeds dashboard. That keeps this tag to a single field, and lets you move or restyle a placement later without republishing your GTM container.

If you have not set a container selector on the placement, the widget looks for a `<div data-yieldfeeds="YOUR_PLACEMENT_ID"></div>` on the page instead, and renders there.

## Permissions

- **Inject script** — `https://yieldfeeds.com/embed.js`, the widget loader.
- **Access globals** — `yieldfeeds.load` (execute only), used to load the placement.

## Privacy

By default the widget stores one random identifier in first-party `localStorage` under the key `yf_id`, used solely to de-duplicate repeat clicks so advertisers are not billed twice for the same visitor. No cookies, no third-party storage, no personal data. IP addresses are hashed before storage and never retained in raw form.

For consent-gated setups, tick **Do not store a visitor id** on the placement in your YieldFeeds dashboard (or add `data-yf-noid` to the container element if you use the plain snippet). Click de-duplication then falls back to a server-side hash.

## Support

Full setup guide: <https://yieldfeeds.com/setup>. Open an issue in this repository, or contact the YieldFeeds team through [yieldfeeds.com](https://yieldfeeds.com).

## License

Apache License 2.0 — see [LICENSE](LICENSE).
