import General
namespace Ulam.Case31

def cfg : Config := ⟨31, 33, 64, 1951, 0, 14⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 38 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 42 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 31 n ↔ n=4 ∨ n=66 ∨ n=128 ∨ n=3902 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 31 n ↔ n=4 ∨ n=66 ∨ n=128)) := by
  intro three
  have present := (even_terms 3902 (by decide)).mpr (by decide)
  have impossible := (three 3902 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case31
