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
