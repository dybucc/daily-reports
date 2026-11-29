#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-11-29)])

#title()

= Summary
Most of today has seen me working on making one particular Lean problem
point-free. This follows from my going through all problems in the functional
programming book tacitly instead of using point-ful or do-notated definitions.

`ctest` work has been very light today, so there's nothing new to report.

Today I have more time for the daily report, so I'll be showcasing the tacit
definition from two days ago. To solve some problems tacitly, I had to build up
case analysis functions for the involved inductive types.

Case analysis functions essentially allow running a closure over the value
constructors of an inductive type. It's a lot like a functor's `map`, but it's
fully monomorphic and you're not constrained on the source type's polymorphism.

To make tacit work out in cases where you don't even have a foldable type, case
analysis functions (also known as elimination rules) can be built up for the
types that don't have functions with which you can compose a combinator with.

Well, I thought that stuff only needs to be tacit in so far as it has to be
pattern-matched. That means I can come up with a partially point-free solution
that only takes an explicit point --- The inductive type.

```lean
inductive Prim (special : Type) where
  | add
  | sub
  | mul
  | other : special → Prim special

def Function.apply : (α → β) → α → β := id

example : Prim special → (fₐ fₛ fₘ : Unit → α) → (special → α) → α :=
open Function (apply) in
open Function renaming const → const' in
  λp : Prim special ↦
    match p with
    | .add => (const' _ ∘·) ⍤ const' _ ⍤ const' _ ∘ flip apply ()
    | .sub => (const' _ ∘·) ⍤ const' _ ⍤ flip apply () ⍤ flip (const' _)
    | .mul => (const' _ ∘ flip apply () ∘·) ⍤ flip (const' _) ⍤ const' _
    | .other sp => (flip apply sp ⍤ flip (const' _) ∘·) ⍤ const' _ ⍤ const' _
```

An explanation is not necessary --- Drilling into it is the only way into bliss.

= Blockers
None.

= Plan for the week
I expect to continue working on fleshing out the new approach to use declaration
resolution tomorrow. That should do it on the `ctest` side of things. If it
seems feasible, then we'll scratch all of the work of the last month and a half.

Lean-wise, I expect to continue working on the problems as I've done thus far.
