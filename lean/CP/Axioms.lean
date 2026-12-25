/-
  CP: Cut-and-Paste Axioms for 3-Manifold Topology
  Canonical Text, Version 1.0 — Release Candidate 6 (December 25, 2026)

  A Lean 4 transcription of the statements of the 23 axioms of CP₀
  (statements only; no proofs).

  Status: DRAFT.  Type-checked with Lean 4.15.0 (core only, no Mathlib):
  `lean CP/Axioms.lean` reports no errors.  Type-checking shows that the
  statements are well-formed; it does not show that they say what RC1 means,
  nor that the axioms are consistent.

  Design.
  * `Sig` is the signature: the primitive notions of §1.2, together with the
    operations that RC1 uses without listing them (marked `-- [not in §1.2]`).
  * `Sig` namespace: derived notions used in the axioms (connected, proper,
    two-sided, disk, ball, Möbius band, orientable, …).
  * `Axioms S` is a structure of propositions, one field (or a few) per axiom.
    A model of CP₀ is a pair `(S, h : Axioms S)`.
  * Places that the audit of RC1 (`CP_Lean_audit_rc1.md`) marked `[A##]` keep
    their marks; most are resolved by RC2.  Remaining deviations from RC2 are
    marked `[RC2-dev]`:
    - the points of I and their order are kept primitive (`IPt`, `lt`, `seg`);
      RC2 defines them by cutting (D3.0), which needs the components of a cut
      as subobjects;
    - D3.17 (orientations) and the theorems T4.33–T4.36 are not transcribed.
  * RC5 (audit `CP_RC5_audit.md`): the RC4 transcription was inconsistent
    (`lean/RC4_inconsistency.lean`).  `Sub M` is now read as the figures of M
    (§1.3), `isSub` singles out the subobjects; IV1 moves proper subobjects of
    positive codimension only; II1 naturality may exchange the two copies of F;
    one-sided surfaces are connected; the corner model of IV2(a) is corrected;
    VI2 needs C ⊂ int M and D₁ ⊂ int F.  Errors of the transcription alone:
    dimensions of empty subobjects, gluing along regions that are not boundary
    pieces, two-sidedness without the middle level, III2 collars of curves,
    slabs reaching the poles, critical pieces without their reflections.
  * RC4: II1 has the converse for subobjects of `M｜F` (`II1_converse`); "fixing
    pointwise" is defined (`fixes`) and used in `IV1_move_rel`.
  * RC3 (audit `CP_RC3_audit.md`): VII2 for S³ now has closed surfaces and
    closed curves as admissible families (RC2's "surfaces and arcs" was false
    in the PL model); III2 for one-sided surfaces concerns the frontier
    cl(∂N(F) − ∂M); III2 gains models in dimensions one and two; IV1 counts
    dimensions in the ambient manifold; V2 states the realized triples; VI4
    states its relative version; I3 states that `prodIso f` carries G × J to
    f(G) × J.  Deviations from RC3 are marked `[RC3-dev]`:
    - VII3 is transcribed only for sphere levels, in the global form of the
      standard saddle (equivalent there to the local model of RC3 by T4.37);
      the local saddle and the sweepouts of Bₜ and F₀ × I are not transcribed.

  © 2026 Makoto Ozawa.  CC BY 4.0.
-/

namespace CP

universe u

/-! ## Signature (§1.2) -/

structure Sig where
  /-- manifolds of dimension 0–3 (§1.2) -/
  Man : Type u
  dim : Man → Nat
  /-- isomorphisms, as data (they are glued along in II2) -/
  Iso : Man → Man → Type u
  idIso : (M : Man) → Iso M M
  /-- `comp f g` is "first f, then g" -/
  comp : {M N P : Man} → Iso M N → Iso N P → Iso M P
  inv : {M N : Man} → Iso M N → Iso N M
  /-- figures of `M` (§1.3); a subobject `X ⊑ M` is a figure with `isSub X` -/
  Sub : Man → Type u
  /-- the figure is a subobject, i.e. a manifold (RC5) -/
  isSub : {M : Man} → Sub M → Prop
  /-- the manifold underlying a subobject (no meaning for other figures) -/
  carrier : {M : Man} → Sub M → Man
  -- Boolean-type operations on subobjects          -- [not in §1.2] [A01]
  whole : (M : Man) → Sub M
  empty : (M : Man) → Sub M
  le : {M : Man} → Sub M → Sub M → Prop
  inter : {M : Man} → Sub M → Sub M → Sub M
  union : {M : Man} → Sub M → Sub M → Sub M
  /-- `clDiff X Y = cl(X − Y)` -/
  clDiff : {M : Man} → Sub M → Sub M → Sub M
  /-- a subobject of a subobject is a subobject -/  -- [not in §1.2] [A01]
  push : {M : Man} → (A : Sub M) → Sub (carrier A) → Sub M
  /-- the trace `X ∩ A` of `X ⊑ M` on `A ⊑ M`, as a subobject of `A` -/
  res : {M : Man} → (A : Sub M) → Sub M → Sub (carrier A)
  /-- image of a subobject under an isomorphism -/
  mapSub : {M N : Man} → Iso M N → Sub M → Sub N
  /-- restriction of an isomorphism to a subobject and its image -/
  restrict : {M N : Man} → (f : Iso M N) → (A : Sub M) → (B : Sub N) →
    mapSub f A = B → Iso (carrier A) (carrier B)
  /-- boundary `∂M` as a subobject of `M` (I2) -/
  bdry : (M : Man) → Sub M
  /-- disjoint union `⊔` and the empty manifold `∅` -/  -- [not in §1.2] [A01]
  dunion : Man → Man → Man
  emptyMan : Man
  dinl : {M N : Man} → Sub M → Sub (dunion M N)
  dinr : {M N : Man} → Sub N → Sub (dunion M N)
  /-- the components, as a finite list (I1: finitely many) -/
  components : Man → List Man
  /-- standard objects (I1–I3, VI1, VII1) -/
  pt : Man
  I : Man
  S1 : Man
  D2 : Man
  S2 : Man
  B3 : Man
  S3 : Man
  /-- points of `I`, with their order -/            -- [A02]
  IPt : Type u
  ptSub : IPt → Sub I
  i0 : IPt
  i1 : IPt
  /-- the interior point `m` fixed by `τ` (I1) -/
  mid : IPt
  lt : IPt → IPt → Prop
  /-- the subinterval `[a, b]` of `I` -/             -- [A02]
  seg : IPt → IPt → Sub I
  /-- the involution `τ` of I1, as an isomorphism -/
  tau : Iso I I
  /-- the centre `0` of `D²` (III3) -/              -- [A14]
  c0 : Sub D2
  /-- product with the interval (I3) -/
  prod : Man → Man
  level : (X : Man) → IPt → Sub (prod X)
  levelIso : (X : Man) → (t : IPt) → Iso (carrier (level X t)) X
  /-- `X′ × I ⊑ X × I` for `X′ ⊑ X` -/
  prodSub : {X : Man} → Sub X → Sub (prod X)
  prodSubIso : {X : Man} → (A : Sub X) → Iso (carrier (prodSub A)) (prod (carrier A))
  /-- `X × J ⊑ X × I` for a subinterval `J` -/
  prodSeg : (X : Man) → Sub I → Sub (prod X)
  /-- `f × id` -/
  prodIso : {X Y : Man} → Iso X Y → Iso (prod X) (prod Y)
  /-- `id × g` for `g : I → I`  (used by III3 `ρ = id × τ` and D3.14) -/
  prodTwist : (X : Man) → Iso I I → Iso (prod X) (prod X)  -- [not in §1.2] [A13]
  /-- cutting (II1): `M｜F`, the copies `F₊, F₋`, the identification `q` -/
  cut : (M : Man) → Sub M → Man
  cutPlus : (M : Man) → (F : Sub M) → Sub (cut M F)
  cutMinus : (M : Man) → (F : Sub M) → Sub (cut M F)
  cutId : (M : Man) → (F : Sub M) → Iso (carrier (cutPlus M F)) (carrier (cutMinus M F))
  /-- the subobject of `M｜F` induced by a subobject of `M` (II1, last sentence) -/
  cutInduced : (M : Man) → (F : Sub M) → Sub M → Sub (cut M F)   -- [A05]
  /-- gluing (II2): `M ∪φ N` and the images of subobjects of `M`, `N` -/
  glue : {M N : Man} → (A : Sub M) → (B : Sub N) → Iso (carrier A) (carrier B) → Man
  glueL : {M N : Man} → (A : Sub M) → (B : Sub N) → (φ : Iso (carrier A) (carrier B)) →
    Sub M → Sub (glue A B φ)
  glueR : {M N : Man} → (A : Sub M) → (B : Sub N) → (φ : Iso (carrier A) (carrier B)) →
    Sub N → Sub (glue A B φ)
  /-- self-gluing `M/φ` -/
  selfGlue : {M : Man} → (A B : Sub M) → Iso (carrier A) (carrier B) → Man
  selfGlueSub : {M : Man} → (A B : Sub M) → (φ : Iso (carrier A) (carrier B)) →
    Sub M → Sub (selfGlue A B φ)
  /-- isotopy `≃` (II3) and isotopy supported in `U` -/
  isotopic : {M : Man} → Sub M → Sub M → Prop
  isotopicIn : {M : Man} → Sub M → Sub M → Sub M → Prop  -- [A07]
  /-- Euler characteristic (II4) -/
  chi : Man → Int
  /-- `N` is a regular neighbourhood of `X` (III1) -/
  isRegNbhd : {M : Man} → Sub M → Sub M → Prop            -- [A09]
  /-- transversality (IV1) -/
  transverse : {M : Man} → Sub M → Sub M → Prop
  /-- `R` is a rounding of `X` along the corner curve `C` (IV2(a)) -/
  isRounding : {M : Man} → Sub M → Sub M → Sub M → Prop    -- [A12]
  /-- the standard sweepout of `S³` (VII1) -/
  poleS : Sub S3
  poleN : Sub S3
  sphere : IPt → Sub S3
  ballBelow : IPt → Sub S3
  ballAbove : IPt → Sub S3
  slab : IPt → IPt → Sub S3
  /-- the product structures `Φ[a, b] : P[a, b] → S² × [a, b]` (VII1, RC2) -/
  Phi : (a b : IPt) → Iso (carrier (slab a b)) (carrier (prodSeg S2 (seg a b)))

