___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "displayName": "ChatGPT Ads Pixel — Community",
  "description": "Independent community web tag for the ChatGPT Ads Measurement Pixel. Requires advanced matching to be disabled.",
  "id": "cvt_Oaiq1",
  "type": "TAG",
  "version": 1,
  "categories": [
    "ADVERTISING",
    "ANALYTICS"
  ],
  "icon": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAIAAAAlC+aJAAAAcUlEQVR4nO3PMQ2AQAAEwVeBBGxgD3vIwAUGKGjI8mGS7e9mLOs2dSN/AFA/AKgfANQPAOoHAPUDgHR+P4/bAAAAAAAAAH4MeH4LAAAAAAAA4DeAN24BAAAAAAAAAAAAAMwB+GYAdQB1AHUAdQB1AHUXHREwbaLhBk4AAAAASUVORK5CYII\u003d",
  "containerContexts": [
    "WEB"
  ],
  "securityGroups": []
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "action",
    "displayName": "Action",
    "simpleValueType": true,
    "help": "Choose one action per tag.",
    "selectItems": [
      {
        "value": "initialize",
        "displayValue": "Initialize Pixel"
      },
      {
        "value": "event",
        "displayValue": "Send event"
      },
      {
        "value": "consent",
        "displayValue": "Update measurement consent"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "pixelId",
    "displayName": "Pixel ID",
    "simpleValueType": true,
    "help": "Copy the Web Pixel ID from Ads Manager.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "consent",
        "type": "NOT_EQUALS"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "matchingDisabled",
    "displayName": "Confirmed that automatic advanced matching is disabled",
    "simpleValueType": true,
    "help": "Required. Verify this in the Pixel owner account before initialization.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "initialize",
        "type": "EQUALS"
      }
    ],
    "checkboxText": "Automatic advanced matching is disabled"
  },
  {
    "type": "CHECKBOX",
    "name": "adoptExisting",
    "displayName": "Use an existing SDK installation",
    "simpleValueType": true,
    "help": "Use only if its owner already initialized this Pixel, owns SDK loading and verified that matching is disabled on every Pixel sharing it.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "initialize",
        "type": "EQUALS"
      }
    ],
    "checkboxText": "Adopt the already-initialized Pixel"
  },
  {
    "type": "SELECT",
    "name": "consent",
    "displayName": "Measurement consent",
    "simpleValueType": true,
    "help": "Select the explicit measurement decision for the page SDK.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "NOT_EQUALS"
      }
    ],
    "selectItems": [
      {
        "value": "deny",
        "displayValue": "Deny"
      },
      {
        "value": "grant",
        "displayValue": "Grant"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "SELECT",
    "name": "eventName",
    "displayName": "Event preset",
    "simpleValueType": true,
    "help": "Pick a supported website event. Attach an exact-match Custom Event trigger.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ],
    "selectItems": [
      {
        "value": "page_viewed",
        "displayValue": "Page view"
      },
      {
        "value": "contents_viewed",
        "displayValue": "Content viewed"
      },
      {
        "value": "items_added",
        "displayValue": "Add to cart"
      },
      {
        "value": "checkout_started",
        "displayValue": "Checkout started"
      },
      {
        "value": "order_created",
        "displayValue": "Purchase or booking"
      },
      {
        "value": "lead_created",
        "displayValue": "Lead submitted"
      },
      {
        "value": "registration_completed",
        "displayValue": "Registration completed"
      },
      {
        "value": "appointment_scheduled",
        "displayValue": "Appointment scheduled"
      },
      {
        "value": "subscription_created",
        "displayValue": "Subscription started"
      },
      {
        "value": "trial_started",
        "displayValue": "Trial started"
      },
      {
        "value": "product_list_viewed",
        "displayValue": "Product list viewed (custom)"
      },
      {
        "value": "hotel_search_completed",
        "displayValue": "Hotel search completed (custom)"
      },
      {
        "value": "custom",
        "displayValue": "Custom event"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "customName",
    "displayName": "Custom event name",
    "simpleValueType": true,
    "help": "Use 1–64 letters, digits, underscores or hyphens, starting and ending with a letter or digit.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "custom",
        "type": "EQUALS"
      }
    ],
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "eventId",
    "displayName": "Event ID",
    "simpleValueType": true,
    "help": "Optional stable identifier. Reuse for the same action across browser and server.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "value",
    "displayName": "Event value (major units)",
    "simpleValueType": true,
    "help": "Optional nonnegative decimal, e.g. 129.99. Supply currency when set.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "currency",
    "displayName": "Currency",
    "simpleValueType": true,
    "help": "USD, EUR, GBP, CAD, AUD, JPY or KWD, in uppercase. Required for priced values or items.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "items",
    "displayName": "Content items variable",
    "simpleValueType": true,
    "help": "Select a GTM variable returning the documented array.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "lead_created",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "registration_completed",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "appointment_scheduled",
        "type": "NOT_EQUALS"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "planId",
    "displayName": "Plan ID",
    "simpleValueType": true,
    "help": "Optional stable plan identifier for enrollment or custom events.",
    "enablingConditions": [
      {
        "paramName": "action",
        "paramValue": "event",
        "type": "EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "page_viewed",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "contents_viewed",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "items_added",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "checkout_started",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "order_created",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "lead_created",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "registration_completed",
        "type": "NOT_EQUALS"
      },
      {
        "paramName": "eventName",
        "paramValue": "appointment_scheduled",
        "type": "NOT_EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const storage = require('templateStorage');
const copy = require('copyFromWindow');
const createQueue = require('createArgumentsQueue');
const call = require('callInWindow');
const inject = require('injectScript');
const kind = require('getType');
const log = require('logToConsole');
const number = require('makeNumber');
const string = require('makeString');
const math = require('Math');
const keys = require('Object').keys;

const url = 'https://bzrcdn.openai.com/sdk/oaiq.min.js';
const types = {
  page_viewed: 'contents', contents_viewed: 'contents', items_added: 'contents',
  checkout_started: 'contents', order_created: 'contents', lead_created: 'customer_action',
  registration_completed: 'customer_action', appointment_scheduled: 'customer_action',
  subscription_created: 'plan_enrollment', trial_started: 'plan_enrollment', custom: 'custom'
};
const decimals = { USD: 2, EUR: 2, GBP: 2, CAD: 2, AUD: 2, JPY: 0, KWD: 3 };
let done = false;
function finish(ok) {
  if (done) return;
  done = true;
  if (ok) data.gtmOnSuccess();
  else data.gtmOnFailure();
}
function fail(message) {
  if (message && !done) log('ChatGPT Ads Pixel: ' + message);
  finish(false);
}
function absent(v) { return v === undefined || v === null || v === ''; }
function text(v) { return kind(v) === 'string' && v.trim() !== '' && v === v.trim(); }
function minor(v, currency) {
  if (keys(decimals).indexOf(currency) < 0 || (kind(v) !== 'number' && kind(v) !== 'string')) return;
  const parts = string(v).split('.');
  if (parts.length > 2 || parts[0] === '') return;
  const fraction = parts.length === 2 ? parts[1] : '';
  if (parts.length === 2 && (!fraction || fraction.length > decimals[currency])) return;
  const digits = parts[0] + fraction;
  for (let i = 0; i < digits.length; i++) if ('0123456789'.indexOf(digits.charAt(i)) < 0) return;
  const multiplier = [1, 10, 100, 1000][decimals[currency] - fraction.length];
  const result = number(digits) * multiplier;
  if (result <= 9007199254740991) return result;
}
function customName(v) {
  if (!text(v) || v.length > 64 || keys(types).indexOf(v) >= 0 || v === 'app_installed' || v === 'app_opened') return false;
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  for (let i = 0; i < v.length; i++) {
    const c = v.charAt(i);
    if (chars.indexOf(c) < 0 && (i === 0 || i === v.length - 1 || (c !== '-' && c !== '_'))) return false;
  }
  return true;
}
function buildEvent() {
  const preset = data.eventName;
  const name = preset === 'product_list_viewed' || preset === 'hotel_search_completed' ? 'custom' : preset;
  if (keys(types).indexOf(name) < 0) return;
  const type = types[name];
  const body = { type: type };
  const options = {};
  if (!absent(data.eventId)) {
    if (!text(data.eventId)) return;
    options.event_id = data.eventId;
  }
  if (name === 'custom') {
    const custom = preset === 'custom' ? data.customName : preset;
    if (!customName(custom)) return;
    options.custom_event_name = custom;
  }
  if (!absent(data.currency)) {
    if (keys(decimals).indexOf(data.currency) < 0) return;
    body.currency = data.currency;
  }
  if (!absent(data.value)) {
    const value = minor(data.value, body.currency);
    if (value === undefined) return;
    body.amount = value;
  }
  if (!absent(data.planId)) {
    if ((type !== 'plan_enrollment' && type !== 'custom') || !text(data.planId)) return;
    body.plan_id = data.planId;
  }
  if (!absent(data.items)) {
    if (kind(data.items) !== 'array' || (type === 'customer_action' && data.items.length)) return;
    if (type !== 'customer_action') {
      body.contents = [];
      for (let i = 0; i < data.items.length; i++) {
        const item = data.items[i];
        if (kind(item) !== 'object' || !text(item.item_id) || !text(item.item_name) || !text(item.item_category)) return;
        if (keys(item).some(key => ['item_id', 'item_name', 'item_category', 'price', 'quantity'].indexOf(key) < 0)) return;
        if (kind(item.quantity) !== 'number' || !(item.quantity >= 1 && item.quantity <= 9007199254740991) || math.floor(item.quantity) !== item.quantity) return;
        const mapped = { id: item.item_id, name: item.item_name, content_type: item.item_category, quantity: item.quantity };
        if (!absent(item.price)) {
          if (kind(item.price) !== 'number' && kind(item.price) !== 'string') return;
          const amount = minor(item.price, body.currency);
          if (amount === undefined) return;
          mapped.amount = amount;
        }
        body.contents.push(mapped);
      }
    }
  }
  return { name: name, body: body, options: options };
}
const state = storage.getItem('pixel') || { consent: undefined, pixels: [], pending: [], status: 'idle' };
storage.setItem('pixel', state);
const pixel = () => state.pixels.filter(item => item.id === data.pixelId)[0];

function sync() {
  if (state.sentConsent !== state.consent) {
    call('oaiq', 'consent', state.consent);
    state.sentConsent = state.consent;
  }
  if (state.consent) {
    for (let i = 0; i < state.pixels.length; i++) {
      const entry = state.pixels[i];
      if (!entry.started) {
        call('oaiq', 'init', { pixelId: entry.id });
        entry.started = true;
      }
    }
  }
}
function flush(ok) {
  const pending = state.pending;
  state.pending = [];
  pending.forEach(item => item(ok));
}
function ready(attempt) {
  if (state.status !== 'loading' || state.attempt !== attempt) return;
  if (kind(copy('oaiq')) !== 'function') return failed(attempt);
  state.status = 'ready';
  sync();
  flush(true);
}
function failed(attempt) {
  if (state.status !== 'loading' || state.attempt !== attempt) return;
  state.status = 'idle';
  flush(false);
}
function dispatch(event) {
  if (!state.consent || !pixel().started || kind(copy('oaiq')) !== 'function') return fail();
  call('oaiq', 'measureSingle', data.pixelId, event.name, event.body, event.options);
  finish(true);
}
function load(callback) {
  if (state.status === 'ready') return callback(true);
  state.pending.push(callback);
  if (state.status === 'loading') return;
  if (!state.owned) {
    if (copy('oaiq') !== undefined) return flush(false);
    const queue = createQueue('oaiq', 'oaiq.q');
    queue('consent', false);
    state.owned = true;
  }
  state.status = 'loading';
  // Shared storage serializes injection. No cache token means a later action can retry a failed load.
  const attempt = (state.attempt || 0) + 1;
  state.attempt = attempt;
  inject(url, () => ready(attempt), () => failed(attempt));
}
function setConsent(value) {
  state.consent = value;
  if (state.status === 'ready') sync();
  if (!value && state.status === 'loading') flush(false);
}
function run() {
  if (data.action === 'consent') {
    if (data.consent !== 'grant' && data.consent !== 'deny') return fail();
    state.explicitUpdate = true;
    setConsent(data.consent === 'grant');
    if (state.consent && state.pixels.length && state.status !== 'ready') {
      return load(ok => finish(ok));
    }
    // An existing installation may need revocation before this template adopts a Pixel.
    if (!state.owned && !state.consent && state.status !== 'ready' && kind(copy('oaiq')) === 'function') call('oaiq', 'consent', false);
    return finish(true);
  }
  if (!text(data.pixelId)) return fail('Supply the Web Pixel ID from Ads Manager.');
  for (let i = 0; i < data.pixelId.length; i++) if (data.pixelId.charAt(i).trim() === '') return fail();
  if (data.action === 'initialize') {
    if (data.matchingDisabled !== true || (data.consent !== 'grant' && data.consent !== 'deny')) return fail('Confirm advanced matching is disabled and choose an explicit measurement decision.');
    const granted = data.consent === 'grant';
    if (!state.explicitUpdate && state.consent !== undefined && state.consent !== granted && !pixel()) return fail();
    if (data.adoptExisting && (state.owned || kind(copy('oaiq')) !== 'function')) return fail();
    if (!state.owned && copy('oaiq') !== undefined && !data.adoptExisting && !pixel()) return fail();
    if (!pixel()) state.pixels.push({ id: data.pixelId, started: data.adoptExisting === true });
    if (data.adoptExisting) state.status = 'ready';
    if (state.consent === undefined) setConsent(granted);
    else if (state.status === 'ready') sync();
    if (!state.consent) return finish(true);
    return load(ok => finish(ok));
  }
  if (data.action !== 'event' || !pixel()) return fail('Initialize the selected Pixel before sending an event.');
  const event = buildEvent();
  if (!event) return fail('Check the event, currency, value, plan and item fields against the configuration guide.');
  if (!state.consent) return fail('Measurement consent is not granted. The event was discarded.');
  return load(ok => {
    if (!ok) return fail('The SDK did not become available or consent was revoked during loading.');
    dispatch(event);
  });
}
run();


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "oaiq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "oaiq.q"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://bzrcdn.openai.com/sdk/oaiq.min.js"
              }
            ]
          }
        }
      ]
    },
    "isRequired": true,
    "clientAnnotations": {
      "isEditedByUser": true
    }
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Bootstrap and ordered concurrent events
  code: |-
    const a = init('101', 'grant');
    const b = send('page_viewed');
    const c = send('contents_viewed');
    assertThat(loads.length).isEqualTo(1);
    assertThat(calls.length).isEqualTo(0);
    assertThat(bootstrapCommands).isEqualTo([['consent',false]]);
    loads[0].success();
    loads[0].failure();
    assertThat(calls[0][0]).isEqualTo('consent');
    assertThat(calls[0][1]).isTrue();
    assertThat(calls[1][0]).isEqualTo('init');
    assertThat(calls[1][1].pixelId).isEqualTo('101');
    assertThat(calls[2][2]).isEqualTo('page_viewed');
    assertThat(calls[3][2]).isEqualTo('contents_viewed');
    assertThat(a).isEqualTo([true]);
    assertThat(b).isEqualTo([true]);
    assertThat(c).isEqualTo([true]);
