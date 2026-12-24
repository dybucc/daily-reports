#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-24)])

#title()

= Summary
Today work has focused on the solver for arbitrary item paths in the `ctest` PR
implementing support for modules. This follows up from three days' ago. This
time I've taken notes on two new issues.

Beyond the issue I found three days' ago about glob-terminated use declarations
potentially missing some item when importing all "syntactic" items in the target
module (the first issue I took notes on), I have found another issue.

I noticed that it could be that the solver does not terminate in some cases. But
the fix seems simple. Let me first explain the case where the issue is made
apparent.

The algorithm, as presented last time, is expected to reach a point where a
"syntactic" item (i.e. an item that is not declared in the current module) is
expected to be found within the current module (i.e. it is a "semantic" item).

The algorithm then looks through the list of `use` declarations in the module
and attempts to resolve each one in turn, checking whether they yield an item
with an identifier matching the segment that we couldn't find a "syntactic" item
for.

Suppose the first `use` declaration in that list happens to refer to the same
module where the `use` declaration is at (i.e. the current module in the
traversal). This is valid through a separate `super`-relative `use` declaration.

The new search, which is meant to munch through the `use` declaration that has
the current module as the leading segment, will obvioulsy not find the current
module within itself. The import that brings it into scope comes later on.

In that situation, it will spawn another search on this module that will go
through, again, its `use` declarations, and attempt to resolve each. This will
stumble upon the same issue, and we got ourserlves non-termination.

Of course, you could just say, "remove the `use` declaration" with which a new
search is spawned in the current module. That's fair and, for now, also the
solution I've gone for. But that means the module tree ought be mutable.

I really do not want to meddle with raw pointers or having to change the whole
scheme to be more logically convenient for the borrow checker to understand. So
I have to keep the module tree that we use for the traversal owned.

But that means a huge explosion in memory usage if the crate parses into a large
module tree, as I think is `libc`'s case (though I have no bencharmarks to show
this). I've thought for a tad bit of an alternative solution for this.

Recently, I read through Chapter 14 of @lipovaca-2011, which spoke about
zippers. These are essentially data structures that keep a view into another
data structure while keeping "motions" through the data structure efficient.

We keep a hole in the zipper for our current position in the data structure by
storing the "left" and "right" of the hole in the original data structure within
the zipper. In a tree, the "left" and "right" don't know about the current node.

Well, I thought that maybe, just maybe, we can do that in Rust as well by having
the zipper data structure provide a way of exploring a single item at a time of
the module tree as either one of a reference or an owned item.

But this will require further thought because it's not entirely clear to me how
to adapt this idea of the zipper to datatypes that are not quite algebraic in
nature (like Rust `Vec`s --- At least not practically algebraic).

= Blockers
None. I had to write the report earlier today because I've got some stuff to
deal with later.

= Plan for the week
I hope to continue working on the lazy solver tomorrow. I will most likely
ignore this efficency issue until I actually finish the Haskell reference
implementation and I consider the revised spec finished.

#bibliography("bib.yaml")
