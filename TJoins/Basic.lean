/-
Copyright (c) 2026 Ludwig Monnerjahn, Paul Robaschik. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ludwig Monnerjahn, Paul Robaschik
-/
module

prelude
public import Mathlib.Combinatorics.Graph.Basic

/-!
# T-joins in graphs

This file introduces two notions of T-joins in graphs:

* `TJoinPath`: a system of edge-disjoint paths whose
  endpoints partition `T` into two-element sets.
* `TJoinOddDegree`: an edge set whose vertices of odd
  degree are precisely the vertices in `T`.

These notions are 'equivalent' for finite graphs but may
differ for infinite graphs.

## References

* Attila Joó, *T-joins in infinite graphs as edge-disjoint
  system of paths matching the vertices in T*.
  https://arxiv.org/abs/1704.07111
-/
@[expose] public section
set_option linter.missingDocs true -- keep it documented
namespace TJoins

open Graph

variable {V E : Type*} (G : Graph V E)  -- [DecidableEq V] [DecidableEq E]

-- structure TJoinPath (T : Set V) where
--   path : Prop :=  sorry
--   partion : Prop := sorry


/-- An edge set `J ⊆ E(G)` is a `T`-join of a finite graph `G` if a vertex has odd degree
with respect to `J` if and only if it belongs to `T`. -/
def TJoinOddDegree (T : Set V) (J : Set E) : Prop := sorry
  --∀ v ∈ V, (G.degree v J) % 2 = 1 ↔ v ∈ T
end TJoins
