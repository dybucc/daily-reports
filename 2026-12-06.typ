#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-06)])

#title()

= Summary
Today work has focused solely on one thing --- Working through pending changes
and `FIXME` comments in my Neovim configuration. I've also gone through the
expected maintenance routine for the intercepting proxy server.

Beyond this, there's nothing much to comment on. I fixed a bunched of stuff I
had to do on the configuration, removed one plugin that I ended deciding I would
not use, and started working on a plugin for C macro conversions.

The only interesting tidbit is the C macro converter plugin. Back when I
implemented the in-process language server a few weeks ago, I had to stick with
a magic constant for the termination signal number that we send through RPC.

This was highly unsatisfying and back then I considered using the LuaJIT `ffi`
module, but reading through the docs, I found it did not run the C declarations
you give it through a C preprocessor.

So I basically decided to build a plugin that parses C code, extracts the
top-level `#define`s and converts the spans of those `#define`s into `static
const`s. My main usecase was signal constants in `signal.h`.

This I considered feasible because I can exploit the built-in Treesitter C
grammar that comes with Neovim to extract the information off of a high-level
representation of a C abstract syntax tree.

At this point, I'm still fleshing out the core functionality to properly extract
the Tresitter nodes, their spans and the values they expand to if they actually
expand to some value.

= Blockers
None.

= Plan for the week
I expect to continue working on the C macro converter tomorrow. I don't expect
it will take long but neither do I expect great results from it. After all, most
system header files have `#define`s gated behind conditional compilation.

I will likely retake my work on the `ctest` extension stuff and the Haskell
course later.
