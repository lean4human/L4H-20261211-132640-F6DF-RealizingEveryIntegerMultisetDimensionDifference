import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℤ, ∃ (n : ℕ) (G : SimpleGraph (Fin n)),
    let vertexResolves (landmarks : Finset (Fin n)) : Prop :=
      Function.Injective (fun v : Fin n => landmarks.val.map (fun s => G.dist v s))
    let edgeProfile (landmarks : Finset (Fin n)) (a b : Fin n) : Multiset ℕ :=
      landmarks.val.map (fun s => min (G.dist s a) (G.dist s b))
    let edgeResolves (landmarks : Finset (Fin n)) : Prop :=
      ∀ a b c d : Fin n, G.Adj a b → G.Adj c d →
        edgeProfile landmarks a b = edgeProfile landmarks c d →
        (a = c ∧ b = d) ∨ (a = d ∧ b = c)
    let isMinimumBasis (resolves : Finset (Fin n) → Prop) (basis : Finset (Fin n)) : Prop :=
      resolves basis ∧ ∀ other : Finset (Fin n), resolves other → basis.card ≤ other.card
    G.Connected ∧
      ∃ vertexBasis edgeBasis : Finset (Fin n),
        isMinimumBasis vertexResolves vertexBasis ∧
        isMinimumBasis edgeResolves edgeBasis ∧
        (vertexBasis.card : ℤ) - (edgeBasis.card : ℤ) = k
