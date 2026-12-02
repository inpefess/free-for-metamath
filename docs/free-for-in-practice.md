# How practical is _free for_ in Metamath?

[The Metamath manual](https://us.metamath.org/#book) says the
following about "more typical textbook systems" (where _free for_ is
defined in the meta-language):

> We could also define axioms for such systems directly, although the
> recursive definitions of free variable and proper substitution
> would be messy and awkward to work with.

The code in this projects suggests that the system does not become
substantially more "awkward to work with" than one without the _free
for_ concept. Proofs in the Metamath language include subproofs of
syntactic correctness: before proving that some formula is deducible
in a given formal system, one must prove that the formula belongs to
the system's language. Rules defining a formal language are expressed
as `$a` statements in the Metamath language, in the same way as the
logical axioms are. In contrast to their logical counterparts, they
are applied automatically in the background, so the user does not
normally see them. Moreover, their usage is not typically shown in
standard proof representations (HTML or TeX), but it still is present
(and necessarily verified) in Metamath code.

When adding a recursive definition of a meta-predicate `not-free`,
the situation changes on the surface: the user has to prove that some
variable is not free by applying the recursive definition of freedom,
and these (admittedly tedious) proofs then appear in the HTML and TeX
representations since they do not belong to grammar rules proper.
However, the `improve` command of `metamath-exe` can find proofs of
variable non-freedom automatically, and what belongs to HTML
representation is an implementation detail of a particular proof
assistant, not an intrinsic property of the Metamath language. With a
proof assistant generating non-freedom proofs automatically and not
showing them to the user by default, it would be no more "messy" than
what happens now with well-formedness proofs.
