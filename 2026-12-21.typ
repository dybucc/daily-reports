#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-21)])

#title()

= Summary
Today work has focused on two things --- Working through the last two problems
of chapter 4 of @bird-2014 and reading through a paper recommended in the
chapter notes.

The day started by working through the equational reasoning proofs on the last
two problems of @bird-2014. This didn't take long but the thing that did take me
a while longer was to work through a more extended proof of mine.

One of the problems consisted of proving the equality between a monomorphic
version of a bifunctor's bimap and the proper `bimap` method from the
`Bifunctor` type class in Haskell. This was simple in itself.

I then went on to attempt proving using only equational reasoning that bimapping
with the identity function is definitionally equal to the identity function over
a bifunctor. This took longer because I had to develop auxiliary lemmas.

Once I was done with that, I, as per the usual, read through the chapter notes.
These often times reveal to me some must-read publication or book that happens
to be just advanced enough that it proves challenging to me but not impossible.

This time I got a book on the algebra of programming, which I'll read at some
point in the future, and Wadler's paper on free theorems. This I had already
come across before, so I thought it was high time to take notes on it.

That has taken up the rest of the day. I've finished taking notes on Section 1,
and almost finished them on Section 2. This will likely end up taking the rest
of the three days I allocated to functional programming work.

= Blockers
None.

= Plan for the week
I expect to keep working on taking notes on the paper tomorrow. The insights are
nice and I believe I got the idea and a bit of a categorical generalization that
uses higher-ranked types, but I have no proper formal proof.

#bibliography("bib.yaml")
