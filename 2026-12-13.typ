#import "@local/scratchpad:0.1.5": *

#show: template.with(title: [Daily report (2026-12-13)])

#title()

= Summary
Today work has focused mostly one one thing --- Working through another one of
the problems in @bird-2014. This followed up from yesterday's work, though today
I've also studied certain parts of @lipovaca-2011.

I started off by giving @lipovaca-2011 a quick read. This I had already used in
the past to get around some of the differences Haskell has with other languages
I've worked on before like Idris or Lean.

While reading through the chapter on monads, I found this one explanation for
the `filterM` function. It is used to quite cleanly compute the power set of a
set represented as a Haskell list. This I was honestly surprised by.

```haskell
{-# LANGUAGE GHC2024 #-}

module FilterMList where

import Data.Bifunctor (bimap)
import Data.Bool      (bool)
import Data.Kind      (Type)
import Data.List      (singleton)

powerSet :: forall a. [a] -> [[a]]
powerSet = filterM (const [True, False])

split :: forall a. a -> (a, a)
split x = (x, x)

filterM
  :: forall (f :: Type -> Type) a. Applicative f
  => (a -> f Bool)
  -> [a]
  -> f [a]
filterM =
  (((<*> pure []) . foldr ((fmap (++) .) . flip (<*>)) (pure ([] ++))) .) . map
  where
    map :: (a -> f Bool) -> [a] -> [f [a]]
    map =
      fmap . (uncurry (<*>) .) . (. split) . bimap (pure . bool [] . singleton)
```

The above is the implementation I worked on for a while today to try to
understand how come the `powerSet` function could be so easily defined. The main
outcome of that was an improved understanding of the list monad.

The above also showcases what I would consider to be a tacit pearl for the
definition of the `filterM` function. The function I will only explain briefly
because it is easier than it looks like --- The list monad is more important.

Filtering values monadically gets at the idea of mapping the list functor over
the boolean applicative, and then sequencing that with the `Bool` type's
elimination rule. The resulting list of lifted lists you then append in a fold.

Now, when the resulting list turns out to be the list monad (here the list
applicative), this means you get to the right fold with a list of lists of lists
of #sym.alpha. The $k$-combinations you then obtain through those inner
#sym.alpha;s.

For each #sym.alpha within it, the list used to represent the set will yield two
other lists with both an empty list and the singleton wrapping that same
#sym.alpha value. The sequencing computation is what progressively combines
values.

That sequencing is found in the transform we use for the right fold.

= Blockers
None.

= Plan for the week
I expect to continue working on some more problems and stuff that differs in
Haskell from similar functional languages tomorrow. Once I'm clear on that side
of things, I will likely move on to the lazy solver, as planned yesterday.

The expected timeline is to spend a couple of days working only on one task
instead of diving up the time of one day into multiple tasks.

#bibliography("bib.yaml")
