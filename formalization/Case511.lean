import General
namespace Ulam.Case511

def cfg : Config := ⟨511, 513, 1024, 522751, 0, 23⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 39 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 37 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 511 n ↔ n=4 ∨ n=1026 ∨ n=2048 ∨ n=1045502 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 511 n ↔ n=4 ∨ n=1026 ∨ n=2048)) := by
  intro three
  have present := (even_terms 1045502 (by decide)).mpr (by decide)
  have impossible := (three 1045502 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case511
