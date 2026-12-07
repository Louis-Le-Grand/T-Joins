/-
Copyright (c) 2026 Ludwig Monnerjahn, Paul Robaschik. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Ludwig Monnerjahn, Paul Robaschik
-/
module

prelude
public import Mathlib.Combinatorics.Graph.Basic

/-! ... -/
@[expose] public section
set_option linter.missingDocs true -- keep it documented
namespace TJoins

open Graph

variable {V E : Type*} (G : Graph V E)  -- [DecidableEq V] [DecidableEq E]

structure TJoinPath (T : Set V) where
  path : Prop :=  sorry
  partion : Prop := sorry

def TJoinOddDegree (T : Set V) (J : Set E) : Prop := sorry
  --∀ v ∈ V, (G.degree v J) % 2 = 1 ↔ v ∈ T
end TJoins
