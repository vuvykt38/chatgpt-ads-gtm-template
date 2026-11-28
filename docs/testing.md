# Verification

Run `python3 dev/build.py && node --test dev/test.mjs`. These local tests run the exact exported code and embedded scenario logic against mocked GTM APIs. They cover every website event, custom payloads, validation, currencies, event IDs, consent transitions, concurrent load ordering, existing installation preservation, retry, and Pixel selection. The GTM runtime and compiler are separate.

The isolated browser compatibility probe is `node dev/browser-proof.mjs` with Playwright and Chromium installed. It loads only the official SDK from the network, submits the equivalent argument-object bootstrap in a blank browser page with consent denied, and blocks other network requests. This tests browser-side queue compatibility outside GTM. Using a fictional Pixel identifier, Chromium loaded the official SDK and consumed the queued commands. It suppressed the denied page-view measurement, and after grant it attempted a purchase request with 12999 USD minor units. The test intercepted that request and one SDK diagnostic request observed during denial. Neither reached the destination.

## Account-dependent release checks

1. Import the export into a clean GTM web workspace. Confirm the template compiles and run every embedded test in Google's Template Editor.
2. Set up Initialize and Send tags for page view, content view, checkout, and purchase. Verify conditional fields and variable binding. Keep the workspace unpublished.
3. In GTM Preview and DevTools, test event dispatch and inspect the SDK request and expected event payload, Pixel ID, amount, currency, and options.
4. With an eligible test Pixel, use **Ads Manager → Conversions → Data Source → Web Pixel → Test** and inspect the received events. Test receipt separately from attribution.
5. Test initial denial, grant before initialization, grant after initialization, and revocation. Confirm the revoke tag can execute when the event tags are blocked.
6. Inspect first-party cookies before grant, after grant, and after revoke. Verify the SDK behavior described in [Consent](consent.md).
7. Throttle requests and trigger multiple tags before the SDK loads. Verify a single download and ordered sends. Repeat with two eligible Pixel IDs and verify the intended target.
8. Block the script URL, trigger a tag, unblock, and trigger a new tag. Verify failure, one retry, and no replay.
9. Refresh the confirmation page. Confirm the site emits no second purchase event and GTM fires no second purchase tag.

If no request appears, inspect trigger matching, CMP gates, input validation, SDK script loading and CSP. If a request exists but the event is absent in Ads Manager, inspect Pixel ID, test-session scope and receipt. If receipt exists without attribution, inspect campaign setup and attribution eligibility. Check the relevant Ads Manager diagnostics before changing the tag.

If **Code → Run Code** reports `Prohibited read on global variable: oaiq`, open **Permissions → Accesses global variables** in the imported template. Confirm the exact key `oaiq` has Read, Write, and Execute enabled, and `oaiq.q` has Read and Write enabled. Add or correct those rows if needed, then save. Leave **Use an existing SDK installation** unchecked unless the test page already has the Pixel initialized by its owner. Run the embedded scenarios separately from **Tests → Run All**.

GTM import, editor tests, genuine consent and cookie checks in a GTM session, and Ads Manager receipt are unverified pending account access.
