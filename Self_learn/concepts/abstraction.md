---
type: concept
area: cpp
status: new
requires: []
part_of: ["[[low level design]]"]
used_in: []
contrasts_with: []
---

## In my words

Abstraction = showing what matters, hiding the internal complexity. "Expose what is essential; hide implementation details behind clear interfaces."

- Without abstraction: OrderService knows Stripe exists, how Stripe charges a card, and Stripe's error handling → tight coupling. Adding PayPal/Razorpay forces OrderService to change.
- With abstraction: OrderService depends on a `PaymentMethod` contract (interface), not a concrete provider. Each implementation (CreditCard, PayPal, Crypto) handles its own detail. Adding Razorpay = one new class, OrderService untouched → loose coupling.
- What vs how: without abstraction, a class knows what to do AND how Stripe does it. With abstraction, it knows what can be done, not how.
- Abstraction is NOT making an interface for every class (that's ceremony). An interface earns its place when something actually varies or needs swapping out (multiple implementations).
- Look for variation: payment methods (credit card, PayPal, crypto, UPI); vehicles (car, motorcycle, truck). Too abstract = vague and useless; too specific = locks in one implementation. Pick just right — think about what the client needs, not how it gets done.
- Result: OrderService has a single responsibility (SRP); it calls `paymentMethod.process(amount)` and doesn't care about endpoints, auth, or request formats.

Abstraction vs encapsulation: abstraction hides how things work; encapsulation controls access to state/behavior.

## Example I ran

## What confused me

## Test myself

## Added by AI
- `part_of`: [[low level design]] — OOPS is step 1 of the LLD learning path from video 1.
- `contrasts_with`: encapsulation (both covered in video 6; distinct purposes).
