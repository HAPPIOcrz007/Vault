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

Polymorphism = one method call that behaves differently depending on the object.

- Overriding (runtime / dynamic polymorphism): subclass or implementing class provides its own version of a method in the superclass/interface. Which version runs is decided at runtime by the object. Example: `Vehicle.getRequiredSpotSize()` — Car returns regular, Motorcycle returns small, Truck returns large; ParkingLot just calls the method on the `Vehicle` reference and stays unchanged when new vehicle types are added.
- Overloading (compile time / static polymorphism): same method name, different parameters. Compiler picks based on argument/declared type at compile time. Example: `add(int,int)` vs `add(double,double)`. Overloading follows the declared type; overriding follows the object.
- Reference type is checked at compile time; object type is used at runtime. A `Vehicle v = new Truck(); v.loadCargo()` fails to compile because the compiler only sees `Vehicle`, even though the object is a `Truck`. Casting works but is an anti-pattern (violates abstraction).
- Polymorphism is not automatically better than if/else. A small if/else (few types) is fine. Polymorphism pays off when types keep growing and the same switch/if-else is repeated in many places — then delegate to objects via an interface. "We grew the system by adding code, not editing it."
- Don't call overridable methods from a constructor (can cause null pointer in Java because the child isn't initialized yet).

Polymorphism vs inheritance: polymorphism controls variation; inheritance shares stable code.

## Example I ran

## What confused me

## Test myself

## Added by AI
- `part_of`: [[low level design]] — OOPS is step 1 of the LLD learning path from video 1.
- `contrasts_with`: inheritance (both in video 6; distinct roles).