- name: Every supported browser event and Casa Living presets
  code: |-
    start();
    const names = ['page_viewed','contents_viewed','items_added','checkout_started','order_created','lead_created','appointment_scheduled','registration_completed','subscription_created','trial_started','custom','product_list_viewed','hotel_search_completed'];
    names.forEach(name => assertThat(send(name, {customName: 'quote_requested'})).isEqualTo([true]));
    assertThat(calls[12][4].custom_event_name).isEqualTo('quote_requested');
    assertThat(calls[13][4].custom_event_name).isEqualTo('product_list_viewed');
    assertThat(calls[14][4].custom_event_name).isEqualTo('hotel_search_completed');
    assertThat(calls[13][2]).isEqualTo('custom');
    assertThat(calls[13][3].type).isEqualTo('custom');
- name: Amount and item schema with event ID
  code: |-
    start();
    const result = send('order_created', {value: 129.99, currency: 'USD', eventId: 'demo-1', items: [{item_id: 'sku', item_name: 'Vase', item_category: 'Home', quantity: 2, price: 0}]});
    assertThat(result).isEqualTo([true]);
    assertThat(calls[2][3]).isEqualTo({type:'contents', currency:'USD', amount:12999, contents:[{id:'sku',name:'Vase',content_type:'Home',quantity:2,amount:0}]});
    assertThat(calls[2][4].event_id).isEqualTo('demo-1');
    send('order_created',{value:0,currency:'JPY'});
    assertThat(calls[3][3].amount).isEqualTo(0);
    send('order_created',{value:'1.234',currency:'KWD'});
    assertThat(calls[4][3].amount).isEqualTo(1234);
