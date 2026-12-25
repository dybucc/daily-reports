#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-25)])

#title()

= Summary
Today work has focused on the lazy solver. I have found a solution for the
potential performance issues that I suspected I would run into in the Rust
implementation, and have specified a possibly better traversal logic.

Work has not gone at all into furthering efforts into the actual solver. I
started by thinking some more about yesterday's notes. I was worrying decisions
made in the reference implementation would hurt the Rust implementation.

See, the solver was supposed to kick in when a path comparison fails between the
special-purpose type for item paths and the user-provided string. This meant
potentially $n - 1$ invocations of the solver and only $1$ successful one.

The above $n$ stands for the number of items in a module. The filtering logic,
as I may have explained in some prior report, computes a permutation of items
and user-set skips to get rid of items that are not meant to be tested.

If the solver is invoked in each path comparison that fails, the best-case
scenario is the above, and the worst-case scenario is just $n$ for a module that
has no such matching item path, whether declared or imported.

Because I have no control over the black box that the closure that sets up the
skip is, and because I'm already breaking the public API with the changes in the
PR, I thought I might as well break it some more and improve this situation.

The plan is to have each closure where users set up skips get passed not only
the item with the information on its path, but also the solver as a mostly
opaque type that allows attempting to match the paths of items.

This would also solve the issue with having to somehow keep access to the module
tree because we can just keep a light reference to it in the solver that gets
passed around to every closure.

Not only that, having a dedicated and public solver that can be invoked for
"smarter" path comparisons (i.e. accounting for imports and not just
declarations) would allow us keep a memoization table of finished resolutions.

This plan would also imply that we would have no need anymore for a
special-purpose type for item paths. This was only used to have the solver
intervene in its `PartialEq<impl AsRef<str>>` implementation.

On the side of the specification, this means I can focus solely on the traversal
logic. This I have also made some modifications to today, so as to both have a
more ergonomic and potentially more efficient implementation.

I mentioned in yesterday's report that I was thinking of using the zipper
pattern often associated with Haskell ADTs for this usecase. This fits the way I
have structured my data on both the reference and Rust implementations well.

That's why I've spent some time working on specifying a zipper interface for my
module tree. The idea is fairly basic, but it seems to work well. Still, it's
all just on paper, so I have to give it a go in GHCi.

On the Rust side of things, I'm thinking that zippers can be quite beneficial in
allowing me to focus on a specific area of a data structure while providing both
the possibility to just use an immutable reference, or own that one part.

This latter idea I will explore further once I'm done with the spec for the
traversal and have something working in Haskell. Maybe it turns out to be bogus,
after all. (Which would be the most natural outcome.)

= Blockers
None.

= Plan for the week
I expect to keep working on the lazy solver tomorrow as well. That's uptime for
it because I will move on to the pending OpenBSD matters in the PR in
`rust-lang/rust` on Sunday. @wadler-1989 work will resume on Monday.

#bibliography("bib.yaml")
