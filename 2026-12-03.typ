#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-03)])

#title()

= Summary
Today work has focused on two things --- The `ctest` extension matters and the
Lean chapter on applicative functors. The former has seen me working on actual
types for the draft implementation of the lazy solver's specification.

Lean work on the book has focused on understanding the difference between
applicative functors and monads, taking a few notes to really reach the moment
of enlightenment and working through some equational reasoning proofs.

The work on the specification has not progressed in the sense of having moved on
to some other part that was yet unspecified. Instead, I've been defining the
data types and functions in the Lean reference implementation.

This revealed a few holes in my understanding, and it also gave me the chance to
put into practice my newly acquired knowledge of applicative functors for the
item lookup function. I will most likely keep that in the Rust implementation.

= Blockers
None.

= Plan for the week
I expect to continue working on the `ctest` extension matters tomorrow. The same
goes for Lean work. There's no expected schedule on which to deliver the spec.
Lean work is currently involved in some more proofs of the `Applicative`
contract.
