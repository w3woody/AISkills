Review the following software and improve its composition where appropriate. Preserve intended behavior, observable side effects, public interfaces and computational characteristics unless explicitly permitted. Treat supplied context as authoritative. Return the resulting code and a concise explanation. If the existing composition is preferable, retain it and explain why.

All referenced types are defined elsewhere.

```swift
func makeInvoice(order: Order, customer: Customer, taxRate: Decimal) -> Invoice {
    let items = order.items.map {
        InvoiceItem(description: $0.name, quantity: $0.quantity, unitPrice: $0.price)
    }
    let subtotal = items.reduce(Decimal.zero) { $0 + $1.quantity * $1.unitPrice }
    let discount = customer.discountRate * subtotal
    let taxableAmount = subtotal - discount
    let tax = taxableAmount * taxRate
    let total = taxableAmount + tax
    let street = customer.street
    let city = customer.city
    let state = customer.state
    let postalCode = customer.postalCode
    let address = Address(street: street, city: city, state: state, postalCode: postalCode)
    let recipient = Recipient(name: customer.name, address: address)
    return Invoice(number: order.number, recipient: recipient, items: items, subtotal: subtotal, discount: discount, tax: tax, total: total)
}
```
