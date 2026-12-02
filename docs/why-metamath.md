# Why Metamath

Lifelong learners of logic may wish to employ a computer system to
verify exercises in yet another logic they study. Popular interactive
theorem provers such as [Mizar](https://mizar.uwb.edu.pl/),
[Isabelle](https://isabelle.in.tum.de/),
[Roque](https://rocq-prover.org/) or [Lean](https://lean-lang.org/) -
where one can define complex concepts and formalise (in principle)
all mathematics starting from foundations - may appear excessive for
such a task. Furthermore, these systems are typically not designed to
easily accommodate changes to the underlying logic. An ideal system
would be one:

* where one can specify Hilbert-style axioms and deduction rules
  similar to those found in logic textbooks
* that can check a simple proof for an exercise written down (and not
  necessarily find the proof automatically)
* that is not attached to any particular foundations (so one can
  write down Peano axioms instead of building integers from sets)
* that is logic-agnostic and capable of expressing not only classical
  and intuitionistic logics, but also first degree entailment, logic
  of paradox or other so-called philosophical logics

Metamath sounds like a match. In fact, its creator, Norman D. Megill,
used it for his study of [quantum
logic](https://us.metamath.org/qleuni/mmql.html).
