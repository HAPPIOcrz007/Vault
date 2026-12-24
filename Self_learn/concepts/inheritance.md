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

Inheritance = an is-a relationship that shares code from a parent class to child classes.

- Example: `BankAccount` is parent; `SavingAccount` and `CurrentAccount` are children — they share `balance`, `deposit`, `withdraw`, transaction history. A change in the parent replicates to all children.
- Pros: code reusability, shared implementation. Cons: tight coupling and rigidity — every child is affected by parent changes, making the tree rigid.
- Bad inheritance example: `ElectricCar extends Car` and overrides `startEngine`. The behavior is fundamentally different (no engine), the tree gets messy with hybrid/hydrogen/solar, and Java allows only one parent.
- Composition alternative: extract the varying behavior (drive train) into its own interface; `Car has a DriveTrain` (GasEngine, ElectricMotor). Car stays unchanged; new drivetrains are added without touching Car. "Car has a drivetrain" vs "ElectricCar is a Car."
- When to use inheritance: only when there's a stable parent-child relationship (is-a) AND stable shared code. First choice should be composition + interfaces; justify inheritance explicitly.
- Diamond problem: `D extends B and C`, both extend `A`. `D.hello()` — which version? Does D get one or two copies of A's field? Java: a class can extend only one class → no diamond possible. C++: virtual inheritance shares one `A`. Java 8+ default interface methods can clash → you must override to disambiguate.
- Square–rectangle problem: in math a square is a rectangle, but in code `Square extends Rectangle` breaks because resizing width then height gives 16 instead of 20 — the child can't keep the parent's promise (relates to Liskov Substitution Principle).
- Don't call overridable methods from a constructor (parent constructor runs first; child field not set yet → null pointer). Fix: make helpers private/final.
- Yo-yo problem: deep hierarchy makes you jump up and down between parent/child to find what actually runs.
- Gorilla–banana problem (Joe Armstrong/Erlang): you asked for a banana, but inheritance hands you the gorilla holding the banana plus the whole jungle — you get fields, parents, dependencies you never asked for.

Inheritance vs composition: inheritance is is-a + shared implementation; composition is has-a + delegated varying behavior.

## Example I ran

## What confused me

## Test myself

## Added by AI
- `part_of`: [[low level design]] — OOPS is step 1 of the LLD learning path from video 1.
- `contrasts_with`: composition (composition is the alternative discussed; no composition note exists yet, so left unlinked).
