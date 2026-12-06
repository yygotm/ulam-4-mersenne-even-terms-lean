import General
namespace Ulam.Case15

def cfg : Config := ⟨15, 17, 32, 463, 0, 12⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 101 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 57 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 15 n ↔ n=4 ∨ n=34 ∨ n=64 ∨ n=926 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 15 n ↔ n=4 ∨ n=34 ∨ n=64)) := by
  intro three
  have present := (even_terms 926 (by decide)).mpr (by decide)
  have impossible := (three 926 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case15
