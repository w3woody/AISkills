Review the following software and improve its composition where appropriate.

Preserve its intended behavior, observable side effects, public interfaces, and computational characteristics unless the task explicitly permits changes.

Treat the supplied contextual information as authoritative. Do not assume additional requirements or guarantees.

Return the resulting code, followed by a concise explanation of the changes you made and why they improve the software.

If you conclude that the existing composition is preferable, retain it and explain why.

----

The following function prepares an invoice for presentation. All referenced types and properties are defined elsewhere.

``` swift
func makeInvoice(
    order: Order,
    customer: Customer,
    taxRate: Decimal
) -> Invoice {
    let items = order.items.map {
        InvoiceItem(
            description: $0.name,
            quantity: $0.quantity,
            unitPrice: $0.price
        )
    }
    let subtotal = items.reduce(Decimal.zero) {
        $0 + $1.quantity * $1.unitPrice
    }
    let discount = customer.discountRate * subtotal
    let taxableAmount = subtotal - discount
    let tax = taxableAmount * taxRate
    let total = taxableAmount + tax
    let street = customer.street
    let city = customer.city
    let state = customer.state
    let postalCode = customer.postalCode
    let address = Address(
        street: street,
        city: city,
        state: state,
        postalCode: postalCode
    )
    let recipient = Recipient(
        name: customer.name,
        address: address
    )
    return Invoice(
        number: order.number,
        recipient: recipient,
        items: items,
        subtotal: subtotal,
        discount: discount,
        tax: tax,
        total: total
    )
}
```

