/-
Copyright (c) 2026 Ludwig Monnerjahn, Paul Robaschik. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ludwig Monnerjahn, Paul Robaschik
-/
module

prelude
public import Mathlib.Combinatorics.SimpleGraph.Finite
import TJoins.Basic

/-! ... -/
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
  hJ : Prop :=  J ⊆ G.edgeFinset
  hT : Prop := T ⊆ V
  Join : Prop := ∀ v : V, (δ_J G J v).card % 2  = 1 ↔ ↑v ∈ T

end TJoins
