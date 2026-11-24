# Configuration

Use one tag per exact-match event trigger. Choose a preset and bind the visible fields to GTM variables.

| Field | Applies to | Accepted input |
| --- | --- | --- |
| Action | All | Initialize Pixel, Send event, Update measurement consent |
| Pixel ID | Initialize, Send | Nonempty string copied verbatim from a Web Pixel in Ads Manager, without whitespace. OpenAI documents a required string identifier and does not publish a full character or length rule. |
| Allowed Pixel attestation | Initialize | Boolean checkbox. Confirm automatic advanced matching is disabled for the Pixel. |
| Adopt existing installation | Initialize | Optional Boolean. Use only if the existing callable SDK or queue is managed by another installation that already initialized this Pixel. Verify matching is disabled for every Pixel sharing the SDK and coordinate page-wide consent with its owner. |
| Measurement consent | Initialize, Update | Explicit Grant or Deny |
| Event preset | Send | Any row listed below |
| Custom event name | Custom event preset | Required string, 1–64 ASCII letters, digits, underscores or hyphens. Start and end with a letter or digit. Built-in names are reserved. |
| Event ID | Send | Optional nonempty string, without surrounding whitespace. Send the same ID for the same action when browser and server both report it. |
| Event value | Send | Optional nonnegative number or plain decimal string in major units. Zero is valid. |
| Currency | Send | Uppercase USD, EUR, GBP, CAD, AUD, JPY or KWD. Required when event value or an item price is present. |
| Content items | Compatible Send presets | Optional array resolved by a GTM variable. See the schema below. |
| Plan ID | Enrollment and custom presets | Optional nonempty string without surrounding whitespace. |

Initialize each Pixel before firing its event tags. On pages with multiple Pixels, use one initialization per ID and one Send action or tag per target. The template always uses `measureSingle`. It does not reinitialize an ID already registered by the template. An external installation is preserved. Explicit adoption avoids sending another initialization to an already-managed Pixel.

| Preset | SDK event | Data type |
| --- | --- | --- |
| Page view | `page_viewed` | `contents` |
| Content viewed | `contents_viewed` | `contents` |
| Add to cart | `items_added` | `contents` |
| Checkout started | `checkout_started` | `contents` |
| Purchase or booking | `order_created` | `contents` |
| Lead submitted | `lead_created` | `customer_action` |
| Appointment scheduled | `appointment_scheduled` | `customer_action` |
| Registration completed | `registration_completed` | `customer_action` |
| Subscription started | `subscription_created` | `plan_enrollment` |
| Trial started | `trial_started` | `plan_enrollment` |
| Product list viewed | `custom` named `product_list_viewed` | `custom` |
| Hotel search completed | `custom` named `hotel_search_completed` | `custom` |
| Custom event | `custom` with the supplied name | `custom` |

## Content and money

Each item is an object containing nonempty catalog strings `item_id`, `item_name`, `item_category`, a positive safe integer `quantity`, and optional `price`. Use published catalog identifiers and labels. Extra fields cause validation failure. `price` is the unit price in the same major currency units as the event, independently of quantity. Omit it or use null for unpriced items. An empty array is allowed. Customer-action events accept no content items.

Use the event value for the complete business total, including shipping or tax if defined by your site's event contract. The template does not compute that total from items. USD, EUR, GBP, CAD and AUD have two fractional places, JPY has zero, and KWD has three. Extra precision, negative values, commas, exponent strings, or amounts beyond safe integer range fail validation. For example, `129.99 USD` becomes 12999 minor units, `120 JPY` becomes 120, and `1.234 KWD` becomes 1234.

## Permissions

- `access_globals` reads or creates `oaiq` and `oaiq.q`, and executes only `oaiq`.
- `inject_script` allows only `https://bzrcdn.openai.com/sdk/oaiq.min.js`.
- `access_template_storage` coordinates the consent state, Pixel initialization, and pending commands within the page.
- `logging` is limited to debug mode for fixed validation messages. No supplied values are logged.

The template does not read the DOM, cookies, or the data layer itself. GTM passes configured variables. The loaded SDK separately controls its own documented requests and cookies.
