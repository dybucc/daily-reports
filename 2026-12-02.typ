#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-02)])

#title()

= Summary
Today work has focused on two things --- The `ctest` extension matters and the
Lean book. I have progressed in the specification of the lazy solver and have
worked through the first two sections of the chapter on applicative functors.

On the `ctest` side of things, I have further refined the specification of the
entry point and state monad exchange between the top-level `PartialEq`
implementation in which it will all be and the traversal function.

This eventually lead me to decide I should start a draft implementation of the
spec, which I have done in Lean. I have thus far managed to reproduce the bare
minimum types I already have in the Rust implementation.

In terms of the Lean book, I have finished the first two sections of the chapter
on applicative functors. I am still not entirely sure I get the purpose of
applicatives, but I think I'm starting to build some intuitions.

I get that the applicative is meant to be a way of falling through the whole
sequencing of computations regardless of whether the functor is still lifting
the value over which it is polymorphic, but that doesn't seem like enough.

I believe applicatives make the handling of continuations within monadic bind
easier by focusing on lifting the partially applied function throughout each
stage of the computation, but I've yet to confirm this idea.

I'll run through the example provided in the sections I worked through but
attempting to use monadic bind instead of an applicative's `seq`.

= Blockers
None.

= Plan for the week
I expect to continue working on the ctest matters tomorrow. Same goes for Lean
work. At this point, both involve Lean, so it is best if I speak of Lean book
work. I have no expected time table for the lazy solver specification.
