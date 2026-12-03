# Validation and release gates

## Automated local checks

Run `npm test`. The suite parses template JSON sections, checks the script permission, and executes code with mocked GTM APIs. It covers blocked authorization, pre-init validation, payloads, all event types, existing SDK behavior, base tags, preview debug and load failures.

These checks do not validate GTM's import schema or sandbox runtime. Embedded `___TESTS___` scenarios must also run in GTM itself.

## Manual acceptance — pending

Use an isolated test container and a dedicated test Pixel ID; obtain authorization before any container publication.

1. Import `template.tpl`; verify editor schema, fields and unchanged narrow permissions. Run every native template test.
2. On a fresh page, test missing, false and string-valued authorization. Confirm no SDK injection, no `oaiq` queue and no pixel request attributable to this tag.
3. Test boolean true: base tag, page view, confirmed order, custom event and item payload. Inspect amounts, currency, event ID and matching fields.
4. Test invalid configuration both before and after the SDK has loaded. Confirm this execution adds no init or measure command.
5. Test SDK/network blocking and callback behavior. A success callback alone does not prove receipt.
6. Test consent granted late, denied on a fresh page, and withdrawn after the SDK has loaded. Inspect cookies, storage, queued requests and other pixel installations. The gate does not provide SDK teardown.
7. Test repeated triggers, SPA navigation, duplicate installations and browser/server deduplication where applicable.
8. Verify events in the advertiser's available diagnostics and confirm processed receipt. Record dates, exact template commit, sanitized payload evidence and unresolved issues without credentials or personal data.

## Release decision

Keep alpha status until native import, sandbox tests and browser/receipt checks have evidence. Do not claim Community Template Gallery availability before submission and acceptance. Create gallery metadata with this project's URLs and reviewed commit only when ready. A public source repository is not a production deployment.

## Rollback

In the test container, pause the derivative's tags and restore the prior tested template/tag configuration if needed. For any later authorized live installation, preserve a container version before changes. Reload test pages to remove in-memory SDK/queue state; pausing a tag does not unload an existing SDK.
