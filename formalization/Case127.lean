import General
namespace Ulam.Case127

def cfg : Config := ⟨127, 129, 256, 32383, 32768, 18⟩

-- The three closed computations on which this instance depends.
theorem base_checked : baseOK cfg = true := by native_decide
theorem left_checked : blockOK cfg cfg.s 91 = true := by native_decide
theorem right_checked : blockOK cfg (cfg.s+cfg.length) 63 = true := by native_decide

theorem even_terms (n : Nat) (hn : n%2=0) :
    U 127 n ↔ n=4 ∨ n=258 ∨ n=512 ∨ n=64766 := by
  have valid : Valid cfg := by constructor <;> decide
  simpa [cfg, Config.evens] using
    even_terms_of cfg valid base_checked left_checked right_checked n hn

theorem not_three :
    ¬ (∀ n, n%2=0 → (U 127 n ↔ n=4 ∨ n=258 ∨ n=512)) := by
  intro three
  have present := (even_terms 64766 (by decide)).mpr (by decide)
  have impossible := (three 64766 (by decide)).mp present
  omega

#print axioms even_terms
end Ulam.Case127
