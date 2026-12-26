# Hotstar Launcher

A native iOS SwiftUI app that opens Hotstar's official HTTPS pages. It does not
scrape or reverse-engineer Hotstar, and it does not use a custom backend.

## Build

1. Open `HotstarLauncher.xcodeproj` on a Mac with Xcode 15 or newer.
2. Select an iPhone simulator or a connected iPhone.
3. Run the `HotstarLauncher` target.

The launcher opens the official Hotstar website. If the official Hotstar app is
installed and supports the URL, iOS may hand the link to that app. Sign-in,
catalog access, search, and authorized playback remain inside Hotstar's official
experience.

## Build with GitHub Actions (Windows-friendly)

You do not need Swift or Xcode on your Windows laptop. GitHub will use a hosted
macOS computer called a runner. The workflow uses `macos-latest` so GitHub
selects a currently supported macOS runner.

1. Create a GitHub account if you do not already have one.
2. Create a new repository on GitHub.
3. Upload this project folder to that repository.
4. Open the repository's **Actions** tab.
5. Select **Build iOS Simulator App**.
6. Click **Run workflow**.
7. When the run finishes, open it and download
   **HotstarLauncher-simulator** from **Artifacts**.

The workflow is in
`.github/workflows/ios-build.yml`. It builds an iOS simulator app and uploads
it as a downloadable ZIP.

### Important limitation

A simulator app cannot be installed on a physical iPhone. To install on your
iPhone, the app must be signed with Apple credentials. That requires either:

- a Mac with Xcode, or
- a cloud Mac with Xcode, or
- a GitHub workflow configured with Apple signing certificates and a
  provisioning profile.

The simple workflow above is intended to prove that the project compiles. It
does not install the app on your phone.

## Limitations

This no-cost approach cannot retrieve live Hotstar catalog data or stream URLs.
Those capabilities require an official partner/API integration approved by
Hotstar. A Hotstar subscription alone does not provide API credentials.
