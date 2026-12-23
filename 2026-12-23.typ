#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-23)])

#title()

= Summary
Today work has focused, once again, on working through @wadler-1989. This
follows up from the last two days' worth of work. I have managed to somehow move
through almost three sections in one day. Though it's not good.

I got to work on the rest of Section 3 today, which didn't have much else for me
to comment on after yesterday's work. I did find that my odd clean proof of the
inverse identity of the presented isomorphism was not odd at all.

As it turns out, while working through the isomorphism for some type $A$ and its
"equivalent" (informally) $tilde(A)$, I started with the proof that required
parametricity but the need for it completely flew out of my radar.

There was need for the parametricity result in the paper for the proof that I
thought finished yesterday. This I attempted to repair today but realized I
didn't quite understand the result in the paper.

At this point, I had two options --- Either move on with the next section or
otherwise stick with this one until I got it. Considering the paper is a
sidetracking activity of working through @bird-2014, I decided to move on.

I then worked through Section 4, which was a fairly straightforward review of
second-order lambda calculus and Section 5, from which I barely got anything
because I think I was tired. This is where some chaos ensued.

While taking notes on Section 5, I noticed I was having blank moments where I
would stare at the piece of paper without the first idea what to write next,
even though I had a plan formulated in my head before starting out.

This lead me to attempt changing the format of the notes to digital notes. What
a bad decision, and what a good lesson. If I'm blank on paper, I'm dumb in front
of a digital screen and a keyboard. I resumed Section 6 on paper.

Section 6 largely relies on definitions in Section 5, so notes on it have had me
retaking the notes on Section 5 that I attempted to take digitally (but failed)
back to pen and paper. This is still a WIP.

= Blockers
None.

= Plan for the week
I expect to keep working through the paper next Monday. The next three days will
be spent on the lazy solver, and on Sunday I will tend pending matters in the
OpenBSD PR back at `rust-lang/rust`.

I hope to finish the paper between next Monday and Wednesday, which seems
feasible considering there's three pages left and the main result, as well as
the corresponding proof, is in Section 6.

#bibliography("bib.yaml")
