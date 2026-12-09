#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-09)])

#title()

= Summary
Today work has focused solely on the Hanoi towers problem. A solution has been
finished, which thus far seems to work on small input test cases. Most of it
I've already converted into point-free code but it's not done yet.

The solution I will not yet include in the report because it is not fully tacit
and I was just debugging a sample case before starting to write today's report.
I will describe the high-level idea, though.

I'm approaching the problem from the lens of the tabular method. In other words,
I'm using bottom-up dynamic programming. In Haskell, and especially with the
constraints in the lecture assignment, this becomes quite nifty to get right.

The idea is that we replicate the decision procedure that a human would go
through when exploring the state space. The optional assignment that follows
this one also asks for optimality, which this solution lends to fairly well.

The initial state is given by that of some $n$ number of disks in one of the
pegs, which by the ordering condition, also allows assignment of weights to each
of the disks. We describe this through a three-tuple of a list of weights.

I have not thought through the problem too much, so I am not entirely sure
whether cycles would be possible in the graph built off of exploring the state
space. Just in case, though, I also added a memoization table to the state.

The "table" is unlike that you would use in contexts with more low-level access
to memory. It exists within a single dimension, and it's basically a list we
constantly traverse to check if a state has already been explored.

Each time around, a decision procedure evaluates the current state and produces
a list of possible moves that would be considered legal to make. Then we filter
those that are already memoized, and go down the DAG path of the new states.

For small test cases, this is already proving to be one huge slog. I may very
well end up dropping the memoization table because it doesn't itself carry any
value with which we use some state to index into it.

Unlike other DP problems, I doubt we could possibly reach the same state from
two different prior states.

= Blockers
None.

= Plan for the week
I expect to continue debugging the solution I finished today. This may end up
simplifying our current approach, but we'll see. Once we're done, though, I'll
check out the `#define` extractor again, and then it'll be lazy evaluator time.
