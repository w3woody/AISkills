Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Dimensions and maximum dimension are positive. Resizing is the only expensive operation.

```swift
func makeThumbnail(from image: Image, maximumDimension: Double) -> Image {
    let scale = min(1, maximumDimension / max(image.width, image.height))

    let width = image.width * scale
    let height = image.height * scale

    return image.resized(width: width, height: height)
}
```
