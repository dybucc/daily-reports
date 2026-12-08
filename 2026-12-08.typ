#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-08)])

#title()

= Summary
Today work has focused on two things and a bit of a third one --- I've worked on
building another utility on top of the C `#define` extractor I finished
yesterday, and then I worked on both the Haskell course and some Rust stuff.

I started off by checking my email and realizing that my GSoC mentor had pinged
me on a PR that I didn't get to merge during the program. I quickly got it
cleaned up and answered back on the status of it.

The PR was about the changes associated with an MCP that I revived from a prior
MCP my mentor submitted about a year ago to better support OS versioning in
OpenBSD targets. Almost everything was ready.

The one thing that was missing was having `rustc` attribute parsing recognize
newer versions than the one currently hardcoded in the compiler. This my mentor
recommended to make a special case for OpenBSD, but I don't like that.

While waiting for CI on the above changes to finish running, I continued working
on the `#define` extractor. This I finished and explained yesterday. It's made
to parse C "constants" off of headers and namespace them from within Neovim.

I thought I would use it coupled with reading in system header files to get back
strings that would be fed straight into LuaJIT's `ffi` module. This I wasn't
entirely clear about and, indeed, I ended up going down another route.

The first thing that I did was to add another utility to simply yield a
dictionary-like table of the parsed identifiers and values of preprocessor
definitions. That went well but I didn't get any further.

When I tried to actually use that with a string I read off of the `signal.h`
header file, I started experiencing what still seem to me like extremely odd
bugs. The new utility apparently returns a list even when I use a dummy value.

After banging my head against this for some time, I just moved on to Haskell
matters. I've finished an initial implementation of the Hanoi towers problem as
conceived in the lecture assignment, and I'm testing it out.

= Blockers
None.

= Plan for the week
I will most likely continue with the Hanoi towers problem tomorrow. If I get to
finish it fairly early, we will give the `#define` extractor another try, and
then back to the lazy solver specfication and draft implementation.
