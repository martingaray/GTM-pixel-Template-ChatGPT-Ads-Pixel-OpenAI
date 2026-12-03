# Upstream review — 2026-12-03

Source: https://github.com/openai/ads-measurement-pixel-gtm-template

Reviewed revision: `01c709eebb3c1d00e87cb779762b90690a064940`.

## Verified in source

- Apache-2.0 license; the upstream files include a template, README, security policy and gallery metadata.
- Web-only sandboxed template. SDK URL: `https://bzrcdn.openai.com/sdk/oaiq.min.js`.
- Global access to `oaiq` and `oaiq.queue`; fixed script injection; container metadata and logging permissions.
- Eleven event choices including custom. Initializes on each tag execution, then optionally queues a measurement.
- Amount fields accept digit-only integers; currency validation only checks length 3, not membership in ISO 4217.
- Optional matching values are passed through without hash validation.
- Preview/debug automatically enables SDK diagnostics; the logging permission itself is scoped to debug.
- Five embedded GTM test scenarios; no local Node runner or CI in the reviewed revision.
- `opt_out` is metadata, not a transport gate. There is no consent-state API in the template.
- Upstream initializes before validating event configuration. With an already-loaded SDK, an invalid event may still initialize the SDK. With a queue, init can remain pending for another tag to load the SDK.

## Changes in this derivative

A mandatory explicit boolean gate returns before all SDK/global access. Event validation and the new empty Pixel ID check run before `init`. Existing upstream scenarios have been adapted for authorization and the new validation order, with a blocked-execution scenario added. Permissions and event payloads remain unchanged. The inherited `zipCode` parameter now maps to the documented `user.postal_code` instead of upstream `user.zip_code`; this corrects a source/documentation discrepancy. See the [official user data schema](https://developers.openai.com/ads/measurement-pixel#send-user-data).

The OpenAI brand block was removed and the template identity changed. License and source attribution are retained. Upstream gallery metadata was not copied: its homepage, published SHA and support routing would identify the wrong publisher. Gallery submission and a version index are deferred until native GTM validation.

## Known limits / future work

Validate real GTM import and native tests, then verify SDK requests and receipt in a dedicated Ads test setup. Review currency/hash and full custom-name validation (currently presence-only), duplicate installations, multiple Pixel IDs, late consent and withdrawal before broadening functionality. The remote SDK is not vendored or pinned, so its behavior can change independently of this repository. Template success confirms only the script-load callback, not server acceptance or attribution.

This review is source-based. It is not a privacy certification, a production audit or evidence of advertiser eligibility in any country.
