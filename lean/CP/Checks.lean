/-
  Checks on the RC5 transcription: theorems proved from `Axioms S`.

  They show that the axioms can be used to derive the expected statements and
  that the contradiction of RC4 is blocked.  They do not prove that the axioms
  are consistent; that needs a model (Proposition 6.1).
-/
import CP.Axioms

namespace CP
universe u
variable {S : Sig.{u}} (A : Axioms S)
include A

theorem inter_idem (M : S.Man) (X : S.Sub M) : S.inter X X = X :=
  A.fig_antisymm _ _ _ ((A.fig_inter M X X _).1 (A.fig_refl _ _)).1
    ((A.fig_inter M X X X).2 ⟨A.fig_refl _ _, A.fig_refl _ _⟩)

theorem inter_empty (M : S.Man) (X : S.Sub M) : S.inter X (S.empty M) = S.empty M :=
  A.fig_antisymm _ _ _ ((A.fig_inter M X _ _).1 (A.fig_refl _ _)).2 (A.fig_empty _ _)

/-- `∂B³ ≠ ∅` -/
theorem bdry_B3_ne : S.bdry S.B3 ≠ S.empty S.B3 := by
  intro h
  have h1 := A.comp_iso _ _ A.I2_std.2.2.1
  have h2 : (S.components S.S2).length = 1 := A.std_connected.2.2.2.2.1
  rw [h, A.comp_empty, h2] at h1
  simp at h1

/-- The contradiction of RC4 used `X = Y = ∂B³` in IV1; in RC5 this is not allowed,
    since `∂B³` is not a proper subobject of `B³`. -/
theorem bdry_not_properPos : ¬ S.properPos (S.bdry S.B3) := by
  intro h
  have h' := h.2.1
  unfold Sig.proper Sig.bdryOf at h'
  rw [inter_idem A, A.I2_bdry_bdry, A.fig_push_empty] at h'
  exact bdry_B3_ne A h'

/-- closed surfaces in `S³` are proper subobjects of positive codimension -/
theorem closed_properPos (F : S.Sub S.S3) (hs : S.isSub F)
    (hF : S.isSurface (S.carrier F)) (hc : S.bdry (S.carrier F) = S.empty _) :
    S.properPos F := by
  have hb : S.bdry S.S3 = S.empty _ := A.I2_std.2.2.2.2.2
  have h3 : S.dim S.S3 = 3 := A.I1_std_dim.2.2.2.2.2.2
  have h2 : S.dim (S.carrier F) = 2 := hF
  refine ⟨hs, ?_, Or.inr (by omega)⟩
  unfold Sig.proper Sig.bdryOf
  rw [hb, hc, inter_empty A, A.fig_push_empty]

/-- IV1 still applies where it is meant to: any two closed surfaces in `S³`
    can be made transverse. -/
theorem closed_surfaces_transverse (F G : S.Sub S.S3) (sF : S.isSub F) (sG : S.isSub G)
    (hF : S.isSurface (S.carrier F)) (hG : S.isSurface (S.carrier G))
    (cF : S.bdry (S.carrier F) = S.empty _) (cG : S.bdry (S.carrier G) = S.empty _) :
    ∃ F' : S.Sub S.S3, S.isotopic F F' ∧ S.transverse F' G := by
  have hd : S.dim (S.carrier (S.whole S.S3)) = S.dim S.S3 :=
    A.I2_iso_dim _ _ (A.sub_whole S.S3).2
  have ho : S.disjoint (S.inter F G) (S.outside (S.whole S.S3)) := by
    unfold Sig.disjoint Sig.outside
    rw [(A.fig_clDiff _ _ _).2 (A.fig_refl _ _), inter_empty A]
  obtain ⟨F', h1, h2⟩ := A.IV1_move S.S3 F G (S.whole _)
    (closed_properPos A F sF hF cF) (closed_properPos A G sG hG cG)
    (A.sub_whole _).1 hd ho
  exact ⟨F', (A.II3_in_whole _ _ _).1 h1, h2⟩

/-- II3, last sentence: cutting along isotopic surfaces gives isomorphic manifolds. -/
theorem cut_isotopic (M : S.Man) (X Y : S.Sub M) (h2 : S.twoSided X) (hp : S.proper X)
    (hc : S.codim1 X) (h : S.isotopic X Y) : S.Isom (S.cut M X) (S.cut M Y) := by
  obtain ⟨f, hf⟩ := A.II3_pair M X Y h
  obtain ⟨g, _⟩ := A.II1_natural M M X Y f h2 hp hc hf
  exact ⟨g⟩

/-- `χ(B³) = χ(D²) = χ(I)` -/
theorem chi_ball : S.chi S.B3 = S.chi S.D2 ∧ S.chi S.D2 = S.chi S.I := by
  have hI : S.dim S.I = 1 := A.I1_std_dim.2.1
  have hD : S.dim S.D2 = 2 := A.I1_std_dim.2.2.2.1
  exact ⟨(A.II4_iso _ _ A.I3_B3).trans (A.II4_prod _ (by omega)),
    (A.II4_iso _ _ A.I3_D2).trans (A.II4_prod _ (by omega))⟩

/-- `χ(S³) = 2 χ(B³) − χ(S²)`, from VI1 and the additivity of II4 -/
theorem chi_S3 : S.chi S.S3 = 2 * S.chi S.B3 - S.chi S.S2 := by
  have d3 : S.dim S.B3 = 3 := A.I1_std_dim.2.2.2.2.2.1
  have hp : S.bdryPiece (S.bdry S.B3) :=
    ⟨A.sub_bdry _, A.fig_refl _ _, Or.inr (A.I2_dim _ (by omega) (bdry_B3_ne A))⟩
  let φ := S.idIso (S.carrier (S.bdry S.B3))
  have h1 := A.II4_iso _ _ (A.VI1_sphere φ)
  have h2 := A.II4_glue S.B3 S.B3 _ _ φ rfl hp hp
  have h3 := A.II4_iso _ _ A.I2_std.2.2.1
  omega

end CP

#print axioms CP.bdry_not_properPos
#print axioms CP.closed_surfaces_transverse
#print axioms CP.cut_isotopic
#print axioms CP.chi_S3
