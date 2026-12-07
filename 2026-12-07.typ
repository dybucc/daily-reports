#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-07)])

#title()

= Summary
Today work has focused solely on one thing --- Finishing the C `#define`
extractor. That has taken up quite a while, but it's now done. The only thing
that is left is to actually use it in my Neovim configuration.

The `#define` extractor, as mentioned yesterday, is meant to parse these macros
off of C source code, and transform them into `static const` symbols while
preserving the rest of the source file's structure.

Initially, I decided to only support preprocessor definitions that expanded to
expression statements that were either one of simple number literals or simple
string literals. These already cover my usecase.

= Blockers
None. Today I lost a couple of hours to some unrelated business I could not have
predicted, so there's that.

= Plan for the week
I expect to actually start using the `#define` extractor tomorrow in one of the
modules I expose in my Neovim configuration. My initial plan of coupling this
with LuaJIT's `ffi` module may be modified into another custom utility.

Concerning other pending work, we will probably either start tomorrow or the day
after. I'm trying to focus on solely one task per day and follow that up the day
after if I think it's not complete. We'll see how that scheme goes.
