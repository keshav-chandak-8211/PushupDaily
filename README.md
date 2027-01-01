# PushUp Daily — iOS

Native SwiftUI port of PushUp Daily.

## App behavior
- Daily target equals the calendar day of the month (1–31).
- Mark today's challenge complete or undo completion.
- Completion dates are stored locally on the device.
- The monthly completion count is shown on the home screen.
- A new month naturally starts a new target cycle.

## Build with GitHub Actions
Every push to `main` that changes the iOS project, and every manual `workflow_dispatch`, runs the workflow in:

`.github/workflows/build-ios.yml`

The workflow builds an unsigned iOS app and uploads `PushUpDaily-unsigned.ipa` as a 14-day artifact.

## Device installation
The generated IPA is unsigned. It is a build artifact, not directly installable on a physical iPhone. To install on iPhone, the app must be signed with an Apple Development or Distribution certificate and a matching provisioning profile. Add signing credentials as encrypted GitHub Actions secrets before enabling a signed device build.

Bundle identifier: `com.keshav.pushupdaily`
Minimum iOS version: 16.0
