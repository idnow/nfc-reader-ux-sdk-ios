# Changelog

## [1.6.0] - 2026-12-04
### Added
- SwiftUI integration: new `NFCReaderUXSwiftUI` product, with `NFCReaderUXView` and the `nfcReaderUX(isPresented:sessionConfiguration:translation:eventListener:onResult:)` modifier
- `NFCReaderUXUIKit` product for UIKit integrations
- Introduces `NFCSessionConfiguration.showQuittingFlow` to control what happens when the user leaves the flow (close button). When disabled, the flow is immediately finished with `NFCUxError.aborted(reason: nil)` instead of showing the quitting flow
- Introduces `NFCSessionConfiguration.showBrandHeader` and `NFCSessionConfiguration.showBrandFooter` config params to hide the IDnow logo in the header and the IDnow branding footer.

### Changed
- Update `Sunflower` to 2.3.2
- Update NFCReader to 1.6.0
- **Breaking:** `ReaderError.mandatoryFileMissing(dataGroup:)` is replaced by `ReaderError.unrecoverable(reason:dataGroup:)` and `NFCUxReaderErrorReport.readingMandatoryFileMissing(dataGroup:statusWord:)` by `readingUnrecoverable(reason:dataGroup:statusWord:)`. The new `reason` is `ReaderError.UnrecoverableReason` (`mandatoryFileMissing`, `mandatoryAccessDenied`, `mandatoryUnparsable` or `mandatoryUnreadable`) in `ReaderError`, and its name as a String (`MANDATORY_FILE_MISSING`, …) in the report
- **Breaking:** `ReaderError.unrecoverable` (without associated values) is replaced by `ReaderError.internal(cause:)`, aligned with Android. `ReaderError.InternalCause` is `network` (server error), `abortFailed` (no reason could be retrieved for the error that ended the flow) or `missingConfiguration` (iOS only, the session configuration was missing)
- An unreadable `EF.SOD` now ends the flow with `ReaderError.unrecoverable(reason:dataGroup:)` instead of a retryable error
- **Breaking:** `NFCUxError.aborted(reason:)` now carries an optional `NFCAbortReason?`, `nil` when the quitting flow is disabled
- The screens are rewritten in SwiftUI with SunflowerSwiftUI. The UIKit product keeps the same `NFCReadingUX.startNFCReading(...)` API and hosts the SwiftUI flow in a `UIHostingController`
- **Breaking:** the theme of the flow is now configured with `SunflowerSwiftUI` (`IDnowDesignSystem.shared.setup(primitives:)`), including for UIKit integrations. A theme set up with `SunflowerUIKit` is no longer applied
- `NFCReaderUXLibrary` is kept as a legacy alias of `NFCReaderUXUIKit`
- **Breaking:** `NFCTranslations.errorReadTipRemoveCase()` becomes `errorReadTipRemoveCase(documentType:)`, with a dedicated default copy for passports
- Updated default copy of `NFCTranslations.readingRequestPresentId()`, `tutorialTitleDocument()` and `tutorialTitlePassport()`
### Removed
- **Breaking:** `NFCTranslations.tutorialTipWaitBeforePlacingDoc()`, the tip is no longer displayed

## [1.5.1] - 2026-11-26
### Changed
- Update Sunflower to 2.3.1

## [1.5.0] - 2026-11-05
### Changed
- **Breaking:** Minimum deployment target raised to iOS 15.0
- Update Sunflower to 2.3.0

## [1.4.4] - 2026-10-29
### Fixed
- Lottie animations not displayed

## [1.4.3] - 2026-10-26
### Changed
- Update NFCReader to 1.5.3

## [1.4.2] - 2026-10-19
### Changed
- Update NFCReader to 1.5.2
- Reduce the framework binary size

## [1.4.1] - 2026-10-01
### Changed
- Update NFCReader to 1.5.1

## [1.4.0] - 2026-09-24
### Added
- `NFCUxReaderErrorReport`, a structured error report (authentication, reading with data-group name and ISO 7816-4 status word, challenge, lifecycle, server, internal) delivered through the new `NFCUxEventListener.onNfcReaderError(report:)`
- `ReaderError.mandatoryFileMissing(dataGroup:)` reported when the mandatory EF.SOD is absent
- Non-ICAO documents now surface as `NFCUxReaderErrorReport.authenticationApplicationNotFound`
### Changed
- Update NFCReader to 1.5.0
- **Breaking:** `ReaderError.authenticationWrongCredentials` renamed to `authenticationFailed`
### Removed
- **Breaking:** `NFCUxEventListener.onNfcReaderError(error:details:)`, replaced by `onNfcReaderError(report:)`
- **Breaking:** `NfcReaderErrorEvent`, replaced by `NFCUxReaderErrorReport`

## [1.3.10] - 2026-08-28
### Changed
- Update NFCReader to 1.4.5

## [1.3.9] - 2026-08-07
### Changed
- Update Sunflower to 2.2.2

## [1.3.8] - 2026-07-30
### Changed
- Update NFCReader to 1.4.4

## [1.3.7] - 2026-07-23
### Changed
- Update Sunflower to 2.2.1
- Update NFCReader to 1.4.3

## [1.3.6] - 2026-07-03
### Changed
- Update Sunflower to 2.1.17
### Fixed
- Fix reading screen UI

## [1.3.5] - 2026-06-30
### Changed
- Update NFCReader to 1.4.2
- Add support for challengeError

## [1.3.2] - 2026-06-25
### Changed
- Update NFCReader to 1.4.1

## [1.3.1] - 2026-06-11
### Changed
- Set error to no longer retry when needed

## [1.3.0] - 2026-06-01
### Added
- Add abort session case
### Changed
- Update NFCReader to 1.4.0

## [1.2.4] - 2026-03-03
### Fixed
- Maintenance and fixes

## [1.2.3] - 2026-02-19
### Fixed
- Maintenance and fixes

## [1.2.2] - 2026-02-19
### Changed
- Update NFCReader to 1.3.2

## [1.2.1] - 2026-01-29
### Fixed
- Maintenance and fixes

## [1.2.0] - 2026-01-22
### Added
- New UX flow improvements

## [1.1.0] - 2026-01-19
### Added
- UX flow updates

## [1.0.1] - 2026-01-06
### Fixed
- Initial fixes

## [1.0.0] - 2025-11-28
### Added
- Initial release of the NFC Reader UX library
