import Ulam415
import Case15

namespace ReleaseComparison

-- Both membership scans satisfy the same rule at every natural number.
theorem same_membership (n : Nat) : Ulam.U 15 n ↔ U415.U n := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    have pairs (a : Nat) : Ulam.Rep 15 n a ↔ U415.Rep n a := by
      unfold Ulam.Rep U415.Rep
      constructor <;> rintro ⟨hp, hlt, h₁, h₂⟩
      · exact ⟨hp, hlt, (ih a (by omega)).mp h₁, (ih (n-a) (by omega)).mp h₂⟩
      · exact ⟨hp, hlt, (ih a (by omega)).mpr h₁, (ih (n-a) (by omega)).mpr h₂⟩
    rw [Ulam.u_spec 15 n, U415.u_spec n]
    simp only [pairs]

-- Explicitly type-check the actual declarations from the two packages.
example : ∀ n, n % 2 = 0 → (U415.U n ↔ n=4 ∨ n=34 ∨ n=64 ∨ n=926) :=
  U415.even_terms
example : ∀ n, n % 2 = 0 → (Ulam.U 15 n ↔ n=4 ∨ n=34 ∨ n=64 ∨ n=926) :=
  Ulam.Case15.even_terms

theorem same_statement :
    (∀ n, n % 2 = 0 → (Ulam.U 15 n ↔ n=4 ∨ n=34 ∨ n=64 ∨ n=926)) ↔
    (∀ n, n % 2 = 0 → (U415.U n ↔ n=4 ∨ n=34 ∨ n=64 ∨ n=926)) := by
  simp only [same_membership]

#print axioms same_membership
#print axioms same_statement
end ReleaseComparison
