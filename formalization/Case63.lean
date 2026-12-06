import General
namespace Ulam.Case63

def cfg : Config := ⟨63, 65, 128, 7999, 8192, 16⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 81 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 53 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 63 n ↔ n=4 ∨ n=130 ∨ n=256 ∨ n=15998 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 63 n ↔ n=4 ∨ n=130 ∨ n=256)) := by
  intro three
  have present := (even_terms 15998 (by decide)).mpr (by decide)
  have impossible := (three 15998 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case63
