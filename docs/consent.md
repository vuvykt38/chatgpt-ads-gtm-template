# Measurement consent

GTM consent checks and the SDK's `oaiq('consent', boolean)` are independent. There is no automatic mapping. The SDK's documented switch applies to the page installation and affects all Pixel IDs on it.

| State | Template behavior |
| --- | --- |
| Before a decision | No template-owned SDK download or measurement. Send attempts fail and are discarded. |
| Initialize with Deny | Record the approved Pixel in page memory. Defer the SDK download and initialization. |
| Grant before Initialize | Record Grant. Wait for an attested Pixel initialization tag before loading the SDK. An explicit CMP update takes precedence over an initialization tag's fallback. |
| Grant after Initialize | Load the SDK once, or use the adopted SDK. Dispatch consent true before newly initializing Pixels. Future events can be sent. |
| Revoke | Send consent false to the available SDK, including an existing callable installation. Drop pending event commands. A download already in progress may finish. If it does, apply the latest consent before initialization or dispatch. |
| Events while denied | Discard them. A later grant does not replay them. |

The SDK documents removal of first-party `__oppref` and `__obref` on revocation. When granted, a captured nonempty `oppref` can yield a 30-day `__oppref` cookie. The requested lifetime of a newly created `__obref` is 365 days. Browser policies can shorten both.

The template defers its own SDK download during denial. An SDK already loaded can still attempt diagnostics. An isolated SDK test observed a diagnostic request after initialization with consent false and no denied measurement conversion.

## CMP example

1. Fire Initialize with **Deny** on GTM Consent Initialization. Verify matching is disabled for each Pixel first.
2. From your CMP integration, publish `{event:'measurement_consent_granted'}` or `{event:'measurement_consent_revoked'}` only when your actual policy decision warrants it. Reapply a stored choice per full page load.
3. Attach two **Update measurement consent** tags using exact-name Custom Event triggers. Use Grant on the first and Deny on the second. Configure those tags so additional consent checks do not prevent them from executing, particularly revocation.
4. Add CMP consent gates to Send tags if your policy requires them. If a page view should be recorded on grant, issue a new eligible page-view trigger after initialization. Do not replay the denied backlog.
5. Adopt an existing SDK only if its owner controls loading, applies the same consent decisions, and verifies matching is disabled on every Pixel sharing it.
