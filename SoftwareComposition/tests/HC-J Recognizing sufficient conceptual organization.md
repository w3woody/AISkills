Review the following software and improve its composition where appropriate.

Preserve its intended behavior, observable side effects, public interfaces, and computational characteristics unless the task explicitly permits changes.

Treat the supplied contextual information as authoritative. Do not assume additional requirements or guarantees.

Return the resulting code, followed by a concise explanation of the changes you made and why they improve the software.

If you conclude that the existing composition is preferable, retain it and explain why.

----

``` swift
func makeThumbnail(
    from image: Image,
    maximumDimension: Double
) -> Image {
    let scale = min(
        1,
        maximumDimension / max(image.width, image.height)
    )

    let width = image.width * scale
    let height = image.height * scale

    return image.resized(width: width, height: height)
}
```

Assume that the input dimensions and maximum dimension are strictly positive. Resizing is the only potentially expensive operation.

