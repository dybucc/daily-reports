#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-26)])

#title()

= Summary
Today work has focused on a slightly different matter than the solver. This time
I decided to review my whole approach to the PR, and leave aside for a moment
the solver and the zipper specifications.

I just finished a feasible plan to get the PR merged before I started with
today's report. I decided to do this because I realized there were potentially a
number of decisions I made a few montsh ago that today I would deem subpar.

I also took notes on a few more points that had unanswered questions. Most of
those are solved now. The ones left are related to the solver. The specification
for it is almost complete, so I hope to answer those next Thursday.

The end result is a work that consists of two PRs. The first one is supposed to
"unflatten" `ctest`'s view on the parsed crate. One of the first things that I
did, and iterated on quite a bit, was a refactor on the way we parse items.

I finished that about two montsh ago, and also found a bug that I think (though
I have no formal proof) the new interface fixes. This also introduces the
concept of modules into the image that `ctest` has of a downstream crate.

I could not find a way to decouple the fact we now have memory-resident module
trees with later stages of the test generation pipeline. So instead I decided to
think up anew the one area where I draw a line with the second PR.

The first PR also changes the way modules are processed at filter-time and
template generation time. We introduce the zipper interface, which I almost
finished yesterday, to ergonomically traverse the module tree.

Then, for each module, we do the exact same thing `ctest` does now. We filter
items through the identifier-based skips, but we also produce the tests for all
items in that one module, and proceed to accumulate them in a generic template.

Once the traversal is done, we feed the template into the same Rust and C test
generators as `ctest` already uses. The effect of these modifications should not
suppose any public changes. They only pave the way for the second PR.

The second PR is where I introduce the solver. Then I also change the public
interface to set up skips, renames and whatnot, to now also take the solver as
an additional parameter to the closures that downstream provides.

Right as we are about to start the traversal that filters and gathers tests into
one container, we make sure to keep a solver around. This is then used in each
module's skips (filter-time). Produced tests also get item paths as identifiers.

By the end of the traversal, we have both the option to split the gathered files
into separate files or to have them all gathered in a single file. This
replicates the same idea as with the writer monad.

Thus far, everything seems feasible. I have checked with upstream `ctest` and
ensured I first updated my idea of the test generation pipeline. Of course,
there's certain stuff I will only meet later on, so we'll see.

I also worked on the usual proxy server maintenance. I did some update work
there, which revealed one huge inconsistency in the files I serve locally. That
is now fixed, though I would rather not give more details.

= Blockers
None.

= Plan for the week
I expect to move on to the OpenBSD PR in `rust-lang/rust` tomorrow. Work on the
lazy solver will resume by Thursday, and on Monday we will most likely come back
to work on @wadler-1989, and hopefully also @bird-2014.

#bibliography("bib.yaml")
