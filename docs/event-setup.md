# ChatGPT Ads Pixel — Community event setup

This is the GTM editor workflow for an independent template. The reference RTB House template reveals inputs for the selected tracking action and lets engineers bind those inputs to existing GTM variables. Use that pattern with one action per tag and an explicit trigger per event. [RTB House web template source](https://github.com/RTBHOUSE/gtm-tag-template/blob/master/template.tpl).

| Action | Fields shown |
| --- | --- |
| Initialize Pixel | Pixel ID and explicit measurement consent. |
| Send event | Pixel ID, event preset, optional event ID, and the fields relevant to the preset. |
| Update measurement consent | Grant or deny. The documented SDK command applies to the page SDK, so this action has no Pixel ID field. |

Use friendly dropdown labels such as **Purchase**, **Checkout started**, and **Product viewed**. Selecting **Custom event** reveals a required custom name. Reveal a plan ID for subscription enrollment. Reveal a content array only for event types that support it. Show value and currency together. Bind the values to GTM variables so the same template works on another site without rewriting its data layer. [OpenAI event shapes](https://developers.openai.com/ads/supported-events) · [OpenAI Pixel consent](https://developers.openai.com/ads/measurement-pixel#control-measurement-consent).

## Casa Living presets

| Preset | Custom Event trigger | ChatGPT Ads event | Bind these fields |
| --- | --- | --- | --- |
| Page view | `page_viewed` | `page_viewed` | Event ID |
| Product or hotel viewed | `contents_viewed` | `contents_viewed` | Event ID, items, value and currency when present |
| Add to cart | `items_added` | `items_added` | Event ID, items, value, currency |
| Checkout started | `checkout_started` | `checkout_started` | Event ID, items, value, currency |
| Purchase or hotel booking | `order_created` | `order_created` | Event ID, items, value, currency |
| Lead submitted | `lead_created` | `lead_created` | Event ID |
| Subscription confirmed | `subscription_created` | `subscription_created` | Event ID, plan ID, items, value, currency |
| Product list viewed | `product_list_viewed` | `custom` with custom name `product_list_viewed` | Event ID, items, currency when present |
| Hotel search completed | `hotel_search_completed` | `custom` with custom name `hotel_search_completed` | Event ID, items, currency when present |

Create Data Layer Variables for `event_id`, `items`, `value`, `currency`, and `plan_id`. Each row uses one exact-match Custom Event trigger. Use the saved-order event for Purchase. A confirmation-page trigger would fire again on refresh. Preserve `event_id` when the same action is also reported by a server.

**Purchase example.** Choose **Send event → Purchase**, bind **Event ID** to `{{DLV – Event ID}}`, **Value** to `{{DLV – Value}}`, **Currency** to `{{DLV – Currency}}`, and **Content items** to `{{DLV – Items}}`. Attach the `order_created` trigger. Casa Living supplies prices in major units. The template converts them to the supported currency's minor units before dispatch. [OpenAI amount semantics](https://developers.openai.com/ads/supported-events#item-and-event-amounts).
