# NFCReaderUX for iOS

**NFCReaderUX** is the ready-to-use user experience for NFC document reading on iOS. It wraps the lower-level [NFCReader SDK](https://github.com/idnow/nfc-reader-sdk-ios) and drives the full on-screen flow — consent, reading, error/retry handling, and quitting — returning a structured result to your app.

The screens are built in SwiftUI with the [IDnow Design System](https://github.com/idnow/sunflower-sdk-ios) (Sunflower), and the library can be integrated from either a **UIKit** or a **SwiftUI** app.

---

## Requirements

| | |
|---|---|
| Platform | iOS 15.0+ |
| Language | Swift 5.9+ |
| Device | A physical iPhone with NFC (iPhone 7 and later). The NFC chip is **not** available in the iOS Simulator. |
| Distribution | Swift Package Manager (binary XCFramework) |

---

## Installation

The library is distributed as a binary XCFramework via Swift Package Manager. Its dependencies (NFCReader, Sunflower) are resolved automatically.

### Choose your product

Like Sunflower, the package offers one product per UI framework. Add **one** of them to your app target:

| Product | Module to import | Entry point |
|---|---|---|
| `NFCReaderUXUIKit` | `import NFCReaderUX` | `NFCReadingUX.startNFCReading(parentViewController:...)` |
| `NFCReaderUXSwiftUI` | `import NFCReaderUXSwiftUI` | `NFCReaderUXView` / `.nfcReaderUX(isPresented:...)` |
| `NFCReaderUXLibrary` | `import NFCReaderUX` | Legacy name, same as `NFCReaderUXUIKit` |

Both products show the same screens: the UIKit product hosts the SwiftUI flow in a `UIHostingController`. Existing integrations using `NFCReaderUXLibrary` keep working without code changes.

### Xcode

1. **File ▸ Add Package Dependencies…**
2. Enter the package repository URL.
3. Add the **`NFCReaderUXUIKit`** or **`NFCReaderUXSwiftUI`** product to your app target.

### Package.swift

```swift
.product(name: "NFCReaderUXSwiftUI", package: "nfc-reader-ux-sdk-ios") // or "NFCReaderUXUIKit"
```

---

## Project configuration

Reading an NFC document requires the Near Field Communication entitlement, an `NFCReaderUsageDescription`, and the ISO 7816 select identifiers in your **app** target. See the underlying [NFCReader SDK](https://github.com/idnow/nfc-reader-sdk-ios) for the exact `Info.plist` and entitlement entries.

---

## Quick start

### UIKit

A single static call presents the entire flow full screen:

```swift
import NFCReaderUX

NFCReadingUX.startNFCReading(
    parentViewController: self,
    sessionConfiguration: NFCSessionConfiguration(...),
    translation: NFCTranslations(),     // optional, override copy
    eventListener: nil,                 // optional
    resultDelegate: self                // optional
)
```

Implement `NFCReaderResultDelegate` to receive the result:

```swift
extension MainViewModel: NFCReaderResultDelegate {
    func readResult(_ result: NFCResult) {
        switch result {
        case let .success(resultValue):
            print("✅ RESULT SUCCESS")
        case let .failure(error):
            print("❌ RESULT ERROR \(error)")
        }
    }
}
```

### SwiftUI

Use the `nfcReaderUX(isPresented:...)` modifier: it presents the flow full screen, dismisses it when it finishes, then calls `onResult`.

```swift
import SwiftUI
import NFCReaderUXSwiftUI

struct ContentView: View {
    @State private var isReadingPresented = false

    var body: some View {
        Button("Read my document") { isReadingPresented = true }
            .nfcReaderUX(
                isPresented: $isReadingPresented,
                sessionConfiguration: NFCSessionConfiguration(...),
                translation: NFCTranslations(),  // optional, override copy
                eventListener: nil                // optional
            ) { result in
                switch result {
                case let .success(resultValue):
                    print("✅ RESULT SUCCESS")
                case let .failure(error):
                    print("❌ RESULT ERROR \(error)")
                }
            }
    }
}
```

To manage the presentation yourself, embed `NFCReaderUXView(sessionConfiguration:translation:eventListener:onResult:)` directly. A new reading session starts each time the view is created; dismiss it when `onResult` is called.

---

## Configuration

`NFCSessionConfiguration` controls the flow:

| Property | Description |
|---|---|
| `documentType` | The type of document to read. Impacts UX title and animation. |
| `nfcProtocol` | The credentials used to perform the reading — **CAN** or **MRZ**. |
| `nfcPollingOption` | The NFC polling mode — **iso14443** or **pace**. |
| `readerMode` | Whether reading/validation happens **remote** (online) or **local**. |
| `consentUrl` | Optional consent page URL. If unset, the consent tip is hidden. |
| `hideSkipButton` | Hides the "Skip this step" button when `true`. |
| `showQuittingFlow` | Controls what happens when the user leaves the flow (close button). When `true` (default), the quitting flow is shown. When `false`, the flow is immediately finished with `NFCUxError.aborted(reason: nil)`. |

---

## Theme

The screens use the default IDnow theme. To apply your own colors, radius, spacing and fonts, configure **SunflowerSwiftUI** once, before starting the flow:

```swift
import SunflowerSwiftUI

let primitives = IDnowPrimitives(colors: customColors, radius: customRadius, spacing: customSpacing, font: customFont)
IDnowDesignSystem.shared.setup(primitives: primitives)
```

> **Note:** this also applies to the **UIKit** product, since its screens are SwiftUI. A theme set up through `SunflowerUIKit` is **not** applied to the NFC flow.

See the [Sunflower documentation](https://github.com/idnow/sunflower-sdk-ios) for how to build `IDnowPrimitives`.

---

## Translations

The library ships English copy by default. Override any string by subclassing `NFCTranslations` and passing it to `startNFCReading` (UIKit) or `nfcReaderUX(...)` / `NFCReaderUXView` (SwiftUI):

```swift
class MyCustomTranslations: NFCTranslations {
    // Override individual translations here
}
```

---

## Result

`NFCResult` reports the outcome of the flow:

| Type | Data Type |
|---|---|
| `NFCResult.success` | `NFCReadingResult` |
| `NFCResult.failure` | `NFCUxError` |

`NFCUxError` can be any of:

| Error | Description |
|---|---|
| `aborted` | The user aborted from the quit flow, with an optional reason (`nil` when `showQuittingFlow` is disabled). |
| `noMoreRetry` | The retry count was consumed. |
| `refusedConsent` | The user refused NFC read consent on the consent screen. |
| `readerError` | An error occurred during the NFC tag read operation. |

---

## Changelog

See [CHANGELOG.md](./CHANGELOG.md) for the full release history.

---

© IDnow. All rights reserved.
