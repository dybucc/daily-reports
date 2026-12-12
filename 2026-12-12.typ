#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-12)])

#title()

= Summary
Today work has focused mostly on one thing --- Tweaking my Neovim configuration
after updating to version 0.13. There were quite a few changes that required me
to also change stuff in my custom plugins and overall configuration.

The first thing that I did, though, was to perform the usual maintenance on the
intercepting proxy. After checking everything was working fine, I tweaked a bit
the local files I serve and decided to run system package management updates.

This I always do on the weekends, and I also take a moment to read through the
changelogs of software I often use. Chief among these is Neovim, which this week
released a new major version with breaking changes.

I read through the changelog twice to first get an idea over what I would need
to fix and what I could immeditiately use to improve my configuration. The
second time I went through it, I also started making changes on the latter.

The end result was a fairly lengthy session of Lua programming that removed the
buffer line centering plugin I had implemented because of a new feature that
gets the same job done in Neovim, as well as a bunch of clean ups.

All in all, if we look at code from an engineering standpoint, a whole lotta
liabilities got removed. The commit I pushed with these changes was bliss ---
532 removals and 298 additions. I also took the chance to reorganize some stuff.

Then I moved on to thinking about the way I would structure my time in the
coming weeks. As mentioned yesterday, I thought I would switch from 90 minutes
work intervals to longer, multi-day intervals for a single task.

After having decided on this, I finished one Haskell problem I started
yesterday. I've yet to decide whether to keep going with Haskell or to switch to
Agda. I am yet unsure about which I will pick to push hard for.

I believe Agda can give me a great experience when it comes to proving certain
theorems I had in mind for a while, like those I studied earlier this year on
computational geometry and, more concretely, Delauney triangulations.

But at the same time, I dislike the fact prior art on proving those types of
theorem often requires postulating a whole bunch of axioms because of the nature
of certain proofs in that area of mathematics.

= Blockers
None.

= Plan for the week
I expect to probably keep working on Agda tomorrow. I am most likely to skim
through @lipovaca-2011 before that, just so I can move on with the lazy solver
draft implementation and specification.

#bibliography("bib.yaml")
