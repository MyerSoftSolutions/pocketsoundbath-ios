<!-- Written by the SDK's release script. Do not edit here: this file is replaced at each release. -->
# Pocket Sound Bath SDK for iOS

Seven singing bowls your users can play with their fingers, and guided listening sessions played on those bowls, as finished screens for your app. The sound is 24-bit lossless, recorded from real bowls.

Version 0.1.0-rc.1. iOS 16 or later. No dependencies.

- **Documentation:** https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/
- **Quickstart:** https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/quickstart.html
- **API reference:** https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/reference/index.html
- **For coding agents:** https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/llms.txt and the [agent prompts](https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/prompts/index.html)

## Install

In Xcode choose **File > Add Package Dependencies…** and enter this address:

```text
https://github.com/MyerSoftSolutions/pocketsoundbath-ios
```

Set **Dependency Rule** to **Exact Version** and enter `0.1.0-rc.1`. Add the product **PocketSoundBathSDK** to your app target.

A version with a hyphen, such as a release candidate, is a pre-release, for evaluation and testing only. Xcode offers it only when you ask for that exact version.

## Use

Configure the SDK once, when your app starts:

```swift
struct MyApp: App {
    init() {
        // Once, at launch. The key is bound to your app's bundle id.
        PocketSoundBath.configure(licenseKey: "psb_test_…", userID: currentUser.id)
    }

    var body: some Scene {
        WindowGroup {
            BowlsScreen()
        }
    }
}
```

Then show the bowls wherever they belong in your app:

```swift
struct BowlsScreen: View {
    var body: some View {
        PlayBowlsView()
    }
}
```

In a UIKit app, one call presents the screen over yours:

```swift
final class HomeViewController: UIViewController {
    @objc func openBowls() {
        PocketSoundBath.present(.playBowls, from: self)
    }

    @objc func openSessions() {
        PocketSoundBath.present(.sessionLibrary, from: self)
    }
}
```

The [Quickstart](https://myersoftsolutions.github.io/pocketsoundbath-docs/0.1.0-rc.1/quickstart.html) goes on from here: listening sessions, events, theming, and what to do when something goes wrong.

## License key

The SDK needs a license key issued for your app's bundle id. A test key is free for development: write to partnerships@pocketsoundbath.com with your bundle id. Without a key the SDK still builds and runs, and shows a calm fallback screen in place of the bowls.

## What is in this repository

The Swift package manifest and the license. The SDK itself is a compiled framework attached to each release. Use of the SDK is governed by [LICENSE](LICENSE).