- name: Validation rejects invalid input without executing commands
  code: |-
    assertThat(execute({action:'initialize',consent:'grant',matchingDisabled:true})).isEqualTo([false]);
    assertThat(execute({action:'initialize',pixelId:'101',consent:'grant'})).isEqualTo([false]);
    assertThat(loads.length).isEqualTo(0);
    start();
    assertThat(send('app_opened')).isEqualTo([false]);
    assertThat(send('custom',{customName:'bad name'})).isEqualTo([false]);
    assertThat(send('custom',{customName:'page_viewed'})).isEqualTo([false]);
    assertThat(send('order_created',{value:1})).isEqualTo([false]);
    assertThat(send('order_created',{value:1,currency:'BTC'})).isEqualTo([false]);
    assertThat(send('order_created',{value:1.2,currency:'JPY'})).isEqualTo([false]);
    assertThat(send('order_created',{items:[{item_id:'x',item_name:'X',item_category:'X',quantity:1.5}]})).isEqualTo([false]);
    assertThat(calls.length).isEqualTo(2);
- name: Deny, grant and revoke
  code: |-
    assertThat(send('page_viewed')).isEqualTo([false]);
    assertThat(init('101','deny')).isEqualTo([true]);
    assertThat(loads.length).isEqualTo(0);
    assertThat(send('page_viewed')).isEqualTo([false]);
    const grant = consent('grant');
    loads[0].success();
    assertThat(grant).isEqualTo([true]);
    assertThat(consent('deny')).isEqualTo([true]);
    assertThat(calls[2][0]).isEqualTo('consent');
    assertThat(calls[2][1]).isFalse();
    assertThat(send('page_viewed')).isEqualTo([false]);
    assertThat(consent('grant')).isEqualTo([true]);
    assertThat(send('page_viewed')).isEqualTo([true]);
    assertThat(calls.length).isEqualTo(5);
