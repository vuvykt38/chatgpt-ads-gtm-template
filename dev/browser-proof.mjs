import assert from 'node:assert/strict';
import { chromium } from 'playwright';

const sdk = 'https://bzrcdn.openai.com/sdk/oaiq.min.js';
const browser = await chromium.launch();
try {
 const page = await browser.newPage();
 const networkEvents = [];
 const errors = [];
 page.on('pageerror', error => errors.push(error.message));
 await page.route('**/*', route => {
  const url = route.request().url();
  if (url === sdk) return route.continue();
  if (url === 'http://pixel-proof.test/') return route.fulfill({ contentType: 'text/html', body: '<!doctype html><title>Pixel compatibility proof</title>' });
  if (url.startsWith('https://bzr.openai.com/')) {
   const data = route.request().postDataJSON();
   if (data?.events) networkEvents.push(...data.events);
  }
  return route.abort();
 });
 await page.goto('http://pixel-proof.test/');
 const evidence = await page.evaluate(async url => {
  // Browser equivalent of Google createArgumentsQueue('oaiq','oaiq.q').
  const bootstrap = function () { bootstrap.q.push(arguments); };
  bootstrap.q = [];
  window.oaiq = bootstrap;
  window.oaiq('consent', false);
  window.oaiq('init', { pixelId: '0000000000000000000' });
  window.oaiq('measureSingle', '0000000000000000000', 'page_viewed', { type: 'contents' }, { event_id: 'local-proof-only' });
  const queueShape = Object.prototype.toString.call(bootstrap.q[0]);
  const pending = bootstrap.q.map(command => command[0]);
  await new Promise((resolve, reject) => {
   const script = document.createElement('script');
   script.src = url;
   script.onload = resolve;
   script.onerror = reject;
   document.head.append(script);
  });
  window.oaiq('consent', false);
  return { queueShape, pending, callable: typeof window.oaiq === 'function', replaced: window.oaiq !== bootstrap };
 }, sdk);
 assert.equal(evidence.queueShape, '[object Arguments]');
 assert.deepEqual(evidence.pending, ['consent', 'init', 'measureSingle']);
 assert.ok(evidence.callable && evidence.replaced, JSON.stringify(evidence));
 assert.deepEqual(errors, []);
 assert.ok(networkEvents.every(event => event.type === 'oai::diagnostic'));
 const delivery = page.waitForRequest(request => request.url().startsWith('https://bzr.openai.com/') &&
  request.postData()?.includes('local-granted-only'), { timeout: 10000 });
 await page.evaluate(() => {
  window.oaiq('consent', true);
  window.oaiq('measureSingle', '0000000000000000000', 'order_created', {
   type: 'contents', amount: 12999, currency: 'USD',
  }, { event_id: 'local-granted-only' });
 });
 const attempted = (await delivery).postDataJSON().events.find(event => event.id === 'local-granted-only');
 assert.equal(attempted.type, 'order_created');
 assert.equal(attempted.data.amount, 12999);
 assert.equal(attempted.data.currency, 'USD');
 console.log('Official SDK loaded and consumed the argument queue. Denied measurement was suppressed; the granted purchase request was intercepted.');
 console.log('SDK diagnostic requests observed and blocked:', networkEvents.filter(event => event.type === 'oai::diagnostic').length);
} finally {
 await browser.close();
}
