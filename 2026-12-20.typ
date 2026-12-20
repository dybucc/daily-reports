#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-20)])

#title()

= Summary
Today work has focused mostly on the `rust-lang/rust` PR about the OpenBSD
versioning matters. I've also managed to cram in one problem from @bird-2014,
which was the actual plan for today.

I started off by reading through the new feedback I got, which happened to be
overall quite light. The reason why I spent far more time than expected today on
the PR was that I found some other issues with my changes.

As mentioned yeseterday, I've been taking handwritten notes again. This seems to
always open my eyes to something I wasn't aware of before. This time it was
about the OpenBSD flavor that we were referring to throughout the PR.

I also found a couple of issues with the way I was wording the user-facing
documentation in the _Platform Support_ page. While taking more careful
handwritten notes, I got time to think about possibly misleading expressions.

These took quite a while to fix because, personally, doing everything with
handwritten notes takes an awful lot of time compared to doing it digitally. But
I'd rather go for an endurance run than a sprint.

I did get to push my work and comment on the PR thread before clocking out for
the day. With the time left I had, I decided to solve the latest problem I was
working on from Chapter 4 of @bird-2014 a couple of days ago. I've finished it.

= Blockers
None.

= Plan for the week
I expect to continue working on @bird-2014 tomorrow and keep going for three
days. The initial plan was to keep going for two days, assuming today would have
also been spent mostly on the book, but that turned out not to be the case.

#bibliography("bib.yaml")
