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
  (T : Finset X) (J : Finset (Sym2 ↥V)) (h : T ⊆ V) [DecidableEq X]

/-- The finset of edges in `J` incident to the vertex `v`. -/
noncomputable abbrev δ_J (v : V) :=
  (@G.incidenceFinset _ v (Fintype.ofFinite (G.incidenceSet v))) ∩ J

--//TODO Figure out if we want [DecidableEq X] or use classical instead
/-- An edge set `J ⊆ E(G)` is a `T`-join of a finite graph `G` if a vertex has odd degree
with respect to `J` if and only if it belongs to `T`. -/
structure TJoinOddDegreeFinite where
  /-- `J` is a subset of `E(G)` -/
  JEdgeSet : J ⊆ @G.edgeFinset _ (Fintype.ofFinite G.edgeSet)
  /-- `T` is a subset of `V(G)` -/
  TVertexSet :  T ⊆ V
  /-- `δ_J G J v` odd if `v ∈ T` -/
  Join : ∀ v : V, (δ_J G J v).card % 2  = 1 ↔ ↑v ∈ T

lemma Existence (h : G.Connected) :
  (∃ J : Finset (Sym2 ↥V), TJoinOddDegreeFinite G T J ) ↔ T.card % 2 = 0 := sorry

open Classical in
lemma ExistenceComponent :
  (∃ J : Finset (Sym2 ↥V), TJoinOddDegreeFinite G T J) ↔ ∀ C : G.ConnectedComponent,
  (T.filter fun x => ∃ v ∈ C.supp, (v : X) = x).card % 2 = 0 := sorry

lemma SymmDiff (T' : Finset X) (h' : T' ⊆ V) (J J' : Finset (Sym2 ↥V))
  (hJ : TJoinOddDegreeFinite G T J) (hJ' : TJoinOddDegreeFinite G T' J') :
  TJoinOddDegreeFinite G (symmDiff T T') (symmDiff J J') := sorry

open Classical in
lemma XCut (h : TJoinOddDegreeFinite G T J) (A : Finset X) (hA : A ⊆ V) : (A ∩ T).card % 2 =
  (J.filter fun e => e ∈ (Graph.ofSimpleGraph G).edgeCut {v : ↥V | v.val ∈ A}).card % 2 := sorry

variable (w : (Sym2 ↥V) → ℝ)

/--
A minimum `T`-Join `J` is a Join such that every other `T`-Join has equal or greater weight,
i.e. Σ e ∈ J, w e ≤ Σ e ∈ J', w e  ∀ J' T-Join

The weight Function `w`is defined on the Set of all possible Edges.
-/
structure MinWeightTJoin : Prop extends TJoinOddDegreeFinite G T J where
  /-- Weight is minimal -/
  MinWeight : ∀ J' : Finset (Sym2 ↥V), TJoinOddDegreeFinite G T J' → ∑ e ∈ J', w e ≥ ∑ e ∈ J, w e

/-- A set of all Circuits of a graph `G` -/
def SetOfCircuit (G : SimpleGraph V) : (Finset  (Finset (Sym2 ↥V))) := sorry
  --SimpleGraph.Walk.IsCycle

lemma TJoinCircuitWeight : MinWeightTJoin G T J w ↔
  ∀ C ∈ SetOfCircuit G, ∑ e ∈ J ∩ C, w e ≤ ∑ e ∈ J \ C, w e := by sorry

lemma MinTJoinComposition : True := sorry

lemma MinTJoinReduction : True := sorry

end TJoins
