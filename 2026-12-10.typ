#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-10)])

#title()

= Summary
Today work has, again, focused solely on the Hanoi towers problem. I've debugged
the sample test case that I started off with yesterday, but have not yet
finished a complete solution. Today was the deadline I set, so I've not made it.

Fairly late into solving the problem, I noticed that the lecture assignment
document really did mean to give one huge clue in the simple algorithm they
present. At first, I thought it was deliberately underspecified.

This turned out to be "partially" the case. It is, indeed, underspecified, but
the hint it gave was that one can simply focus on solving a part of the problem,
and the full solution we can build up with straightforward data "massaging".

The idea with a 3-peg instance of the Hanoi towers problem is that if one can
find the set of moves that lead to the state with $n - 1$ disks in the auxiliary
peg, and mirror that list, append it to the original list and get the solution.

Of course, the work I already did is still useful to get to that target state,
but it means exploring the search space is less of a slog because you're only
looking for half of the most optimal list of moves.

This is still presenting some difficulties to get right for a sample case with 4
disks because it loops infinitely. I've built up as well a number of tracing
utilities that I plugged into existing functions, but I've not yet solved it.

= Blockers
None. The Hanoi towers problem I will now put on hold. Proving the principle of
excluded middle from double negation elimination has also been on hold for a
while. The same goes for the one proposition in the Lean theorem proving book.

= Plan for the week
I expect to go back to the `#define` extractor tomorrow, see if I can figure
that out, and then move on to Rust matters. Today I got some feedback on the PR
that I recently got pinged in, so that will go before the lazy solver.
