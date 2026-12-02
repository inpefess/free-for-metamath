# Metamath theories with "free for" concept

This repository contains examples of formal proofs in the [Metamath
language](https://us.metamath.org/) that use the notion of a term
being _free for_ a variable in a first-order formula:

> A variable `x` is free in a formula `A` if, and only if, no
> occurrence of `x` in `A` lies within a scope of a quantification on
> `x`.

> A term `t` is _free for_ a variable `x` in a formula `A` if, and
> only if, no free occurrence of `x` in `A` lies within the scope of
> a quantification on `y`, where `y` is a variable which occurs in
> `t`.

You can browse generated representations of the proofs:

* classical logic (with Peano arithmetic):
  [HTML](https://inpefess.github.io/free-for-metamath/classical/)
  [PDF](https://inpefess.github.io/free-for-metamath/classical/main.pdf)
* relevant logic
  [R](https://plato.stanford.edu/entries/logic-relevance/logicr.html)
  (with basics of relevant arithmetic):
  [HTML](https://inpefess.github.io/free-for-metamath/relevant/)
  [PDF](https://inpefess.github.io/free-for-metamath/relevant/main.pdf)

# Why this project

Regarding notions of free variables and terms free for a variable
[The Metamath manual](https://us.metamath.org/#book) states that "it
is possible to use the Metamath language to implement these
concepts", yet provides no further details.

Metamath's largest proofs collection,
[set.mm](https://github.com/metamath/set.mm), defines free variables
but only in the object-language.

There were seemingly no earlier attempts to define _free for_ at
meta-level in other Metamath proof collections.

This project proposes an answer to the question: how does one define
_free for_ and related concepts as meta-language notions in Metamath?

# Verified

[metamath-exe](https://github.com/metamath/metamath-exe),
[metamath-knife](https://github.com/metamath/metamath-knife),
[mmverify.py](https://github.com/david-a-wheeler/mmverify.py), and
[checkmm](https://github.com/EricSchmidt-119/checkmm) can verify
Metamath files in this project.

# Copying

Metamath files in this repository are dedicated to the public domain
under the [CC0 Public Domain
Dedication](https://creativecommons.org/publicdomain/zero/1.0/).

[Metamath logo](https://us.metamath.org/copyright.html#logo) is in
public domain. Credits: N. Megill (1994) and G. Mascellani (2019).

[XITS Math font](https://fontlibrary.org/en/font/xits-math) is
licensed under the [Open Font Licence](https://openfontlicense.org/).

# More documentation

Find more details [here](./docs/index.md).
