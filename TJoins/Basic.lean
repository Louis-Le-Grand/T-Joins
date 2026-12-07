import Mathlib.Combinatorics.Graph.Basic

namespace TJoins

open Graph

variable {V E : Type*} (G : Graph V E) -- [DecidableEq V] [DecidableEq E]

structure TJoinPath (T : Set V) where
  path: sorry
  partion: sorry


def TJoinOddDegree (T : Set V) (J : Set E): Prop := sorry
   -- ∀ v ∈ V, (G.degree v J) % 2 = 1 ↔ v ∈ T
