# Data layer examples

Create Version 2 Data Layer Variables for `event_id`, `items`, `value`, `currency`, and `plan_id` as applicable. Use exact-match Custom Event triggers and select the corresponding Send event preset.

| Site event | ChatGPT Ads event |
| --- | --- |
| `page_view` | `page_viewed` |
| `view_item` | `contents_viewed` |
| `add_to_cart` | `items_added` |
| `begin_checkout` | `checkout_started` |
| `purchase` | `order_created` |

```js
window.dataLayer = window.dataLayer || [];
window.dataLayer.push({event: 'page_view', event_id: 'page-example-1'});
window.dataLayer.push({
  event: 'view_item',
  event_id: 'view-example-1',
  currency: 'USD',
  value: 38,
  items: [{item_id: 'casa-02', item_name: 'Ceramic Vase', item_category: 'Accessories', price: 38, quantity: 1}]
});
window.dataLayer.push({items: null});
window.dataLayer.push({
  event: 'purchase',
  event_id: 'purchase:example-order-1',
  currency: 'USD',
  value: 81,
  items: [{item_id: 'casa-02', item_name: 'Ceramic Vase', item_category: 'Accessories', price: 38, quantity: 2}]
});
```

Reset optional data-layer values when later events do not use them. GTM may merge old values across pushes. For Casa Living's existing event names, use the [preset table](event-setup.md) directly. The website must emit purchase only after a successful order write. An ID helps OpenAI deduplicate matching events, but it does not stop a GTM trigger from firing again. For browser and server reports of one action, coordinate the same Pixel ID, event name, event ID, and custom name when applicable.
