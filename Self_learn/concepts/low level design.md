---
type: concept
area: os
status: new
requires: []
part_of: []
used_in: []
contrasts_with: []
---

## In my words

LLD vs DSA
- LLD is a vague requirement where we design classes and databases to tackle a huge problem.
- DSA is optimisation of a small problem through algorithms and optimisation.

LLD can also be called machine code.

HLD vs LLD
- HLD is the design of a proper big service, e.g. full services like Swiggy, Zomato, Amazon.
- LLD is the design of a sub-service covered in HLD, e.g. the ticketing system in BookMyShow, or the food-delivery system in Zomato.

What companies look for in LLD
- Clean, readable code.
- Code comparable to modern real-world systems/situations.
- Thinking in objects.
- Whether the design holds up in scaling and modernisation.

Three topics covered in this series
1. LLD formats
2. Metrics and rubrics
3. Interview patterns

Two interview types
- Machine code (Swiggy, Zomato, etc.): 60–90 min, live demo building.
- Whiteboard style (Goldman Sachs, Microsoft, etc.): 45–60 min design discussions.

How to learn and progress in LLD
1. OOPS
2. Four basic pillars of OOPS
3. Relationships of objects
4. SOLID
5. Interface vs Abstraction (what to care about and abstract)
6. Design Patterns
7. VML basics
8. LLD problem solving

SOLID
- S: one class one job; do not give all jobs to one class.
- O: open to extend, closed to edit; give additions to a class but do not edit its basics inside.
- L: child can replace parent, not the other way (to avoid breaking).
- I: no fat interfaces (no bloated systems).
- D: depend on interfaces.

Learning patterns in 3 buckets
- Creationals: Singleton, Factory, Builder
- Structural: Adapter, Decorator
- Behavioural: Strategy, Observer, State

LLD thinking
1. Clarify the constraints.
2. Find the entities.
3. Draw entity relations.
4. Write the classes.
5. Apply SOLID.
6. Add a pattern.
7. Edge cases.

Understanding relations
1. Association — the objects are independent.
2. Aggregation — objects can be inside the other but live on their own too.
3. Composition — the object has no meaning without the other.

How to present and how not to
- How to: clarify constraints; give clear responsibilities to classes; give the right rationale for each decision; think out loud; working demo.
- How not to: type code during discussion; drop pattern names without reason; bloated setup; long silences; half-built implementations.

## Example I ran

## What confused me

## Test myself

## Added by AI
- `contrasts_with`: HLD and DSA (mentioned above) — concept notes for these do not exist yet, so they are not linked. Add them to `Self_learn/maps/os.md` as todo.
