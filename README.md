# ChatGPT Ads Pixel GTM Template — CookingMetrics

Independent, unofficial Google Tag Manager web template for the **OpenAI Ads Measurement Pixel**, maintained by CookingMetrics. Derived from the [official OpenAI template](https://github.com/openai/ads-measurement-pixel-gtm-template), under Apache-2.0. Not affiliated with or endorsed by OpenAI.

**Status: 0.1.0-alpha.1 — development preview.** Local automated tests are available. GTM import, native sandbox tests, browser network behavior and Ads Manager receipt have not yet been verified. This repository is not a Community Template Gallery listing.

## What's different

- CookingMetrics identity, with upstream attribution and no OpenAI logo.
- Required `measurementAllowed` boolean variable: only literal boolean `true` permits SDK initialization and event calls. Missing values and strings fail closed.
- Configuration that fails the template's local checks is rejected **before** initializing or queueing SDK commands. These checks are not a complete SDK schema validator.
- Corrected postal matching key to the documented `postal_code`, retaining the `zipCode` GTM parameter.
- Runtime check for missing or whitespace-only Pixel ID.
- Dependency-free local regression tests, CI, an upstream review and a manual validation guide.

The official SDK URL, event names, event payload construction and permission scope are preserved; the user postal field is corrected as noted above. No alternative collection endpoint, automatic GA4 mapping, server-side integration or automatic hashing is introduced.

## Install and configure

1. Download `template.tpl` from a reviewed commit of this repository.
2. In a **test GTM web container**, open Templates → Tag Templates → New → menu → Import.
3. Review the template and permissions, run the template editor tests, then save.
4. Create a tag and provide the Pixel ID from your OpenAI Ads account. Never enter an API key.
5. Bind **Measurement allowed** to a CMP-controlled GTM variable that returns boolean `true` only when your implementation allows this measurement. Configure applicable GTM additional consent checks as well.
6. Choose an event and trigger. Test before publishing your own container.

Use the same Pixel ID across related tags. A separate base tag is optional: clear **Send a measurement event** to initialize only. The authorization gate also applies to base tags.

### Consent behavior and limits

The gate is checked at each tag execution. A blocked execution completes successfully as a deliberate no-op; GTM success does **not** prove an event was sent. It does not wait for consent, listen for changes, or replay past events. Configure an appropriate new trigger after permission changes, taking care not to duplicate conversions.

This field is **not** an automatic integration with Google Consent Mode or a CMP. It cannot unload a previously loaded SDK, revoke SDK state, clear cookies, cancel an existing queue, or block another tag. Review the entire installation and test consent withdrawal separately. The [official SDK consent feature](https://developers.openai.com/ads/measurement-pixel#control-measurement-consent) uses `oaiq("consent", false)` and `oaiq("consent", true)`; the CMP integration must coordinate this separately. Setting `measurementAllowed` to true does not clear a denial stored by the SDK. This template does not issue consent commands. The inherited `opt_out` field is event metadata and **does not block transport**.

### Event mapping examples

| Existing business / GA4 event | Select in this template |
| --- | --- |
| `page_view` | `page_viewed` |
| `view_item` | `contents_viewed` |
| `add_to_cart` | `items_added` |
| `begin_checkout` | `checkout_started` |
| Confirmed `purchase` | `order_created` |
| Confirmed `generate_lead` | `lead_created` |
| Completed `sign_up` | `registration_completed` |

These are manual implementation suggestions, not automatic mappings. The full event selector also includes appointments, trials, subscriptions and custom events. Use the [official pixel documentation](https://developers.openai.com/ads/measurement-pixel) for event semantics.

Amounts use **integer minor currency units**. For example, ARS 42.00 is `4200`, with currency `ARS`. Do not pass a GA4 decimal `value` directly; apply the correct currency exponent in your own mapping. Content items use a table; a GA4 `items` array is not mapped automatically. Use a stable, non-personal event ID when coordinating browser and server events; this template does not deduplicate events locally.

Custom event names must follow the SDK rules (1–64 characters, letters/numbers/underscores/dashes, alphanumeric first and last character, no standard event name). The inherited local check only tests presence; validate these constraints before use.

Matching fields are optional. Only supply appropriately normalized SHA-256 hashes where requested; this version does not hash or validate those values. Do not pass raw email, names or personal identifiers in event IDs, product fields or URLs.

## Development

Requires Node.js 22 or newer; no install step or third-party packages.

```sh
npm test
```

Tests execute the template code using mocked GTM APIs. They do not emulate the real GTM sandbox, load the SDK or contact OpenAI.

- [Upstream analysis](docs/UPSTREAM-REVIEW.md)
- [Manual validation and release gates](docs/VALIDATION.md)
- [Change history](CHANGELOG.md)
- [Contributing](CONTRIBUTING.md)
- [Security](SECURITY.md)

## License and provenance

Apache-2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE). Upstream code copyright 2026 OpenAI; modifications copyright 2026 CookingMetrics contributors. OpenAI and ChatGPT names identify compatibility and do not imply endorsement or grant trademark rights.
