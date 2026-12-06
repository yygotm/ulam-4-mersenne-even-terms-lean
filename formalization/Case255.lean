import General
namespace Ulam.Case255

def cfg : Config := ⟨255, 257, 512, 130303, 262144, 20⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 171 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 63 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 255 n ↔ n=4 ∨ n=514 ∨ n=1024 ∨ n=260606 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 255 n ↔ n=4 ∨ n=514 ∨ n=1024)) := by
  intro three
  have present := (even_terms 260606 (by decide)).mpr (by decide)
  have impossible := (three 260606 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case255
