/-
Copyright (c) 2026 Ludwig Monnerjahn, Paul Robaschik. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ludwig Monnerjahn, Paul Robaschik
-/
module

prelude
public import Mathlib.Combinatorics.SimpleGraph.Finite
import TJoins.Basic

/-!
# T-joins in graphs
This file introduces a notion of T-joins in finite simple graphs:

* `TJoinOddDegreeFinite`: an edge set whose vertices of odd
  degree are precisely the vertices in `T`.

## References
* B. Korte and J. Vygen, *Combinatorial Optimization: Theory and Algorithms*,
  6th ed. Berlin, Heidelberg, Germany: Springer, 2018.
-/
@[expose] public section
set_option linter.missingDocs true -- keep it documented


namespace TJoins

variable {X : Type*} [DecidableEq X]
  {V : Finset X} (G : SimpleGraph V) [Fintype ↑G.edgeSet] [Fintype V]
  (T : Finset X) (J : Finset (Sym2 ↥V))

/-- The finset of edges in `J` incident to the vertex `v`. -/
noncomputable abbrev δ_J (v : V) :=
  (@G.incidenceFinset _ v (Fintype.ofFinite (G.incidenceSet v))) ∩ J

--//TODO Figure out if we want [DecidableEq X] or use classical instead
/-- An edge set `J ⊆ E(G)` is a `T`-join of a finite graph `G` if a vertex has odd degree
with respect to `J` if and only if it belongs to `T`. -/
structure TJoinOddDegreeFinite where
  /-- `J` is a subset of `E(G)` -/
  hJ : Prop :=  J ⊆ G.edgeFinset
  /-- `T` is a subset of `V(G)` -/
  hT : Prop := T ⊆ V
  /-- `δ_J G J v` odd if `v ∈ T` -/
  Join : Prop := ∀ v : V, (δ_J G J v).card % 2  = 1 ↔ ↑v ∈ T

end TJoins
