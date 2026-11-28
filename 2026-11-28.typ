#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-11-28)])

#title()

= Summary
Today work has focused on both exploring some more the idea of the lazy solver
for the `ctest` extension, and on solving more problems in Lean tacitly. I also
found a fairly odd error with the way instance synthesis works in Lean.

I started by taking a few more notes on the lazy solver. This eventually lead me
to conclude that the idea seems feasible. I didn't quite present it yesterday so
I'll do that today. It is intended to replace the current resolution algorithm.

The idea is that instead of attempting to resolve all `use` declarations as soon
as we are done parsing items off of the crate, we delay that until filter-time.
In other words, we treat the module tree as a read-only store.

`ctest` filters through all parsed items right after parsing them through the
user-provided skips. This is where we need to know whether users are comparing
an item's path with its source module path or with the path from an import.

To have control over the boolean equality implementation over paths, we can just
provide a custom type as part of the API of all parsed items we make public.
That implementation is where we actually start doing work with the lazy solver.

The solver would kick with any one path that didn't match the exact path of the
item against which boolean equality is being applied. It would perform a
traversal of the module tree starting with the initial segment of the path.

For each segment, it would check whether it can be reachable in the post-parsing
module tree. If it were, then a proof of "reachability" would trivially hold for
the segment, and the tail of the path could be considered next.

If it weren't, though, it would first consider the `use` declarations in the
module where the traversal is currently at. The details of the interpretation of
these are still a bit hazy on me, so I won't provide them just yet.

The idea is that the `use` declarations would be followed in the traversal while
filtering the target module of that "follow-up" with the segments coming up
later in the `use` declaration.

The process would repeat anew every time the module tree weren't enough to
provide information on the next segment of the path. Attempting to follow the
path of the `use` declarations would only happen if that were the case.

I believe that would avoid cycles and thus non-termination.

Lean-wise, I have solved a bunch more problems, but I can't yet provide
commentary on the tacit pearl I couldn't present yesterday because I've again
run out of time for today's report.

= Blockers
None.

= Plan for the week
I expect to continue working on the `ctest` extension matters tomorrow. The same
applies to Lean work. I really am running out of time now, so this is about it
for today's report.
