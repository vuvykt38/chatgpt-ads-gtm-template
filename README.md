# ChatGPT Ads Pixel — Community

An independent Google Tag Manager web tag template for the ChatGPT Ads Measurement Pixel. OpenAI does not endorse or maintain this project. Use it only with Web Pixels whose owners have verified that automatic advanced matching is disabled. The attestation records an operator decision and does not query the Ads account.

The template offers **Initialize Pixel**, **Send event**, and **Update measurement consent**. The event dropdown covers all website events documented at verification time, plus two named presets for Casa Living. Each event tag selects one Pixel. GTM variables supply the data and GTM triggers decide when to send it.

## Install for review

1. In an unpublished GTM web workspace, open **Templates → Tag Templates → New → More actions → Import** and choose [template.tpl](template.tpl).
2. Review the four permissions, save the template, and run **Tests → Run Tests**.
3. Configure the initialization, consent, and event tags using the [configuration guide](docs/configuration.md). Preview against a test site and use an eligible test Pixel before publishing a container.
4. After Gallery acceptance, install from **Discover more tag types** instead of importing the export manually.

This project excludes direct CAPI, audience operations, mobile-only events, and customer information. The SDK can handle attribution cookies when consent is granted. Follow the [consent guide](docs/consent.md) for CMP sequencing.

GTM success means the action was registered locally, queued by an adopted SDK, or dispatched to the loaded SDK. Ads Manager receipt and attribution are separate checks.

## Review files

- [Configuration and event coverage](docs/configuration.md)
- [Copyable data-layer examples](docs/data-layer-examples.md)
- [Consent setup](docs/consent.md)
- [Tests and browser checklist](docs/testing.md)
- [Release checklist](docs/release-checklist.md)
- [Primary sources](docs/sources.md)

Run `python3 dev/build.py` to regenerate the single root export and `node --test dev/test.mjs` for mock tests. Report problems in the publisher repository’s Issues tab once it exists. Include the template version, steps, event type, consent state, and redacted evidence. Use Ads Manager support for account access or attribution questions. The publisher and repository URLs are pending.
