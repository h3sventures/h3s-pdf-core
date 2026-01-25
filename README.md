# H3S PDF SDK

`H3SPDFSDK` is a Swift SDK for **PDF manipulation and signing**, providing a simple async/await API to:

- Add digital signature placeholders
- Apply PKCS#7 digital signatures
- Add wet (image-based) signatures
- Insert manual digital sign annotations
- Apply text watermarks
- Retrieve updated PDF data after each operation

The SDK supports **Xcode** and **Swift Package Manager (SPM)**.

---

## Features

- Async/Await based API
- Digital signature placeholder generation
- PKCS signature embedding
- Wet signature (image) support
- Manual digital sign annotation
- Text watermarking
- Incremental PDF updates
- Swift Package Manager support

---

## Requirements

- iOS 14.0+ / macOS 11.0+
- Swift 5.7+
- Xcode 14+

---

## Installation

### Swift Package Manager (recommended)

Add the package to your project:

1. In Xcode: File → Add Package Dependencies…
2. Enter the URL of your package index or the binary release: `https://github.com/h3sventures/h3s-pdf-core`
3. Select the product `h3s_pdf_sdk`.

Your `Package.swift` might look like:
```swift
.dependencies([
    .package(url: "https://github.com/h3sventures/h3s-pdf-core", from: "0.1.0")
])

.targets([
    .target(
        name: "YourApp",
        dependencies: [
            .product(name: "h3s_pdf_sdk", package: "h3s-pdf-sdk")
        ]
    )
])
```
Then import the SDK:
```swift
import H3SPDFSDK
```

## Initialization

Use the initializer to configure the SDK with your license, UI configuration, and logging preferences.

```swift
let sdk = H3SPDFSDK(
    data: pdfData,
    licenseKey: "<YOUR_LICENSE_KEY>",
    logLevel: .none,
    logSubsystem: nil
)
```
- data: `Data` Raw pdf data.
- licenseKey: `String` Your H3S license key string.
- logLevel: `LogLevel` logging level. Defaults to `.none`.
- logSubsystem: `String` Optional custom log subsystem (e.g., your bundle ID). Defaults to the SDK’s subsystem.

### Access Updated PDF
```swift
let latestPDF: Data = sdk.updatedPDF

```
## Public API Usage

### Add Digital Signature Placeholder

Creates a visible digital signature field and returns the hash to be signed externally.
```swift
let hashData = try await sdk.addDigitalSignaturePlaceholder(
    at: PDFObjectLocation(
        page: .lastPage,
        position: .bottomLeft
    ),
    placeholderLength: 8192,
    signatureBoxSize: PDFSize(width: 200, height: 50),
    signatureImage: nil,
    additionalInfo: [
        .name("John Doe"),
        .reason("Document Approval")
    ]
)
```
- placement: `PDFActionButtonPlacement` for fixed action buttons (.top or .bottom). Defaults to .top.
- content: Closure receives `PDFActionsProtocol` for triggering actions. Return your overlay content.

### Sign Document

Embeds a PKCS#7 signature into the document.
```swift
let signedPDF = try await sdk.signDocument(
    signatureData: pkcsSignatureData
)
```
- signatureData: `.top` or `.bottom`. Defaults to `.top`.

### Add Wet Signature

Adds an image-based (handwritten) signature.
```swift
let signedPDF = try await sdk.addWetSignature(
    at: PDFObjectLocation(
        page: .lastPage,
        position: .bottomLeft
    ),
    image: PDFImage(imageData),
    signatureBoxSize: PDFSize(width: 100, height: 50)
)
```

### Add Digital Sign Annotation

Adds an empty digital signature field for manual signing in PDF readers.
```swift
let pdfWithAnnotation = try await sdk.addDigitalSignAnnotation(
    at: PDFObjectLocation(
        page: .lastPage,
        position: .bottomLeft
    )
)
```

### Add Watermark

Adds a text watermark to specified pages.
```swift
let watermarkedPDF = try await sdk.addWatermark(
    with: "CONFIDENTIAL",
    on: [1, 2],
    fontSize: 80,
    color: .default
)
```

## Public Types
### PDFObjectLocation

Defines where an element is placed in the PDF.
```swift
PDFObjectLocation(
    page: .lastPage,
    position: .bottomLeft
)
```

### PDFSize

Defines width and height for signature or image boxes.
```swift
PDFSize(width: 200, height: 50)
```

### PDFImage

Represents an image to embed in the PDF.
```swift
PDFImage(Data)
```
### PDFAdditionalInfo

Metadata used for digital signatures.
```swift
[
    .name("John Doe"),
    .contactInfo("john@example.com"),
    .reason("Approval"),
    .location("New York")
]
```
### PDFColor

Defines watermark color.
```swift
PDFColor.default
```
### Error Handling

All public APIs throw errors.
```swift
do {
    let pdf = try await sdk.addWatermark(with: "DRAFT")
} catch {
    print("PDF operation failed:", error)
}
```

## License

This SDK requires a valid license key.
- License validation is handled internally
- Public key is bundled with the framework

### Demo License key:
```swift
eyJ1c3IiOiJIM1MgVmVudHVyZXMiLCJleHAiOjE5MjQ4MzcyMDAsImF1ZCI6bnVsbCwiZGVtbyI6dHJ1ZSwiZmVhdCI6WyJkaWdpIiwid2V0Iiwic2FubiIsIndtcmsiLCJzcG9zIiwiZml4ZCIsImFubm8iLCJzaHJlIl19.PXganw6xq5dX3dX8bM2CB4/782+Vi/eWHytTcw5u4Tma+8Ok6i3mUKFG9kkeNricB+PXoalRELL/K/9Zp62sRr5nljjrB7E92743a4smR4q9exIsjZLzEPNaEgfL3JW2x/WEbczVFysXmadHkTyUqKcMy2JD0mIIT1lzrkAtSDCn9sQ42yuNvPOIxFBdAtx6vfJ5lA3iIUDH8tcKq3em00Tqm6DnEtlsKaa+z9V3Xyw+fOseN1S7Y+bpwbBIDt8H8/OsV3+AkI+yd3/D4NO+OfOyWHYkheVS5+3BbFw1XIcDKM2U/ni+e7cFgL8nW3yEAaR2Cgc8I8RzcZpfB08LMA==

```