- name: Consent before initialization and revocation before load
  code: |-
    assertThat(consent('grant')).isEqualTo([true]);
    assertThat(loads.length).isEqualTo(0);
    const setup = init('101','deny');
    const pending = send('page_viewed');
    assertThat(consent('deny')).isEqualTo([true]);
    loads[0].success();
    assertThat(setup).isEqualTo([false]);
    assertThat(pending).isEqualTo([false]);
    assertThat(calls.length).isEqualTo(1);
    assertThat(calls[0][1]).isFalse();
- name: Existing SDK or queue is preserved and requires explicit adoption
  code: |-
    const existing = () => {};
    globals = existing;
    assertThat(init('101','grant')).isEqualTo([false]);
    const adopted = execute({action:'initialize',pixelId:'101',consent:'grant',matchingDisabled:true,adoptExisting:true});
    assertThat(adopted).isEqualTo([true]);
    assertThat(send('page_viewed')).isEqualTo([true]);
    assertThat(loads.length).isEqualTo(0);
    assertThat(calls.length).isEqualTo(2);
    assertThat(globals === existing).isTrue();
- name: Retry a failed SDK load without replay
  code: |-
    const first = init('101','grant');
    const discarded = send('page_viewed');
    loads[0].failure();
    assertThat(first).isEqualTo([false]);
    assertThat(discarded).isEqualTo([false]);
    const retry = send('contents_viewed');
    loads[1].success();
    assertThat(retry).isEqualTo([true]);
    assertThat(calls.length).isEqualTo(3);
    assertThat(calls[2][2]).isEqualTo('contents_viewed');
