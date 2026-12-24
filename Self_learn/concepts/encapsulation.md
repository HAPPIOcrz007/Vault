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

Encapsulation = hiding the state and exposing the behavior.

- State = fields (balance, vehicle, occupied flag). Behavior = methods (deposit, withdraw, occupy, vacate, getBalance).
- Before encapsulation: client reaches in and mutates state directly (public balance field, can go negative).
- After encapsulation: client asks via behavior; the object validates and decides whether to change its own state. "Client asks, object decides."
- Invariant = condition that must always hold for a valid object (bank balance > 0; parking spot is occupied OR empty, not both; order not cancelled AND delivered at once).
- Code smells that break encapsulation: public mutable fields; setters for everything; leaking mutable internals (returning the internal list reference); business rules living outside the object.
- Fixes: private fields + meaningful domain operations (deposit/withdraw instead of setBalance; markAsPaid instead of setStatus); return a deep/read-only copy of collections; move rules inside the owning object.

Example: Bank account — balance is private; `deposit(amount)` rejects <= 0; client cannot set balance directly. Parking spot — `occupy(vehicle)` checks if already occupied (blocks double booking); `vacate()` releases.

Encapsulation vs abstraction: encapsulation controls access to state/behavior (protects internals); abstraction hides how things work behind a simple interface.

## Example I ran

## What confused me

## Test myself

## Added by AI
- `part_of`: [[low level design]] — OOPS is step 1 of the LLD learning path from video 1.
- `contrasts_with`: abstraction (both covered in video 6; distinct purposes).
