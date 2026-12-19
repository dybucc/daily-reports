#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-19)])

#title()

= Summary
Today work has focused solely on verifying whether I really got the lazy solver
search strategy, as explained in yesterday's report and as reflected in the
repo, right for all cases. I found this not to be the case.

The issue is in that, when searching for use declarations, if we ever find a use
declaration that is glob-terminated, we only ever return the items that are
syntactically part of the module where the search bottomed out on.

This, in turn, means that the search that spawned that search is limited only to
the items that are declared within the module where the use declaration bottomed
out on. This set is not necessarily composed of the entire set of items.

That's because imports (use declarations) within the module that preceded the
glob segment of the use declaration of the nested search are not resolved. After
all, the whole thing is on demand. Resolution would make the scheme eager.

Attempting to resolve the items within the module again takes us back to our
prior attempts at eager evaluation. That has a number of issues with
non-termination that have thus far seemed to require messy fixes.

I only noticed because I reviewed the whole thing from scratch in handwritten
notes. I've also worked on a proof of the left inverse conversion functions
between the types for use declarations and paths.

These I jointly consider within a GADT indexed by a promoted data-level index
because "regular" paths reduce to use declaration paths terminated by names. I
just finished the proof before writing today's report.

= Blockers
None.

= Plan for the week
I've yet to find a solution for the problem I stumbled upon today. Either way,
today was uptime for lazy solver work. I will not retake work on @bird-2014
tomorrow, but instead tend matters in the `rust-lang/rust` PR on OpenBSD.

#bibliography("bib.yaml")
