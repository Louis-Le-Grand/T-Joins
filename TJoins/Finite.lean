/-
Copyright (c) 2026 Ludwig Monnerjahn, Paul Robaschik. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ludwig Monnerjahn, Paul Robaschik
-/
module

prelude
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Coloring.EdgeLabeling
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Graph.Connected.EdgeCut
public import Mathlib.Combinatorics.Graph.Simple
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

variable {X : Type*}
  {V : Finset X} (G : SimpleGraph V) -- [Fintype ↑G.edgeSet] [Fintype V]
  (T : Finset X) (J : Finset (Sym2 ↥V)) (h : T ⊆ V)

/-- The finset of edges in `J` incident to the vertex `v`. -/
noncomputable abbrev δ_J (v : V) [DecidableEq X] :=
  (@G.incidenceFinset _ v (Fintype.ofFinite (G.incidenceSet v))) ∩ J

--//TODO Figure out if we want [DecidableEq X] or use classical instead
/-- An edge set `J ⊆ E(G)` is a `T`-join of a finite graph `G` if a vertex has odd degree
with respect to `J` if and only if it belongs to `T`. -/
structure TJoinOddDegreeFinite [DecidableEq X] where
  /-- `J` is a subset of `E(G)` -/
  JEdgeSet : Prop :=  J ⊆ @G.edgeFinset _ (Fintype.ofFinite G.edgeSet)
  /-- `T` is a subset of `V(G)` -/
  TVertexSet : Prop := T ⊆ V
  /-- `δ_J G J v` odd if `v ∈ T` -/
  Join : Prop := ∀ v : V, (δ_J G J v).card % 2  = 1 ↔ ↑v ∈ T

/-- A `T`-join is an edge set whose odd-degree vertices
are precisely the vertices in `T`. -/
def IsTJoin (T : Finset X) (J : Finset (Sym2 ↥V)) : Prop := sorry
 --↑J ⊆ G.edgeFinset ∧

lemma Existence (h : G.Connected) :
  (∃ J : Finset (Sym2 ↥V), IsTJoin T J ) ↔ T.card % 2 = 0 := sorry

open scoped Classical in
lemma ExistenceComponent :
  (∃ J : Finset (Sym2 ↥V), IsTJoin T J) ↔ ∀ C : G.ConnectedComponent,
  (T.filter fun x => ∃ v ∈ C.supp, (v : X) = x).card % 2 = 0 := sorry

lemma SymmDiff (T' : Finset X) (h' : T' ⊆ V) (J J' : Finset (Sym2 ↥V))
  (hJ : IsTJoin T J) (hJ' : IsTJoin T' J') [DecidableEq X] :
  IsTJoin (symmDiff T T') (symmDiff J J') := sorry

open scoped Classical in
lemma XCut (h : IsTJoin T J) (A : Finset X) (hA : A ⊆ V) : (A ∩ T).card % 2 =
  (J.filter fun e => e ∈ (Graph.ofSimpleGraph G).edgeCut {v : ↥V | v.val ∈ A}).card % 2 := sorry

variable (w : G.EdgeLabeling ℝ)



end TJoins