- name: Multiple Pixels and idempotent initialization
  code: |-
    start();
    assertThat(init('101','grant')).isEqualTo([true]);
    assertThat(init('202','grant')).isEqualTo([true]);
    assertThat(send('page_viewed',{pixelId:'202'})).isEqualTo([true]);
    assertThat(loads.length).isEqualTo(1);
    assertThat(calls[2][0]).isEqualTo('init');
    assertThat(calls[2][1].pixelId).isEqualTo('202');
    assertThat(calls[3][0]).isEqualTo('measureSingle');
    assertThat(calls[3][1]).isEqualTo('202');
    assertThat(calls.length).isEqualTo(4);
setup: |-
  const calls = [];
  const loads = [];
  const bootstrapCommands = [];
  let globals;
  let stored;
  let outcomes = [];
  mock('templateStorage', { getItem: () => stored, setItem: (key, value) => { stored = value; } });
  mock('copyFromWindow', () => globals);
  mock('createArgumentsQueue', (fn, queue) => {
    assertThat(fn).isEqualTo('oaiq');
    assertThat(queue).isEqualTo('oaiq.q');
    globals = (verb, decision) => bootstrapCommands.push([verb, decision]);
    return globals;
  });
  mock('callInWindow', (path, a, b, c, d, e) => {
    assertThat(path).isEqualTo('oaiq');
    assertThat(typeof globals).isEqualTo('function');
    calls.push([a, b, c, d, e]);
  });
  mock('injectScript', (url, success, failure) => {
    assertThat(url).isEqualTo('https://bzrcdn.openai.com/sdk/oaiq.min.js');
    loads.push({ success: success, failure: failure });
  });
  function execute(input) {
    const result = [];
    input.gtmOnSuccess = () => result.push(true);
    input.gtmOnFailure = () => result.push(false);
    outcomes.push(result);
    runCode(input);
    return result;
  }
  function init(id, consent) {
    return execute({ action: 'initialize', pixelId: id, consent: consent, matchingDisabled: true });
  }
  function send(name, values) {
    const fields = values || {};
    fields.action = 'event';
    fields.pixelId = fields.pixelId || '101';
    fields.eventName = name;
    return execute(fields);
  }
  function consent(setting) { return execute({ action: 'consent', consent: setting }); }
  function start() {
    init('101', 'grant');
    loads[0].success();
  }


___NOTES___

Created on 12/3/2026, 8:57:27 PM
