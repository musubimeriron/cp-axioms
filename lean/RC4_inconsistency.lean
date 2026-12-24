/-
  RC4 is inconsistent when read literally (found on 2026-12-24; see CP_RC5_audit.md).

  To check: append this file to the RC4 version of `lean/CP/Axioms.lean`
  (commit 022e78a of the repository) and run `lean` (4.15.0) on the result.
  It does not type-check against the RC5 version: that is the point.
-/

namespace CP

/-- RC4, read literally, is inconsistent: put X = Y = ∂B³ in IV1.
    The only extra hypothesis is `X ∩ X = X`. -/
theorem RC4_inconsistent {S : Sig.{u}} (A : Axioms S)
    (idem : ∀ (M : S.Man) (X : S.Sub M), S.inter X X = X) : False := by
  obtain ⟨N, hN⟩ := A.III1_exists S.B3 (S.inter (S.bdry S.B3) (S.bdry S.B3))
  obtain ⟨X', hiso, htr⟩ := A.IV1_move S.B3 (S.bdry S.B3) (S.bdry S.B3) N hN
  obtain ⟨h, hX, _⟩ := A.II3_support _ _ _ _ hiso
  have e : X' = S.bdry S.B3 := by rw [← hX]; exact (A.I2_iso _ _ h).1
  subst e
  have d3 : S.dim S.B3 = 3 := A.I1_std_dim.2.2.2.2.2.1
  have db := A.I2_dim S.B3 (by omega)
  have t := A.IV1_dim _ _ _ htr (by omega)
  rw [idem] at t
  omega

#print axioms RC4_inconsistent

end CP
