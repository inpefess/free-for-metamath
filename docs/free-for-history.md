# Some historical facts about the "free for" concept

It is known by different names:
[Mendelson](https://doi.org/10.1201/b18519) calls such terms _free
for_ (a variable),
[Enderton](https://doi.org/10.1016/C2009-0-22107-6) - _substitutable_
(for a variable) and thus call this property of a term
_substitutability_, and [Cocchiarella and
Freund](https://doi.org/10.1093/acprof:oso/9780195366587.001.0001)
prefer to call a substitution of a term having this property a
_proper substitution_. Metamath literature typically refers to
_proper substitution_, but _free for_ appears to be more common (see,
e.g. [Stanford Encyclopedia of
Philosophy](https://plato.stanford.edu/entries/quantification/#ClaQuaLogIde)).

## Arguments for systems without "free for" concept

[Tarski](http://gdz.sub.uni-goettingen.de/dms/resolveppn/?PPN=GDZPPN002043203)
wrote the following regarding notions of a variable occurring free
and a term being free for a variable:

> The relatively complicated character of these two notions is a
> source of certain inconveniences of both practical and theoretical
> nature; this is clearly experienced both in teaching an elementary
> course of mathematical logic and in formalizing the syntax of
> predicate logic for some theoretical purposes.

Tarski's ideas were developed by [Kalish and
Montague](https://eudml.org/doc/137773) and
[Monk](https://eudml.org/doc/137774), then applied by Cocchiarella to
temporal logic in his [PhD thesis](https://hdl.handle.net/2022/22350)
and several years later to second-order logic in a
[paper](https://doi.org/10.1305/ndjfl%2F1093893584) where he
clarified "theoretical purposes" Tarski likely intended:

> it is highly desirable that we possess a formulation of both first
> and second order logic which can be extended without qualification
> to such areas as tense, epistemic, deontic, modal and logics of the
> like. Now proper substitution especially has been the main obstacle
> to such unqualified extensions of standard logic

Thirty years after Tarski's paper,
[Megill](https://doi.org/10.1305/ndjfl%2F1040149359) built a system
without the _free for_ concept that is _metalogically complete_ and
laid it to the foundations of Metamath's largest proof collection,
[set.mm](https://github.com/metamath/set.mm).

Following Megill's development of `set.mm`,
[Solovay](https://github.com/metamath/set.mm/blob/develop/peano.mm)
proposed a variant of Peano arithmetic without _free for_ concept.

## Arguments for systems with "free for" concept

More than a half a century after Tarski's seminal paper, elementary
courses in mathematical logic still employ these notions of
"relatively complicated character".

Even the fourth (posthumous) edition of Tarski's own
[textbook](https://doi.org/10.1093/oso/9780195044720.001.0001) on
elementary logic contains an informal explanation of the _free for_
concept: "in the substituted expressions we cannot admit any
variables having the same form as the bound ones".

Moreover, a more recent [textbook on modal
logic](https://doi.org/10.1093/acprof:oso/9780195366587.001.0001)
co-authored by Cocchiarella routinely gives an informal definition of
proper substitution without mentioning that back in the day it was
considered "the main obstacle".

Other philosophical logics (e.g. relevant) are no exception: their
known axiomatisations most probably include the _free for_ concept.
So if anyone seeks to formalise them in the Metamath language without
developing an alternative exiomatisation and proving its equivalence
to an existing one first, they will need to formalise the notion of
_free for_ beforehand.