namespace Sig

variable (S : Sig.{u})

/-! ## Derived notions -/

def Isom (M N : S.Man) : Prop := Nonempty (S.Iso M N)

def connected (M : S.Man) : Prop := (S.components M).length = 1

/-- a point subobject -/
def IsPt {M : S.Man} (x : S.Sub M) : Prop :=
  S.dim (S.carrier x) = 0 ∧ S.connected (S.carrier x)

def disjoint {M : S.Man} (X Y : S.Sub M) : Prop := S.inter X Y = S.empty M

/-- `∂X` as a subobject of `M`, for `X ⊑ M` -/
def bdryOf {M : S.Man} (X : S.Sub M) : S.Sub M := S.push X (S.bdry (S.carrier X))

/-- `X` meets `∂M` exactly in `∂X` (§1.3) -/
def proper {M : S.Man} (X : S.Sub M) : Prop := S.inter X (S.bdry M) = S.bdryOf X

/-- a proper subobject of positive codimension (IV1, RC5) -/
def properPos {M : S.Man} (X : S.Sub M) : Prop :=
  S.isSub X ∧ S.proper X ∧ (X = S.empty M ∨ S.dim (S.carrier X) < S.dim M)

/-- II2: a compact (n−1)-submanifold of `∂M` along which `M` can be glued (RC5) -/
def bdryPiece {M : S.Man} (A : S.Sub M) : Prop :=
  S.isSub A ∧ S.le A (S.bdry M) ∧ (A = S.empty M ∨ S.dim (S.carrier A) + 1 = S.dim M)

def codim1 {M : S.Man} (X : S.Sub M) : Prop := S.dim (S.carrier X) + 1 = S.dim M

/-- `X ⊂ int N` (absolute version) -/
def inInterior {M : S.Man} (X N : S.Sub M) : Prop :=
  S.le X N ∧ S.disjoint X (S.bdryOf N)

def outside {M : S.Man} (U : S.Sub M) : S.Sub M := S.clDiff (S.whole M) U

def isBall (M : S.Man) : Prop := S.Isom M S.B3
def isDisk (M : S.Man) : Prop := S.Isom M S.D2
def isSphere (M : S.Man) : Prop := S.Isom M S.S2
def isArc (M : S.Man) : Prop := S.Isom M S.I
def isCircle (M : S.Man) : Prop := S.Isom M S.S1
def isAnnulus (M : S.Man) : Prop := S.Isom M (S.prod S.S1)
def isSurface (M : S.Man) : Prop := S.dim M = 2
def isCurve (M : S.Man) : Prop := S.dim M = 1

/-- number of boundary components -/
def nBdry (M : S.Man) : Nat := (S.components (S.carrier (S.bdry M))).length

/-- D3.8: a Möbius band is a connected surface with χ = 0 and one boundary component -/
def isMoebius (M : S.Man) : Prop :=
  S.isSurface M ∧ S.connected M ∧ S.chi M = 0 ∧ S.nBdry M = 1

/-- D3.8: a surface is orientable if it contains no Möbius band -/
def orientableSurface (F : S.Man) : Prop :=
  ∀ X : S.Sub F, ¬ S.isMoebius (S.carrier X)

/-- III2: `F ⊑ M` is two-sided if `(N(F), F) ≅ (F × I, F × {m})` with
    `N(F) ∩ ∂M = ∂F × I` (RC5: the pair, not only `N(F)`) -/             -- [A10]
def twoSided {M : S.Man} (F : S.Sub M) : Prop :=
  S.isSub F ∧
  ∃ N : S.Sub M, S.isRegNbhd F N ∧ ∃ f : S.Iso (S.carrier N) (S.prod (S.carrier F)),
    S.mapSub f (S.res N F) = S.level (S.carrier F) S.mid ∧
    S.mapSub f (S.res N (S.bdry M)) = S.prodSub (S.bdry (S.carrier F))

/-- the copy in `F₋` of a figure `p` of `F₊` under `q` (II1) -/
def qImage {M : S.Man} (F : S.Sub M) (p : S.Sub (S.cut M F)) : S.Sub (S.cut M F) :=
  S.push (S.cutMinus M F) (S.mapSub (S.cutId M F) (S.res (S.cutPlus M F) p))

/-- RC3: all components of a subobject are closed surfaces or circles
    (the admissible families of VII2 in S³; RC2's "surfaces and arcs" was
    false in the PL model: arcs in S³ have free endpoints) -/
def closedSurfacesAndCurves {M : S.Man} (F : S.Sub M) : Prop :=
  ∀ C ∈ S.components (S.carrier F),
    (S.isSurface C ∧ S.bdry C = S.empty C) ∨ S.isCircle C

/-- `t` lies in the closed interval `[a, b]` -/
def inSeg (a b t : S.IPt) : Prop := (S.lt a t ∨ a = t) ∧ (S.lt t b ∨ t = b)

/-- `t` is an interior point of `I`, i.e. `t ∈ (0, 1)` -/
def interiorPt (t : S.IPt) : Prop := S.lt S.i0 t ∧ S.lt t S.i1

/-- II3 (RC4): the isotopy `X ≃_U Y` fixes `Z` pointwise -/
def fixes {M : S.Man} (U X Y Z : S.Sub M) : Prop :=
  ∃ h : S.Iso M M, S.mapSub h X = Y ∧
    ∀ p : S.Sub M, S.IsPt p → (S.le p (S.outside U) ∨ S.le p Z) → S.mapSub h p = p

