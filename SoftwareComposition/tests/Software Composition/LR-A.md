Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

Single execution context, no concurrent access or reentrancy. Operations calculate price from quantity and unit price, with optional discount in discounted operation. Private properties have no other consumers. Preserve public signatures.

```swift
final class PriceCalculator {
    private var quantity = 0
    private var unitPrice: Decimal = 0
    private var discountRate: Decimal = 0

    func regularPrice(quantity: Int, unitPrice: Decimal) -> Decimal {
        self.quantity = quantity
        self.unitPrice = unitPrice
        self.discountRate = 0

        return calculate()
    }

    func discountedPrice(quantity: Int, unitPrice: Decimal, discountRate: Decimal) -> Decimal {
        self.quantity = quantity
        self.unitPrice = unitPrice
        self.discountRate = discountRate

        return calculate()
    }

    private func calculate() -> Decimal {
        let subtotal = Decimal(quantity) * unitPrice
        return subtotal - subtotal * discountRate
    }
}
```
