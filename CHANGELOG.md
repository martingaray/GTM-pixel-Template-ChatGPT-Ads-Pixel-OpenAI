# Changelog

## 0.1.0-alpha.1 — 2026-12-03

- Establish independent CookingMetrics derivative with Apache-2.0 attribution.
- Require boolean measurement authorization before SDK access.
- Validate configuration before initialization; reject empty Pixel IDs at runtime.
- Correct the user matching postal key to documented `postal_code`, preserving the `zipCode` parameter.
- Add local regression checks, CI and implementation/validation documentation.
- Native GTM and advertiser receipt validation remain pending.