/-- D3.9: isotopy of isomorphisms `φ, φ′ : X → Y` -/
def isoIsotopic {X Y : S.Man} (φ φ' : S.Iso X Y) : Prop :=
  ∃ H : S.Iso (S.prod X) (S.prod X),
  ∃ h0 : S.mapSub H (S.level X S.i0) = S.level X S.i0,
  ∃ h1 : S.mapSub H (S.level X S.i1) = S.level X S.i1,
    S.comp (S.inv (S.levelIso X S.i0))
      (S.comp (S.restrict H _ _ h0) (S.levelIso X S.i0)) = S.idIso X ∧
    S.comp (S.inv (S.levelIso X S.i1))
      (S.comp (S.restrict H _ _ h1) (S.levelIso X S.i1)) = S.comp φ' (S.inv φ)
    -- `φ⁻¹ ∘ φ′` of RC1, written in the order of `comp`                  [A06]

/-- III3: `V(φ)`, the mapping torus of `φ : D² → D²` -/
def Vphi (φ : S.Iso S.D2 S.D2) : S.Man :=
  S.selfGlue (S.level S.D2 S.i1) (S.level S.D2 S.i0)
    (S.comp (S.levelIso S.D2 S.i1) (S.comp φ (S.inv (S.levelIso S.D2 S.i0))))

/-- III3: the core of `V(φ)`, the image of `{0} × I` -/
def core (φ : S.Iso S.D2 S.D2) : S.Sub (S.Vphi φ) :=
  S.selfGlueSub (S.level S.D2 S.i1) (S.level S.D2 S.i0)
    (S.comp (S.levelIso S.D2 S.i1) (S.comp φ (S.inv (S.levelIso S.D2 S.i0))))
    (S.prodSub S.c0)

/-- VII2 (RC2, strong reading): `F` is vertical on the slab `P[a, b]`:
    `Φ[a, b](F ∩ P[a, b]) = G × [a, b]` for some `G ⊑ S²` -/
def vertical (F : S.Sub S.S3) (a b : S.IPt) : Prop :=
  ∃ G : S.Sub S.S2,
    S.mapSub (S.Phi a b) (S.res (S.slab a b) F) =
      S.res (S.prodSeg S.S2 (S.seg a b)) (S.prodSub G)

/-- VII3: `E × [m, b]` and `E × {t}` inside `S² × I` -/
def box (E : S.Sub S.S2) (m b : S.IPt) : S.Sub (S.prod S.S2) :=
  S.inter (S.prodSub E) (S.prodSeg S.S2 (S.seg m b))
def slice (E : S.Sub S.S2) (t : S.IPt) : S.Sub (S.prod S.S2) :=
  S.inter (S.prodSub E) (S.level S.S2 t)

/-- VII3: the minimum model `∂(E × [m, b]) − E × {b}` -/
def minimumPiece (E : S.Sub S.S2) (m b : S.IPt) : S.Sub (S.prod S.S2) :=
  S.clDiff (S.bdryOf (S.box E m b)) (S.slice E b)

/-- VII3: the arc-minimum model `∂(J × [m, b]) − J × {b}` -/
def arcMinimumPiece (J : S.Sub S.S2) (m b : S.IPt) : S.Sub (S.prod S.S2) :=
  S.clDiff (S.bdryOf (S.box J m b)) (S.slice J b)

/-- VII3: the saddle model, via a rounding `R` of
    `(E₃ × [m, b]) ∪ ((E₁ ⊔ E₂) × [a, m])` -/
def isSaddlePiece (P : S.Sub (S.prod S.S2)) (E1 E2 E3 : S.Sub S.S2) (a m b : S.IPt) : Prop :=
  ∃ R C : S.Sub (S.prod S.S2),
    S.isRounding (S.union (S.box E3 m b) (S.box (S.union E1 E2) a m)) C R ∧  -- [A12]
    P = S.clDiff (S.bdryOf R)
          (S.union (S.union (S.slice E1 a) (S.slice E2 a)) (S.slice E3 b))

/-- VII3: `P` is a minimum, saddle or arc minimum on `[a, b]` with critical level `m`;
    the relation between `E₃` and the band is not recorded -/             -- [A20]
def isUprightPiece (P : S.Sub (S.prod S.S2)) (a m b : S.IPt) : Prop :=
  (∃ E : S.Sub S.S2, S.isDisk (S.carrier E) ∧ P = S.minimumPiece E m b) ∨
  (∃ E1 E2 E3 : S.Sub S.S2,
      S.isDisk (S.carrier E1) ∧ S.isDisk (S.carrier E2) ∧ S.isDisk (S.carrier E3) ∧
      S.disjoint E1 E2 ∧ S.isSaddlePiece P E1 E2 E3 a m b) ∨
  (∃ J : S.Sub S.S2, S.isArc (S.carrier J) ∧ P = S.arcMinimumPiece J m b)

/-- VII3: critical pieces are the upright pieces and their images under the
    reflection of `[a, b]` fixing `m` (RC5: the reflections are needed, a closed
    surface has maxima) -/
def isCriticalPiece (P : S.Sub (S.prod S.S2)) (a m b : S.IPt) : Prop :=
  S.isUprightPiece P a m b ∨
  ∃ (g : S.Iso S.I S.I) (P' : S.Sub (S.prod S.S2)),
    S.mapSub g (S.ptSub a) = S.ptSub b ∧ S.mapSub g (S.ptSub m) = S.ptSub m ∧
    S.mapSub g (S.ptSub b) = S.ptSub a ∧
    S.isUprightPiece P' a m b ∧ P = S.mapSub (S.prodTwist S.S2 g) P'

/-- VII2: general position of a family `F ⊑ S³` with respect to the sweepout -/
def genPos (F : S.Sub S.S3) : Prop :=
  S.disjoint F S.poleS ∧ S.disjoint F S.poleN ∧
  ∃ crit : List S.IPt,
    (∀ t ∈ crit, S.interiorPt t) ∧
    (∀ t, S.interiorPt t → t ∉ crit → S.transverse F (S.sphere t)) ∧
    (∀ a b, S.interiorPt a → S.interiorPt b → S.lt a b → (∀ t ∈ crit, ¬ S.inSeg a b t) → S.vertical F a b) ∧
    -- on an interval [a, b] containing exactly one critical value (RC2)
    (∀ m ∈ crit, ∃ a b, S.interiorPt a ∧ S.interiorPt b ∧ S.lt a m ∧ S.lt m b ∧
      (∀ t ∈ crit, S.inSeg a b t → t = m) ∧
      ∃ (G : S.Sub S.S2) (Q : S.Sub (S.prod S.S2)),
        S.isCriticalPiece Q a m b ∧ S.disjoint (S.prodSub G) Q ∧
        S.mapSub (S.Phi a b) (S.res (S.slab a b) F) =
          S.res (S.prodSeg S.S2 (S.seg a b)) (S.union (S.prodSub G) Q))

/-- VIII1 (RC2): a handle `H ≅ D² × I` with attaching region `B ⊑ ∂H` of index 1, 2 or 3,
    and the matching type of the region `A` it is glued to -/
def isHandle (H : S.Man) (B : S.Sub H) (A : S.Man) : Prop :=
  ∃ e : S.Iso H (S.prod S.D2),
    (S.mapSub e B = S.union (S.level S.D2 S.i0) (S.level S.D2 S.i1) ∧
      (S.components A).length = 2 ∧ ∀ C ∈ S.components A, S.isDisk C) ∨      -- 1-handle
    (S.mapSub e B = S.prodSub (S.bdry S.D2) ∧ S.isAnnulus A) ∨                  -- 2-handle
    (B = S.bdry H ∧ S.isSphere A)                                               -- 3-handle

/-- IV1 (RC2): the cube `B³ = (I × I) × I` and its standard subobjects -/
def cube : S.Man := S.prod (S.prod S.I)
/-- `(I × {m}) × I` -/
def vplane1 : S.Sub S.cube := S.prodSub (S.level S.I S.mid)
/-- `({m} × I) × I` -/
def vplane2 : S.Sub S.cube := S.prodSub (S.prodSub (S.ptSub S.mid))
/-- `(I × I) × {m}` -/
def hplane : S.Sub S.cube := S.level (S.prod S.I) S.mid
/-- `{(m, m)} × I` -/
def vline : S.Sub S.cube :=
  S.prodSub (S.inter (S.level S.I S.mid) (S.prodSub (S.ptSub S.mid)))
/-- the half-cube `(I × I) × [m, 1]` used at boundary points -/
def halfCube : S.Sub S.cube := S.prodSeg (S.prod S.I) (S.seg S.mid S.i1)

/-- IV1 (RC2): `(N, X ∩ N, Y ∩ N)` is isomorphic to the model `(Q, A, B)` -/
def modelAt {M : S.Man} (N X Y : S.Sub M) (Q : S.Man) (A B : S.Sub Q) : Prop :=
  ∃ e : S.Iso (S.carrier N) Q, S.mapSub e (S.res N X) = A ∧ S.mapSub e (S.res N Y) = B

/-- IV2(a) (RC5): the half-planes `({m} × [m, 1]) × I` and `([m, 1] × {m}) × I` -/
def halfPlane1 : S.Sub S.cube :=
  S.prodSub (S.inter (S.prodSub (S.ptSub S.mid)) (S.prodSeg S.I (S.seg S.mid S.i1)))
def halfPlane2 : S.Sub S.cube :=
  S.prodSub (S.inter (S.prodSub (S.seg S.mid S.i1)) (S.level S.I S.mid))

/-- IV2(a) (RC5): `P` and `Q` form a corner along the closed curve `C ⊂ int M`
    (proper arcs `C` are not transcribed) -/
def formsCorner {M : S.Man} (P Q C : S.Sub M) : Prop :=
  S.inter P Q = C ∧ S.le C (S.bdryOf P) ∧ S.le C (S.bdryOf Q) ∧ S.disjoint C (S.bdry M) ∧
  ∀ p : S.Sub M, S.IsPt p → S.le p C → ∃ N : S.Sub M, S.isRegNbhd p N ∧
    S.modelAt N P Q S.cube S.halfPlane1 S.halfPlane2

end Sig

/-- VIII1: manifolds built from finitely many balls by attaching handles -/
inductive HandleBuilt (S : Sig.{u}) : S.Man → Prop
  | ball (M : S.Man) : S.isBall M → HandleBuilt S M
  | dunion (M N : S.Man) : HandleBuilt S M → HandleBuilt S N → HandleBuilt S (S.dunion M N)
  | attach (M H : S.Man) (A : S.Sub M) (B : S.Sub H) (φ : S.Iso (S.carrier A) (S.carrier B)) :
      HandleBuilt S M → S.bdryPiece A → S.bdryPiece B → S.isHandle H B (S.carrier A) →
      HandleBuilt S (S.glue A B φ)
  | iso (M N : S.Man) : HandleBuilt S M → S.Isom M N → HandleBuilt S N

/-- VIII1 (RC2), relative version: `X` is built from `F × I`, whose level
    `F × {0}` is the tracked subobject `Fx ⊑ ∂X`, by adding balls and attaching
    handles to the rest of the boundary -/
inductive RelBuilt (S : Sig.{u}) (F : S.Man) : (X : S.Man) → S.Sub X → Prop
  | collar : RelBuilt S F (S.prod F) (S.level F S.i0)
  | ball (X B : S.Man) (Fx : S.Sub X) :
      RelBuilt S F X Fx → S.isBall B → RelBuilt S F (S.dunion X B) (S.dinl Fx)
  | attach (X H : S.Man) (Fx : S.Sub X) (A : S.Sub X) (B : S.Sub H)
      (φ : S.Iso (S.carrier A) (S.carrier B)) :
      RelBuilt S F X Fx → S.bdryPiece A → S.bdryPiece B → S.disjoint A Fx →
      S.isHandle H B (S.carrier A) →
      RelBuilt S F (S.glue A B φ) (S.glueL A B φ Fx)

/-! ## The 23 axioms of CP₀ -/

structure Axioms (S : Sig.{u}) : Prop where

  -- ### 0. Background (§1.2, §1.3): figures form a lattice of subsets
  -- (stated in the canonical text since RC6; distributivity is not transcribed)
  fig_antisymm : ∀ (M : S.Man) (X Y : S.Sub M), S.le X Y → S.le Y X → X = Y
  fig_refl : ∀ (M : S.Man) (X : S.Sub M), S.le X X
  fig_trans : ∀ (M : S.Man) (X Y Z : S.Sub M), S.le X Y → S.le Y Z → S.le X Z
  fig_inter : ∀ (M : S.Man) (X Y Z : S.Sub M),
    S.le Z (S.inter X Y) ↔ S.le Z X ∧ S.le Z Y
  fig_union : ∀ (M : S.Man) (X Y Z : S.Sub M),
    S.le (S.union X Y) Z ↔ S.le X Z ∧ S.le Y Z
  fig_empty : ∀ (M : S.Man) (X : S.Sub M), S.le (S.empty M) X
  fig_whole : ∀ (M : S.Man) (X : S.Sub M), S.le X (S.whole M)
  fig_clDiff : ∀ (M : S.Man) (X Y : S.Sub M), S.clDiff X Y = S.empty M ↔ S.le X Y
  fig_push_empty : ∀ (M : S.Man) (A : S.Sub M), S.push A (S.empty _) = S.empty M
  sub_empty : ∀ M : S.Man, S.isSub (S.empty M)
  sub_whole : ∀ M : S.Man, S.isSub (S.whole M) ∧ S.Isom (S.carrier (S.whole M)) M
  sub_bdry : ∀ M : S.Man, S.isSub (S.bdry M)
  sub_map : ∀ (M N : S.Man) (f : S.Iso M N) (X : S.Sub M),
    S.isSub X → S.isSub (S.mapSub f X)
  comp_empty : ∀ M : S.Man, S.components (S.carrier (S.empty M)) = []
  comp_iso : ∀ M N : S.Man, S.Isom M N →
    (S.components M).length = (S.components N).length
  -- the standard objects are connected (I1, RC6)
  std_connected : S.connected S.pt ∧ S.connected S.I ∧ S.connected S.S1 ∧
    S.connected S.D2 ∧ S.connected S.S2 ∧ S.connected S.B3 ∧ S.connected S.S3

  -- ### I. Construction

  -- I1 (Dimension and finiteness)
  I1_dim : ∀ M : S.Man, S.dim M ≤ 3
  I1_std_dim : S.dim S.pt = 0 ∧ S.dim S.I = 1 ∧ S.dim S.S1 = 1 ∧ S.dim S.D2 = 2 ∧
    S.dim S.S2 = 2 ∧ S.dim S.B3 = 3 ∧ S.dim S.S3 = 3                    -- [A03]
  I1_zero : ∀ M : S.Man, S.dim M = 0 → ∀ C ∈ S.components M, S.Isom C S.pt
  I1_one : ∀ M : S.Man, S.dim M = 1 → S.connected M →
    S.isArc M ∨ S.isCircle M
  I1_tau : S.interiorPt S.mid ∧
    S.mapSub S.tau (S.ptSub S.i0) = S.ptSub S.i1 ∧
    S.mapSub S.tau (S.ptSub S.i1) = S.ptSub S.i0 ∧
    ∀ t : S.IPt, S.mapSub S.tau (S.ptSub t) = S.ptSub t ↔ t = S.mid
  -- "I｜p consists of two arcs, one containing each endpoint" (RC2)
  I1_cut : ∀ p : S.IPt, S.interiorPt p →
    (S.components (S.cut S.I (S.ptSub p))).length = 2 ∧
    ∀ C ∈ S.components (S.cut S.I (S.ptSub p)), S.isArc C
  I1_points : ∀ x : S.Sub S.I, S.IsPt x → ∃ t : S.IPt, S.ptSub t = x   -- [RC2-dev]
  I1_order : ∀ a b c : S.IPt,          -- a theorem in RC2 (D3.0) [RC2-dev]
    ¬ S.lt a a ∧ (S.lt a b → S.lt b c → S.lt a c) ∧ (a = b ∨ S.lt a b ∨ S.lt b a)

  -- I2 (Boundary)
  I2_dim : ∀ M : S.Man, 1 ≤ S.dim M → S.bdry M ≠ S.empty M →   -- RC5
    S.dim (S.carrier (S.bdry M)) + 1 = S.dim M
  I2_bdry_bdry : ∀ M : S.Man, S.bdry (S.carrier (S.bdry M)) = S.empty _
  I2_dunion : ∀ M N : S.Man, S.dim M = S.dim N →
    S.Isom (S.carrier (S.bdry (S.dunion M N)))
           (S.dunion (S.carrier (S.bdry M)) (S.carrier (S.bdry N)))
  I2_std : (S.components (S.carrier (S.bdry S.I))).length = 2 ∧
    S.Isom (S.carrier (S.bdry S.D2)) S.S1 ∧
    S.Isom (S.carrier (S.bdry S.B3)) S.S2 ∧
    S.bdry S.S1 = S.empty _ ∧ S.bdry S.S2 = S.empty _ ∧ S.bdry S.S3 = S.empty _
  I2_iso : ∀ (M N : S.Man) (f : S.Iso M N),                           -- [A04] RC2
    S.mapSub f (S.bdry M) = S.bdry N ∧
    (∀ X Y : S.Sub M, S.le X Y ↔ S.le (S.mapSub f X) (S.mapSub f Y)) ∧
    (∀ X Y : S.Sub M, S.mapSub f (S.inter X Y) = S.inter (S.mapSub f X) (S.mapSub f Y)) ∧
    (∀ X Y : S.Sub M, S.mapSub f (S.union X Y) = S.union (S.mapSub f X) (S.mapSub f Y)) ∧
    (∀ X Y : S.Sub M, S.mapSub f (S.clDiff X Y) = S.clDiff (S.mapSub f X) (S.mapSub f Y)) ∧
    (∀ X : S.Sub M, S.dim (S.carrier (S.mapSub f X)) = S.dim (S.carrier X))
  I2_iso_dim : ∀ M N : S.Man, S.Isom M N → S.dim M = S.dim N

  -- I3 (Product with the interval)
  I3_dim : ∀ X : S.Man, S.dim X ≤ 2 → S.dim (S.prod X) = S.dim X + 1
  I3_bdry : ∀ X : S.Man, S.dim X ≤ 2 →
    S.bdry (S.prod X) =
      S.union (S.union (S.level X S.i0) (S.prodSub (S.bdry X))) (S.level X S.i1)
  I3_D2 : S.Isom S.D2 (S.prod S.I)
  I3_B3 : S.Isom S.B3 (S.prod S.D2)
  I3_sub : ∀ (X : S.Man) (A : S.Sub X), S.dim X ≤ 2 →
    ∀ t, S.inter (S.prodSub A) (S.level X t) =
         S.push (S.level X t) (S.mapSub (S.inv (S.levelIso X t)) A)
  I3_seg : ∀ (X : S.Man) (J : S.Sub S.I), S.isArc (S.carrier J) →
    S.Isom (S.carrier (S.prodSeg X J)) (S.prod X)
  I3_iso : ∀ (X Y : S.Man) (f : S.Iso X Y) (t : S.IPt),
    S.mapSub (S.prodIso f) (S.level X t) = S.level Y t
  I3_isoSub : ∀ (X Y : S.Man) (f : S.Iso X Y) (G : S.Sub X) (J : S.Sub S.I),  -- RC3
    S.mapSub (S.prodIso f) (S.inter (S.prodSub G) (S.prodSeg X J)) =
      S.inter (S.prodSub (S.mapSub f G)) (S.prodSeg Y J)
  I3_twist : ∀ (X : S.Man) (g : S.Iso S.I S.I) (t t' : S.IPt),         -- [A13] RC2
    S.mapSub g (S.ptSub t) = S.ptSub t' →
      S.mapSub (S.prodTwist X g) (S.level X t) = S.level X t'
  I3_cut : ∀ (X : S.Man) (Y : S.Sub X), S.dim X ≤ 2 →
    S.twoSided Y → S.proper Y → S.codim1 Y →
    S.Isom (S.cut (S.prod X) (S.prodSub Y)) (S.prod (S.cut X Y))      -- [A05]
  I3_glue : ∀ (X X' : S.Man) (A : S.Sub X) (B : S.Sub X')
      (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.dim X ≤ 2 → S.dim X = S.dim X' → S.bdryPiece A → S.bdryPiece B →
    S.Isom (S.prod (S.glue A B φ))
      (S.glue (S.prodSub A) (S.prodSub B)
        (S.comp (S.prodSubIso A) (S.comp (S.prodIso φ) (S.inv (S.prodSubIso B)))))
    -- "level by level" is not transcribed                             [A05]

  -- ### II. Cutting and gluing

  -- II1 (Cutting)
  II1_copies : ∀ (M : S.Man) (F : S.Sub M),
    S.twoSided F → S.proper F → S.codim1 F →
      S.le (S.cutPlus M F) (S.bdry (S.cut M F)) ∧
      S.le (S.cutMinus M F) (S.bdry (S.cut M F)) ∧
      S.Isom (S.carrier (S.cutPlus M F)) (S.carrier F)
  II1_reglue : ∀ (M : S.Man) (F : S.Sub M),
    S.twoSided F → S.proper F → S.codim1 F →
      S.Isom M (S.selfGlue (S.cutPlus M F) (S.cutMinus M F) (S.cutId M F))

  II1_natural : ∀ (M M' : S.Man) (F : S.Sub M) (F' : S.Sub M') (f : S.Iso M M'),  -- [A08] RC5
    S.twoSided F → S.proper F → S.codim1 F → S.mapSub f F = F' →
      ∃ g : S.Iso (S.cut M F) (S.cut M' F'),
        (∀ X : S.Sub M, S.isSub X → (S.transverse X F ∨ S.disjoint X F) →
          S.mapSub g (S.cutInduced M F X) = S.cutInduced M' F' (S.mapSub f X)) ∧
        S.mapSub g (S.union (S.cutPlus M F) (S.cutMinus M F)) =
          S.union (S.cutPlus M' F') (S.cutMinus M' F') ∧
        -- on each component the labels are kept, or exchanged with q replaced by q⁻¹
        ∀ C : S.Sub (S.cut M F), S.le C (S.cutPlus M F) → S.connected (S.carrier C) →
          (S.le (S.mapSub g C) (S.cutPlus M' F') ∧
            ∀ p, S.IsPt p → S.le p C →
              S.mapSub g (S.qImage F p) = S.qImage F' (S.mapSub g p)) ∨
          (S.le (S.mapSub g C) (S.cutMinus M' F') ∧
            ∀ p, S.IsPt p → S.le p C →
              S.mapSub g p = S.qImage F' (S.mapSub g (S.qImage F p)))
  II1_converse : ∀ (M : S.Man) (F : S.Sub M) (Y : S.Sub (S.cut M F)),        -- RC4
    S.twoSided F → S.proper F → S.codim1 F → S.properPos Y →
    S.transverse (S.res (S.bdry (S.cut M F)) (S.bdryOf Y))
      (S.res (S.bdry (S.cut M F))
        (S.union (S.bdryOf (S.cutPlus M F)) (S.bdryOf (S.cutMinus M F)))) →
    S.mapSub (S.cutId M F) (S.res (S.cutPlus M F) Y) = S.res (S.cutMinus M F) Y →
      ∃ X : S.Sub M, S.isSub X ∧ S.transverse X F ∧ S.cutInduced M F X = Y ∧
        ∀ X' : S.Sub M, S.isSub X' → S.transverse X' F → S.cutInduced M F X' = Y → X' = X

  -- II2 (Gluing)
  II2a : ∀ (M N : S.Man) (A : S.Sub M) (B : S.Sub N)
      (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.dim M = S.dim N → S.bdryPiece A → S.bdryPiece B →
      S.dim (S.glue A B φ) = S.dim M ∧
      S.Isom (S.carrier (S.glueL A B φ (S.whole M))) M ∧
      S.Isom (S.carrier (S.glueR A B φ (S.whole N))) N ∧
      S.inter (S.glueL A B φ (S.whole M)) (S.glueR A B φ (S.whole N)) =
        S.glueL A B φ A ∧
      -- "identified by φ": a subobject of A and its image under φ coincide
      (∀ X : S.Sub (S.carrier A),
        S.glueL A B φ (S.push A X) = S.glueR A B φ (S.push B (S.mapSub φ X)))
  II2b : ∀ (M N : S.Man) (A : S.Sub M) (B : S.Sub N)
      (φ φ' : S.Iso (S.carrier A) (S.carrier B)),
    S.dim M = S.dim N → S.bdryPiece A → S.bdryPiece B → S.isoIsotopic φ φ' →
      ∃ F : S.Iso (S.glue A B φ) (S.glue A B φ'),
        S.mapSub F (S.glueL A B φ (S.whole M)) = S.glueL A B φ' (S.whole M) ∧
        S.mapSub F (S.glueR A B φ (S.whole N)) = S.glueR A B φ' (S.whole N)
  II2c : ∀ (M N M' N' : S.Man) (A : S.Sub M) (B : S.Sub N) (A' : S.Sub M') (B' : S.Sub N')
      (φ : S.Iso (S.carrier A) (S.carrier B)) (f : S.Iso M M') (g : S.Iso N N')
      (hA : S.mapSub f A = A') (hB : S.mapSub g B = B'),
    S.dim M = S.dim N → S.bdryPiece A → S.bdryPiece B →
    ∃ F : S.Iso (S.glue A B φ)
        (S.glue A' B' (S.comp (S.inv (S.restrict f A A' hA))
                              (S.comp φ (S.restrict g B B' hB)))),
      (∀ X : S.Sub M, S.mapSub F (S.glueL A B φ X) =
          S.glueL A' B' _ (S.mapSub f X)) ∧
      (∀ Y : S.Sub N, S.mapSub F (S.glueR A B φ Y) =
          S.glueR A' B' _ (S.mapSub g Y))
  II2d : ∀ (M N : S.Man) (A : S.Sub M) (B : S.Sub N)
      (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.dim M = S.dim N → S.bdryPiece A → S.bdryPiece B →
      S.proper (S.glueL A B φ A) ∧ S.twoSided (S.glueL A B φ A) ∧
      ∃ E : S.Iso (S.cut (S.glue A B φ) (S.glueL A B φ A)) (S.dunion M N),
        S.mapSub E (S.cutPlus _ _) = S.dinl A ∧
        S.mapSub E (S.cutMinus _ _) = S.dinr B
        -- "and the identification q is φ" is not transcribed          [A05]
  II2_self_a : ∀ (M : S.Man) (A B : S.Sub M) (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.bdryPiece A → S.bdryPiece B → S.disjoint A B →
      (∀ X : S.Sub (S.carrier A),
        S.selfGlueSub A B φ (S.push A X) = S.selfGlueSub A B φ (S.push B (S.mapSub φ X)))
  II2_self_d : ∀ (M : S.Man) (A B : S.Sub M) (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.bdryPiece A → S.bdryPiece B → S.disjoint A B →
      S.proper (S.selfGlueSub A B φ A) ∧
      S.Isom (S.cut (S.selfGlue A B φ) (S.selfGlueSub A B φ A)) M
    -- the self-gluing versions of (b), (c) are analogous and omitted in this pass [A05]

  -- II3 (Commutativity, restoration, isotopy invariance)
  II3_comm : ∀ (M : S.Man) (F G : S.Sub M), S.disjoint F G →
    S.twoSided F → S.proper F → S.codim1 F → S.twoSided G → S.proper G → S.codim1 G →
    S.Isom (S.cut (S.cut M F) (S.cutInduced M F G))
           (S.cut (S.cut M G) (S.cutInduced M G F))                    -- [A05]
  -- "Gluing M｜F back by q gives M" is II1_reglue                     [A08]
  II3_refl : ∀ (M : S.Man) (X : S.Sub M), S.isotopic X X
  II3_symm : ∀ (M : S.Man) (X Y : S.Sub M), S.isotopic X Y → S.isotopic Y X
  II3_trans : ∀ (M : S.Man) (X Y Z : S.Sub M),
    S.isotopic X Y → S.isotopic Y Z → S.isotopic X Z
  II3_pair : ∀ (M : S.Man) (X Y : S.Sub M), S.isotopic X Y →
    ∃ h : S.Iso M M, S.mapSub h X = Y
  -- M｜X ≅ M｜Y for X ≃ Y is a theorem in RC2 (II3_pair and II1_natural)   [A08]
  -- supported isotopy (RC2)                                               [A07]
  II3_in_refl : ∀ (M : S.Man) (U X : S.Sub M), S.isotopicIn U X X
  II3_in_symm : ∀ (M : S.Man) (U X Y : S.Sub M), S.isotopicIn U X Y → S.isotopicIn U Y X
  II3_in_trans : ∀ (M : S.Man) (U X Y Z : S.Sub M),
    S.isotopicIn U X Y → S.isotopicIn U Y Z → S.isotopicIn U X Z
  II3_in_mono : ∀ (M : S.Man) (U V X Y : S.Sub M), S.le U V →
    S.isotopicIn U X Y → S.isotopicIn V X Y
  II3_in_whole : ∀ (M : S.Man) (X Y : S.Sub M),
    S.isotopicIn (S.whole M) X Y ↔ S.isotopic X Y
  II3_in_comp : ∀ (M : S.Man) (U V X Y Z : S.Sub M),
    S.isotopicIn U X Y → S.isotopicIn V Y Z → S.isotopicIn (S.union U V) X Z
  II3_support : ∀ (M : S.Man) (U X Y : S.Sub M), S.isotopicIn U X Y →
    ∃ h : S.Iso M M, S.mapSub h X = Y ∧
      ∀ p : S.Sub M, S.IsPt p → S.le p (S.outside U) → S.mapSub h p = p

  -- II4 (Euler characteristic)
  II4_iso : ∀ M N : S.Man, S.Isom M N → S.chi M = S.chi N
  II4_empty : S.chi S.emptyMan = 0
  II4_pt : S.chi S.pt = 1
  II4_prod : ∀ X : S.Man, S.dim X ≤ 2 → S.chi (S.prod X) = S.chi X
  II4_glue : ∀ (M N : S.Man) (A : S.Sub M) (B : S.Sub N)
      (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.dim M = S.dim N → S.bdryPiece A → S.bdryPiece B →
    S.chi (S.glue A B φ) = S.chi M + S.chi N - S.chi (S.carrier A)
  II4_self : ∀ (M : S.Man) (A B : S.Sub M) (φ : S.Iso (S.carrier A) (S.carrier B)),
    S.bdryPiece A → S.bdryPiece B → S.disjoint A B →
    S.chi (S.selfGlue A B φ) = S.chi M - S.chi (S.carrier A)

  -- ### III. Regular neighbourhoods

  -- III1 (Existence and uniqueness)
  III1_exists : ∀ (M : S.Man) (X : S.Sub M), S.isSub X → ∃ N : S.Sub M, S.isRegNbhd X N
  III1_basic : ∀ (M : S.Man) (X N : S.Sub M), S.isRegNbhd X N →
    S.isSub N ∧ (X ≠ S.empty M → S.dim (S.carrier N) = S.dim M) ∧ S.le X N                           -- [A09]
  III1_interior : ∀ (M : S.Man) (X N : S.Sub M), S.isRegNbhd X N →
    S.disjoint X (S.outside N)                                          -- RC5
  III1_small : ∀ (M : S.Man) (X U : S.Sub M), S.isSub X →              -- RC6
    S.disjoint X (S.outside U) → ∃ N : S.Sub M, S.isRegNbhd X N ∧ S.le N U
  III1_unique : ∀ (M : S.Man) (X N N' : S.Sub M),
    S.isRegNbhd X N → S.isRegNbhd X N' →
      (∃ N'' : S.Sub M, S.isRegNbhd X N'' ∧ S.le N'' (S.inter N N')) ∧
      S.isotopic N N' ∧ S.fixes (S.whole M) N N' X

  -- III2 (Local models)
  III2_pt_int : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 3 → S.IsPt p →
    S.disjoint p (S.bdry M) → S.isRegNbhd p N → S.isBall (S.carrier N)
  III2_pt_bdry : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 3 → S.IsPt p →
    S.le p (S.bdry M) → S.isRegNbhd p N →
      S.isBall (S.carrier N) ∧ S.isDisk (S.carrier (S.inter N (S.bdry M)))
  III2_arc : ∀ (M : S.Man) (α N : S.Sub M), S.dim M = 3 → S.isArc (S.carrier α) →
    S.proper α → S.isRegNbhd α N →
      ∃ f : S.Iso (S.carrier N) (S.prod S.D2),
        S.mapSub f (S.res N α) = S.prodSub S.c0 ∧
        S.mapSub f (S.res N (S.bdry M)) =
          S.union (S.level S.D2 S.i0) (S.level S.D2 S.i1)
  -- RC3: local models in dimensions one and two
  III2_pt_curve : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 1 → S.IsPt p →
    S.disjoint p (S.bdry M) → S.isRegNbhd p N →
      ∃ f : S.Iso (S.carrier N) S.I, S.mapSub f (S.res N p) = S.ptSub S.mid
  III2_pt_curve_bdry : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 1 → S.IsPt p →
    S.le p (S.bdry M) → S.isRegNbhd p N →
      S.isArc (S.carrier N) ∧ S.inter N (S.bdry M) = p
  III2_pt_surface : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 2 → S.IsPt p →
    S.disjoint p (S.bdry M) → S.isRegNbhd p N → S.isDisk (S.carrier N)
  III2_pt_surface_bdry : ∀ (M : S.Man) (p N : S.Sub M), S.dim M = 2 → S.IsPt p →
    S.le p (S.bdry M) → S.isRegNbhd p N →
      S.isDisk (S.carrier N) ∧ S.isArc (S.carrier (S.inter N (S.bdry M)))
  III2_arc_surface : ∀ (M : S.Man) (α N : S.Sub M), S.dim M = 2 →
    S.isArc (S.carrier α) → S.proper α → S.isRegNbhd α N →
      ∃ f : S.Iso (S.carrier N) (S.prod S.I),
        S.mapSub f (S.res N α) = S.prodSub (S.ptSub S.mid) ∧
        S.mapSub f (S.res N (S.bdry M)) =
          S.union (S.level S.I S.i0) (S.level S.I S.i1)
  III2_curve : ∀ (F : S.Man) (c N : S.Sub F), S.isSurface F →
    S.isCircle (S.carrier c) → S.isRegNbhd c N →
      S.isAnnulus (S.carrier N) ∨ S.isMoebius (S.carrier N)
  III2_one_sided : ∀ (M : S.Man) (F N : S.Sub M), S.dim M = 3 →
    S.isSurface (S.carrier F) → S.connected (S.carrier F) → S.proper F →   -- RC5: connected
    S.isRegNbhd F N → ¬ S.twoSided F →
      S.connected (S.carrier (S.clDiff (S.bdryOf N) (S.bdry M))) ∧       -- RC3: frontier
      S.chi (S.carrier (S.clDiff (S.bdryOf N) (S.bdry M))) = 2 * S.chi (S.carrier F)
  III2_two_sided : ∀ (M : S.Man) (F N : S.Sub M), S.dim M = 3 →
    S.isSurface (S.carrier F) → S.proper F → S.isRegNbhd F N → S.twoSided F →
      S.Isom (S.carrier (S.outside N)) (S.cut M F)
  III2_collar : ∀ (M : S.Man) (G N : S.Sub M), S.dim M = 3 →
    S.isSurface (S.carrier G) → S.le G (S.bdry M) → S.isRegNbhd G N →    -- RC5: surface
      (∃ f : S.Iso (S.carrier N) (S.prod (S.carrier G)),
        S.mapSub f (S.res N (S.bdry M)) = S.level _ S.i0) ∧
      S.Isom (S.carrier (S.outside N)) M

  -- III3 (Neighbourhoods of loops, compatibility with surfaces)
  III3_a : ∀ (M : S.Man) (c N : S.Sub M), S.dim M = 3 → S.isCircle (S.carrier c) →
    S.disjoint c (S.bdry M) → S.isRegNbhd c N →
      (∃ (φ : S.Iso S.D2 S.D2) (f : S.Iso (S.carrier N) (S.Vphi φ)),
        S.mapSub φ S.c0 = S.c0 ∧ S.mapSub f (S.res N c) = S.core φ) ∧
      ∃ e : S.Iso S.D2 (S.prod S.I),                                   -- [A13]
        S.Isom (S.carrier N) (S.Vphi (S.idIso S.D2)) ∨
        S.Isom (S.carrier N)
          (S.Vphi (S.comp e (S.comp (S.prodTwist S.I S.tau) (S.inv e))))
  III3_centre : ∃ e : S.Iso S.D2 (S.prod S.I),                           -- [A14] RC2
    S.mapSub e S.c0 = S.inter (S.level S.I S.mid) (S.prodSub (S.ptSub S.mid))
  -- III3(b) (curves in surfaces) is not transcribed in this pass

  -- ### IV. General position

  -- IV1 (Transversality)
  IV1_move : ∀ (M : S.Man) (X Y U : S.Sub M),                          -- RC5
    S.properPos X → S.properPos Y → S.isSub U → S.dim (S.carrier U) = S.dim M →
    S.disjoint (S.inter X Y) (S.outside U) →
      ∃ X' : S.Sub M, S.isotopicIn U X X' ∧ S.transverse X' Y
  -- RC4: "the isotopy can be taken to fix ∂M pointwise", with the meaning of II3
  IV1_move_rel : ∀ (M : S.Man) (X Y U : S.Sub M),
    S.properPos X → S.properPos Y → S.isSub U → S.dim (S.carrier U) = S.dim M →
    S.disjoint (S.inter X Y) (S.outside U) →
    S.transverse (S.res (S.bdry M) (S.bdryOf X)) (S.res (S.bdry M) (S.bdryOf Y)) →
      ∃ X' : S.Sub M, S.isotopicIn U X X' ∧ S.transverse X' Y ∧ S.fixes U X X' (S.bdry M)
  IV1_dim : ∀ (M : S.Man) (X Y : S.Sub M), S.transverse X Y →          -- RC3: n = dim M
    S.inter X Y ≠ S.empty M →                                          -- RC5: ∅ has every dimension
      S.dim (S.carrier (S.inter X Y)) + S.dim M =
        S.dim (S.carrier X) + S.dim (S.carrier Y)
  IV1_proper : ∀ (M : S.Man) (X Y : S.Sub M), S.transverse X Y →       -- RC5
    S.isSub (S.inter X Y) ∧ S.proper (S.res X Y) ∧ S.proper (S.res Y X)
  -- local models (RC2)                                                   [A11]
  IV1_models : ∀ (M : S.Man) (X Y p : S.Sub M), S.dim M = 3 → S.transverse X Y →
    S.IsPt p → S.le p (S.inter X Y) → S.disjoint p (S.bdry M) →
      ∃ N : S.Sub M, S.isRegNbhd p N ∧
        ((S.isSurface (S.carrier X) ∧ S.isSurface (S.carrier Y) ∧
            S.modelAt N X Y S.cube S.vplane1 S.vplane2) ∨
         (S.isSurface (S.carrier X) ∧ S.isCurve (S.carrier Y) ∧
            S.modelAt N X Y S.cube S.hplane S.vline) ∨
         (S.isCurve (S.carrier X) ∧ S.isSurface (S.carrier Y) ∧          -- RC5
            S.modelAt N X Y S.cube S.vline S.hplane))
  IV1_models_bdry : ∀ (M : S.Man) (X Y p : S.Sub M), S.dim M = 3 → S.transverse X Y →
    S.IsPt p → S.le p (S.inter X Y) → S.le p (S.bdry M) →
      ∃ N : S.Sub M, S.isRegNbhd p N ∧
        ∃ e : S.Iso (S.carrier N) (S.carrier S.halfCube),
          S.mapSub e (S.res N (S.bdry M)) = S.res S.halfCube S.hplane ∧
          S.mapSub e (S.res N X) = S.res S.halfCube S.vplane1 ∧          -- RC5: surfaces only
          S.mapSub e (S.res N Y) = S.res S.halfCube S.vplane2
  IV1_models_surface : ∀ (F : S.Man) (X Y p : S.Sub F), S.isSurface F →
    S.transverse X Y → S.IsPt p → S.le p (S.inter X Y) →
      ∃ N : S.Sub F, S.isRegNbhd p N ∧
        S.modelAt N X Y (S.prod S.I) (S.level S.I S.mid) (S.prodSub (S.ptSub S.mid))
  -- the version relative to an arbitrary closed set is not transcribed

  -- IV2 (Rounding corners; product neighbourhoods of disks)
  IV2a : ∀ (M : S.Man) (P Q C N : S.Sub M),
    S.isSurface (S.carrier P) → S.isSurface (S.carrier Q) →
    S.formsCorner P Q C → S.isCircle (S.carrier C) → S.isRegNbhd C N →
      (∃ R : S.Sub M, S.isRounding (S.union P Q) C R ∧
        S.inter R (S.outside N) = S.inter (S.union P Q) (S.outside N)) ∧
      (∀ R R' : S.Sub M, S.isRounding (S.union P Q) C R →
        S.isRounding (S.union P Q) C R' → S.isotopicIn N R R')        -- [A12]
  IV2b_interior : ∀ (M : S.Man) (F D : S.Sub M), S.dim M = 3 →
    S.isSurface (S.carrier F) → S.disjoint (S.bdryOf D) (S.bdryOf F) →   -- RC5
    S.isDisk (S.carrier D) → S.inter D F = S.bdryOf D → S.disjoint D (S.bdry M) →
      ∃ (Nb : S.Sub M) (e : S.Iso (S.carrier Nb) (S.prod (S.carrier D))),
        S.mapSub e (S.res Nb F) = S.prodSub (S.bdry (S.carrier D)) ∧
        S.mapSub e (S.res Nb D) = S.level (S.carrier D) S.mid
  -- the boundary type of IV2(b) is analogous and omitted in this pass  [A12]

  -- ### V. Dimension two

  -- V1 (Jordan–Schoenflies)
  V1a : ∀ c : S.Sub S.S2, S.isCircle (S.carrier c) →
    (S.components (S.cut S.S2 c)).length = 2 ∧
    ∀ C ∈ S.components (S.cut S.S2 c), S.isDisk C
  V1b : ∀ α : S.Sub S.D2, S.isArc (S.carrier α) → S.proper α →
    (S.components (S.cut S.D2 α)).length = 2 ∧
    ∀ C ∈ S.components (S.cut S.D2 α), S.isDisk C
  V1c : ∀ c : S.Sub S.D2, S.isCircle (S.carrier c) → S.disjoint c (S.bdry S.D2) →
 (S.components (S.cut S.D2 c)).length = 2 ∧
    (∃ D ∈ S.components (S.cut S.D2 c), S.isDisk D) ∧
    (∃ A ∈ S.components (S.cut S.D2 c), S.isAnnulus A)                                       -- [A15]
  V1d : ∀ (F : S.Man) (x y : S.Sub F), S.isSurface F → S.connected F →
    S.IsPt x → S.IsPt y → x ≠ y → S.le x (S.bdry F) → S.le y (S.bdry F) →
      ∃ α : S.Sub F, S.isArc (S.carrier α) ∧ S.proper α ∧
        S.bdryOf α = S.union x y

  -- V2 (Classification of surfaces)
  V2 : ∀ F G : S.Man, S.isSurface F → S.isSurface G →
    S.connected F → S.connected G →
    (S.orientableSurface F ↔ S.orientableSurface G) →
    S.chi F = S.chi G → S.nBdry F = S.nBdry G → S.Isom F G            -- [A16]
  -- RC3: the realized triples
  V2_orientable : ∀ F : S.Man, S.isSurface F → S.connected F → S.orientableSurface F →
    S.chi F ≤ 2 - (S.nBdry F : Int) ∧ ∃ k : Int, S.chi F = (S.nBdry F : Int) + 2 * k
  V2_nonorientable : ∀ F : S.Man, S.isSurface F → S.connected F →
    ¬ S.orientableSurface F → S.chi F ≤ 1 - (S.nBdry F : Int)
  V2_exists_orientable : ∀ (b : Nat) (c k : Int), c ≤ 2 - (b : Int) → c = (b : Int) + 2 * k →
    ∃ F : S.Man, S.isSurface F ∧ S.connected F ∧ S.orientableSurface F ∧
      S.chi F = c ∧ S.nBdry F = b
  V2_exists_nonorientable : ∀ (b : Nat) (c : Int), c ≤ 1 - (b : Int) →
    ∃ F : S.Man, S.isSurface F ∧ S.connected F ∧ ¬ S.orientableSurface F ∧
      S.chi F = c ∧ S.nBdry F = b

  -- ### VI. Balls

  -- VI1 (Gluing balls)
  VI1_ball : ∀ (B B' : S.Man) (D : S.Sub B) (D' : S.Sub B')
      (φ : S.Iso (S.carrier D) (S.carrier D')),
    S.isBall B → S.isBall B' → S.isDisk (S.carrier D) → S.isDisk (S.carrier D') →
    S.le D (S.bdry B) → S.le D' (S.bdry B') →
      S.isBall (S.glue D D' φ)
  VI1_sphere : ∀ φ : S.Iso (S.carrier (S.bdry S.B3)) (S.carrier (S.bdry S.B3)),
    S.Isom (S.glue (S.bdry S.B3) (S.bdry S.B3) φ) S.S3

  -- VI2 (Moving across a ball)
  VI2 : ∀ (M : S.Man) (F C D1 D2 N : S.Sub M),
    S.isSurface (S.carrier F) → S.isBall (S.carrier C) →
    S.isDisk (S.carrier D1) → S.isDisk (S.carrier D2) →
    S.bdryOf C = S.union D1 D2 → S.inter D1 D2 = S.bdryOf D1 →
    S.inter F C = D1 → S.isRegNbhd C N →
    S.disjoint C (S.bdry M) → S.disjoint D1 (S.bdryOf F) →              -- RC5
      ∃ F' : S.Sub M, S.isotopicIn N F F' ∧ S.disjoint F' C ∧
        S.inter F' (S.outside N) = S.inter F (S.outside N)              -- [A17]
  VI2_arc : ∀ (M : S.Man) (α E a1 a2 N : S.Sub M),
    S.isCurve (S.carrier α) → 2 ≤ S.dim M → S.isDisk (S.carrier E) →
    S.isArc (S.carrier a1) → S.isArc (S.carrier a2) →
    S.bdryOf E = S.union a1 a2 → S.inter a1 a2 = S.bdryOf a1 →
    S.inter α E = a1 → S.isRegNbhd E N →
    S.disjoint E (S.bdry M) → S.disjoint a1 (S.bdryOf α) →              -- RC5
      ∃ α' : S.Sub M, S.isotopicIn N α α' ∧ S.disjoint α' E ∧
        S.inter α' (S.outside N) = S.inter α (S.outside N)              -- [A17]

  -- VI3 (Moving across a half-ball)
  VI3 : ∀ (M : S.Man) (F C D0 D1 D2 N : S.Sub M),
    S.isSurface (S.carrier F) → S.proper F → S.isBall (S.carrier C) →
    S.inter C (S.bdry M) = D0 → S.bdryOf C = S.union (S.union D0 D1) D2 →
    S.isDisk (S.carrier D0) → S.isDisk (S.carrier D1) → S.isDisk (S.carrier D2) →
    S.isArc (S.carrier (S.inter D0 D1)) → S.isArc (S.carrier (S.inter D0 D2)) →  -- RC5
    S.isArc (S.carrier (S.inter D1 D2)) →
    S.inter F C = D1 → S.isRegNbhd C N →
      ∃ F' : S.Sub M, S.isotopicIn N F F' ∧ S.disjoint F' C ∧
        S.inter F' (S.outside N) = S.inter F (S.outside N)              -- [A17]

  -- VI4 (Uniqueness of balls)
  VI4 : ∀ (M : S.Man) (B B' : S.Sub M), S.connected M →
    S.isBall (S.carrier B) → S.isBall (S.carrier B') →
    S.disjoint B (S.bdry M) → S.disjoint B' (S.bdry M) → S.isotopic B B'
  VI4_rel : ∀ (M : S.Man) (B B' T : S.Sub M), S.connected M →             -- RC3 [A18]
    S.isBall (S.carrier B) → S.isBall (S.carrier B') →
    S.isDisk (S.carrier (S.inter B (S.bdry M))) →
    S.isDisk (S.carrier (S.inter B' (S.bdry M))) →
    S.le T (S.bdry M) → S.connected (S.carrier T) →
    S.le (S.inter B (S.bdry M)) T → S.le (S.inter B' (S.bdry M)) T →
      S.isotopic B B'

  -- VI5 (Cone extension), n = 2, 3
  VI5_two : ∀ f : S.Iso (S.carrier (S.bdry S.D2)) (S.carrier (S.bdry S.D2)),
    ∃ (F : S.Iso S.D2 S.D2) (h : S.mapSub F (S.bdry S.D2) = S.bdry S.D2),
      S.restrict F _ _ h = f
  VI5_three : ∀ f : S.Iso (S.carrier (S.bdry S.B3)) (S.carrier (S.bdry S.B3)),
    ∃ (F : S.Iso S.B3 S.B3) (h : S.mapSub F (S.bdry S.B3) = S.bdry S.B3),
      S.restrict F _ _ h = f

  -- ### VII. Sweepouts

  -- VII1 (Standard sweepout)
  VII1_poles : S.IsPt S.poleS ∧ S.IsPt S.poleN ∧ S.poleS ≠ S.poleN
  VII1_levels : ∀ t : S.IPt, S.interiorPt t → S.isSphere (S.carrier (S.sphere t))
  VII1_disjoint : ∀ s t : S.IPt, S.interiorPt s → S.interiorPt t → s ≠ t →
    S.disjoint (S.sphere s) (S.sphere t)
  VII1_pieces : ∀ a b : S.IPt, S.interiorPt a → S.interiorPt b → S.lt a b →
    S.isBall (S.carrier (S.ballBelow a)) ∧ S.le S.poleS (S.ballBelow a) ∧
    S.isBall (S.carrier (S.ballAbove b)) ∧ S.le S.poleN (S.ballAbove b) ∧
    S.Isom (S.cut S.S3 (S.union (S.sphere a) (S.sphere b)))
      (S.dunion (S.dunion (S.carrier (S.ballBelow a)) (S.carrier (S.slab a b)))
                (S.carrier (S.ballAbove b)))
  VII1_Phi_levels : ∀ a b t : S.IPt, S.interiorPt a → S.interiorPt b → S.lt a b →
    S.inSeg a b t →            -- RC2 [A19]
    S.mapSub (S.Phi a b) (S.res (S.slab a b) (S.sphere t)) =
      S.res (S.prodSeg S.S2 (S.seg a b)) (S.level S.S2 t)
  VII1_Phi_compat : ∀ (a b a' b' t : S.IPt) (G : S.Sub S.S2),               -- RC2 [A19]
    S.interiorPt a → S.interiorPt b → S.lt a b →
    S.inSeg a b a' → S.inSeg a b b' → S.lt a' b' → S.inSeg a' b' t →
      S.push (S.slab a b) (S.mapSub (S.inv (S.Phi a b))
        (S.res (S.prodSeg S.S2 (S.seg a b)) (S.inter (S.prodSub G) (S.level S.S2 t)))) =
      S.push (S.slab a' b') (S.mapSub (S.inv (S.Phi a' b'))
        (S.res (S.prodSeg S.S2 (S.seg a' b')) (S.inter (S.prodSub G) (S.level S.S2 t))))
  -- the sweepouts of F × I and Bₜ are not transcribed                     [A20]

  -- VII2 (Morse-type general position), the case of S³
  VII2_S3 : ∀ F : S.Sub S.S3, S.isSub F → S.closedSurfacesAndCurves F →
    ∃ F' : S.Sub S.S3, S.isotopic F F' ∧ S.genPos F'
  -- the cases of Bₜ and of F₀ × I are not transcribed                 [A20]

  -- VII3 (Models of critical pieces): transcribed as the definitions
  -- `minimumPiece`, `isSaddlePiece`, `arcMinimumPiece`, `isCriticalPiece`.
  -- [RC3-dev] For sphere levels the global form of the standard saddle is
  -- used (T4.37); the local saddle of RC3, needed for F₀ × I, is not
  -- transcribed.

  -- ### VIII. Finiteness

  -- VIII1 (Finite handle decomposition)
  VIII1 : ∀ M : S.Man, S.dim M = 3 → S.components M ≠ [] → HandleBuilt S M
  VIII1_rel : ∀ (M : S.Man) (F : S.Sub M), S.dim M = 3 →                     -- RC2
    S.isSurface (S.carrier F) → S.le F (S.bdry M) →
      ∃ (X : S.Man) (Fx : S.Sub X), RelBuilt S (S.carrier F) X Fx ∧
        ∃ e : S.Iso X M, S.mapSub e Fx = F

end CP
