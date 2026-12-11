#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-11)])

#title()

= Summary
Today work has focused on three different things --- The PR that was pending
from two day ago, working through the problem set for the first chapter of
@bird-2014, and debugging the `#define` extractor.

I started off by debugging the `#define` extractor, which followed from the
pause I made on the Hanoi towers problem solution in Haskell yesterday. I've had
great success in fixing this and have since started using it in other modules.

As it turns out, the odd issues I was experiencing while debugging it last time
were related to the caching mechanism that Lua's `require` library function
implements. I replaced that with `loadfile`, and kept on debugging.

The actual issue was due to the fact I assumed that nodes parsed by Treesitter
did not include comment nodes in the grammar nested as children of other
non-extra nodes (extra beign the terminology used for anciliary nodes).

In filtering out the top-level nodes in the `#define` extractor, I ensured that
only preprocessor definitions with two children nodes were kept. But if there's
a comment in the same line, that also becomes a child node of the directive.

The solution was simple, and debugging it didn't take long. The bulk of the work
went into figuring out why was it that running the in-process interpreter with a
chunk from a separate module was getting me incoherent results.

Afterwards, I moved on to the Rust PR that I got feedback on yesterday. My
mentor during GSoC noted a few things that I mostly agreed on. It was mostly
documentation matters, except for a question directed at a T-compiler member.

My mentor was asking about whether we would be allowed to add another injection
to the coproduct that handles the set of accepted keys and values in the
check-cfg system. This is what validates conditional compilation predicates.

The T-compiler guy answered back saying we could just hardcode the values for
OpenBSD versions into the compiler but I already expressed dissatisfaction with
this solution twice before. My mentor asked again if we could use a regex.

At this point, we're awaiting an answer from the T-compiler member. I then moved
on to working through the problem set for the first chapter of #acite(
  <bird-2014>,
)'s book on Haskell. This I did without putting much thought into it.

After finishing it, I decided a potentially better use of my time would be in
working through some Agda book instead. Haskell seems fine but no book teaches
you language extensions and that's where the interesting verification bits are.

I don't want to keep going with Lean because it seems like it gives tactics a
bit too much of a central role. I had a whole lot of fun proving the
propositions up to chapter 4 of the theorem proving book, and I want more.

Granted, I must also factor in that I have to finish the specification and draft
implementation for the lazy evaluator. And if it works better than my current
approach to module resolution, I have to port it over to the ctest extension PR.

Overall, the latter part of the day has been one of self-doubt. Should I work
through some Agda course and then keep going with the lazy solver or should I
just work on the lazy solver? I can always split my time, as I have thus far.

= Blockers
None.

= Plan for the week
I can't say for sure what exactly am I going to keep working on next. I have to
better formulate my thoughts and see about distributing my time. I have already
done that before, and it was only until this week that I decide to change it.

I would like to continue dividing my time into different tasks, but I would
rather have long intervals for a single task. Determining how long those
intervals should be I will likely leave to tomorrow morning.

#bibliography("bib.yaml")
