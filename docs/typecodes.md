# Typecodes used in this project

## Predicate calculus syntax

### Variables, constants, functions, and terms

`variable` is a typecode for variables.

We have function symbols in the object-language but we do not define
a generic typecode for a function of an arbitrary arity. Instead we
define several most common function symbol types: `unary-function`,
`unary-function-postfix`, `binary-function`, `binary-function-infix`,
`ternary-function`. This approach is inspired by
[peano.mm](https://github.com/metamath/set.mm/blob/develop/peano.mm).
We do not use all of these function types to formalise arithmetic,
some of them are given just as examples potentially usable in future
developments.

Variables are terms, and functions applied to terms are terms. `term`
is the typecode for terms.

There is no dedicated typecode for constants, they are just basic
terms that are not variables or functions applied to other terms. To
declare zero as a constant we write:

```
$c 0 $.
zero-is-a-term $a term 0 $.
```

This is again similar to peano.mm

### Predicates and atomic formulas

Similarly to functions, we do not define a typecode for an arbitrary
predicate symbol, we use instead several most common types:
`one-place-predicate`, `two-place-predicate`,
`two-place-predicate-infix`, `three-place-predicate`,
`four-place-predicate`. `two-place-predicate-infix` is, of course,
for the identity, and tree- and four-placed were added for possible
future development of [Tarski's
geometry](https://en.wikipedia.org/wiki/Tarski%27s_axioms).

Predicate applied to terms is an atomic formula for which we define a
dedicated typecode - `atomic-formula`. It is a design choice helping
to apply substitution rules differently for formulas with
(necessarily having `wff` typecode) and without quantifiers.

## Proper substitution

### Variable freedom

We do not need definitions for free or bound variables, but only for
variables not occurring free in a formula (which aslo include
variables not occurring at all). The respective typecode is
`not-free`. As any other Metamath typecode, it should be followed by
an expression, i.e. an arbitrary sequence of mathematical symbols.
There is however, a semantical pecularity: `not-free x , A` does not
mean that expression `x , A` is `not-free` (contrary to `variable x`,
for example) but rather that variable `x` does not occur free in
formula `A`. In fact, such statements should always be accompanied by
proper typecode assignments for `x` and `A`, e.g.:

```
$v x A $.
x-is-variable $f variable x $.
A-is-formula $f wff A $.
assumption $e not-free x , A $.
```

Usage of commas is not dictated by necessity of Metamath syntax but
chosen for readability.

One might say that typecode is a meta-predicate, and typically
typecodes are one-placed predicates (like `wff` or `\vdash`).
`not-free` is thus a two-placed meta-predicate.

### Proper substitution: two components

Proper substitution essentially has two main conditions:
* only free occurrences of a variable are substituted
* not any term can be substituted for a given variable in a given formula

They are represented by two respective typecodes: `substitution` and
`substitutable`.

`substitutable t , x , A` means that term `t` is substitutable (or
free) for a variable `x` in a formula `A`.

`substitution t , x , A , B` means that the result of substituting
term `t` for all free occurrence of a variable `x` in a formula `A`
yields a formula `B`.

Again, syntactically they are just typecodes preceding Metamath
expressions. Semantically they are rather three- and four-placed
meta-predicates.

In textbooks, substitution is more commonly defined as a
meta-function, of course, but it does not seem to be directly
expressible in Metamath.

Apart from the notion of proper substitution, `substitution` typecode
is useful for defining other things, for example, axiom schema of
induction (where 0 and `n + 1` are typically substituted for `n` in
the same formula).

### Substitution in atomic formulas

Substitution in formulas with quantifiers needs particular attention.
For atomic formulas, any substitution is "proper", so recursive
unfolding of `substitutable` stops as expected.

But since we define `substitution t , x , A , B` where `A` and `B`
are formulas, we cannot easily pass its recursive definition beyond
atomic formulas, to terms. To overcome this, we introduce another
typecode, `term-replacement` for substitution of terms in terms.
Namely `term-replacement t , x , t_1 , t_2` means that term `t_2` is
the result of substituting term `t` for variable `x` in term `t_1`.

This transition from formulas to terms is the reason of majority of
tedious axioms on substituting in predicates and functions of
different arity. It is also the most inelegant part of this project
since it encodes (simple, not "proper"!) substitution rules in a
language where they are built-in.

## Additional typecodes

The axiomatisation we used for relevant logic contained an axiom
schema of a form: if `A` is an axiom, then `\forall x A` is also an
axiom. To express it as is in Metamath, an additional typecode was
introduced: `is-axiom`. Naturally, there are no other rules producing axioms but we added an implicitly stated rule:

```
$v A $.
A-is-formula $f wff A $.
${
A-is-axiom $e is-axiom A $.
A-is-deducible $a \vdash A $.
$}
```

There is probably an equivalent axiomatisation without this
meta-predicate, but looking for it and proving the equivalence would
be against the spirit of the project trying to encode common
textbook concepts.
