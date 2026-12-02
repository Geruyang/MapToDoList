# Free release — 2026-12-01

## Scope

All app features are free. Optional AI uses the user's own provider API key and may incur third-party fees (explicitly confirmed by the user). No new subscription or trial is offered. Previous customers retain a link to Apple's subscription management. Local storage, notifications and provider privacy safeguards remain in place.

## Current evidence

- Red regression: ordinary access failed before implementation in `SubscriptionTests.testAllFeaturesAreAvailableWithoutSubscriptionOrDemoAccess`.
- First unit run: 121 discovered, 116 passed, 5 environment-dependent skips, 0 failures. Historical StoreKit lifecycle suite excluded because the free release does not offer purchases.
- Six focused UI regressions passed: free CRUD/persistence, completion persistence, bilingual free-access disclosures, English navigation, export, and local planning preview. Planning assertion was corrected to scroll to a lazy form control before inspecting it; rerun passed.
- Version 1.0.1 (5) archived and exported successfully. Strict IPA verification passed (distribution signature, profile, entitlements, privacy manifest, no debug artifacts). Release binary contains neither SubscriptionStore nor the annual product ID.
- IPA SHA-256: `07c0b049f99911db4bb993a299591c626fc08a4df6fccc10a243be1ef53268f5`.
- Xcode upload succeeded; Apple reported uploaded package processing. Log: `/tmp/waypoint-free-upload.log`.
- Public support/privacy/terms URLs returned HTTP 200 and include the version 1.0.1 free-access explanation. Website commit: `395531d`.
- App download price is zero across the 175 price-table regions. Availability remains 174 regions.
- Apple confirmed the annual subscription was removed by the developer. Availability is 0 of 175 regions. The account holder accepted Apple's service-through-current-period and refund commitment.
- Saved build 5 on version 1.0.1. App Store Connect confirmed one item submitted and the version status was Waiting for Review. Release after approval is manual.
- Primary iPhone icon files in the exported 1.0.1 (5) and 1.0.0 (4) IPAs match byte for byte. The 1024 × 1024 source has no alpha channel.
