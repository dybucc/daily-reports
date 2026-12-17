#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-17)])

#title()

= Summary
Today work has focused entirely on the lazy solver specification and draft
implementation. I can proudly say that almost the entire specification has been
completed. I've worked on it in a literate Haskell file.

Most of the specfication followed up from my efforts on the Lean side of things.
This didn't get me too far, but the last three months' worth of work were
definitely worth it.

The idea remains mostly the same. We delay resolution up until the point where
we compare the paths of items. Of course, this requires the use of a dedicated
type for item paths, which currently implies one huge cost on the Rust side.

This dedicated path type both packs the item's path and its ID. It also bundles
the entire module tree, so that resolution can look up the path of the item with
which we are performing the comparison.

When comparing the item, we first attempt to parse it into a path. This is the
only point of failure during the comparison. Once we're past this, we proceed to
start a search throughout the module tree for an item with the parsed path.

The search I will not describe in detail because I already wrote up what I
believe to be a fairly precise specification for its algorithm. This is part of
the literate program, which I have in a public repo.

The algorithm turned out simpler than I thought it would, which is great. Unlike
prior attempts at resolution, I believe this one will surely terminate because
"progress" is made every time a module is found.

This is where the main difference with my prior attempts lies at. Previously, I
took an eager approach that attempted to thoughtlessly resolve modules. This
meant I could find nested occurrences of a given module infinite times.

The "lazy" solver doesn't try to get a precise module tree where all use
declarations are resolved, but rather follows through only as many nested
occurrences of a module as a path may indicate.

An example will do best in clearing this up.

```rust
mod foo {
    use super::*;

    pub struct Foo;

    const FOO: foo::foo::foo::Foo = Foo;
}
```

As I've already mentioned in prior reports throughout the last three months, the
above is accepted by rustc. The path of the type used for item `FOO` could
validly include an infinite number of `foo` segments.

This is due to the use declaration that repeatedly imports the items of the
parent module to module `foo`, which includes itself. Prior attempts on my side
tried to resolve the items that the use declaration imports after parsing.

As I also explained in prior reports, this meant I had to come up with
heuristics to detect this codata pattern. With the new approach I've specified
today, we focus on a single path, and on munching through this one path.

In the above example, if some skip were being set up in `ctest` and the path
`foo::foo::Foo` were used, we would look at each segment, and conclude whether
it can be found by looking at the module tree and following use declarations.

For each such segment that we were capable of satisfying, we would remove it and
continue with the tail end of the path. This ensures we always make progress
when attempting to resolve a path because everything is on demand.

= Blockers
None.

= Plan for the week
I expect to continue working on the lazy solver tomorrow. I've started working
on the Haskell reference implementation. I've managed to also port over the
minimum set of types from the Rust side of things, with some extra type-foo.

Much like with the first part of the week, I expect to spend two more days on
this. Even though more exhausting, it seems multi-day bouts yield superior
results than 90-minute bouts.
