import Mathlib

-- SPDX-License-Identifier: Apache-2.0
-- The chromatic cardinal definition follows Plasma AI, plasma-ai/erdos-111,
-- Challenge.lean at a65c9f85709061da48af73dd3d4d1ed93c79d2aa.

open scoped Cardinal

universe u

/-- The least cardinality of a color type that admits a proper vertex coloring. -/
noncomputable def erdos111ChromaticCardinal {V : Type u} (G : SimpleGraph V) :
    Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ α : Type u, Cardinal.mk α = κ ∧ Nonempty (G.Coloring α)}

/-- For each positive exponent slack, one graph works for every positive finite size. -/
def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ (V : Type u) (G : SimpleGraph V),
      erdos111ChromaticCardinal G = ℵ₁ ∧
      ∀ (m : ℕ), 0 < m →
        ∀ H : G.Subgraph, H.verts.Finite → H.verts.ncard = m →
          ∃ D ⊆ H.edgeSet, D.Finite ∧
            (D.ncard : ℝ) < (m : ℝ) ^ (1 + ε) ∧
            (H.deleteEdges D).coe.IsBipartite
