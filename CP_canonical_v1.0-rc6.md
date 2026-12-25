# CP: Cut-and-Paste Axioms for 3-Manifold Topology

## Canonical Text, Version 1.0 — Release Candidate 6

December 25, 2026 · Makoto Ozawa

## Preface

**Purpose.** CP is an axiom system for the cut-and-paste arguments of the topology of manifolds of dimension at most three: cutting along surfaces, gluing along boundary pieces, isotopy, regular neighbourhoods, general position, balls, sweepouts and handle decompositions. Its primitive notions are the operations that topologists actually perform. The categories PL, DIFF and TOP are not part of the system; they are models of it (Section 6).

**Guiding question.** CP is designed to measure which theorems of 3-manifold topology follow from cut-and-paste alone, and at which point an argument must pass through a *wall*: homology (W1), covering spaces (W2), sutured manifold theory (W3), geometrization (W4), or algebraic and analytic methods (W5). Theorems are therefore recorded together with the smallest layer of the system in which they are proved (Section 5).

**Status of this version.** This is Release Candidate 6 of Version 1.0 (December 2026). The scope is fixed: CP is a system for manifolds of dimension at most three. During the review period that follows this release, the wording of the axioms may still be corrected. When Version 1.0 is frozen, the numbering and the wording of its axioms, definitions and theorems will not change. Later versions change the text only in two ways: (i) errata that correct misprints without changing meaning, recorded in a list of errata; (ii) extensions, which add new layers or new numbered items after the existing ones. A change in the content of an axiom of CP₀ requires a new major version (2.0). The axioms are not claimed to be independent. An axiom later shown to follow from the others stays in the list with its number; its derivation is recorded as a theorem (see Problem 7.2). Before freezing, the following remain: the review period; completing the check of Proposition 6.1 (`CP_PL_model_check.md`), in particular the PL proof of VII2; closing the proof gaps listed in §4.0; and proofreading of the whole text.

**Changes in Release Candidate 6.** The number of axioms remains 23, and no number changes. A comparison of the axioms with the PL literature, axiom by axiom, is recorded in `CP_PL_model_check.md`.
- VII3 (false in the model). The disk D₀ of the local saddle was required to lie in E₃, so that the two arcs ∂E₃ ∩ D₀ lay in ∂D₀; then no surface satisfies the condition outside D, and no saddle exists. D₀ is now a disk of S² containing β in its interior.
- IV1: a version relative to a curve C ⊂ X is added; it covers surfaces X that are not proper (for example disks whose boundary is already in position) and stratified figures P in place of Y. It is stronger than the earlier text and was used tacitly in the proof of the sphere theorem in the working draft. Its proof in the PL model is the same as that of the other versions (`CP_PL_proofs.md`, §5).
- III1: regular neighbourhoods can be taken inside any given neighbourhood. This was used in the working draft (“a thin neighbourhood”) but not stated.
- VII2: in the statement on intervals with one critical value m, a < m < b is required; for m = a or m = b it was false. II3: the support U may be any figure (it was used for U ∪ V).
- I1: the standard objects are stated to be connected. §1.3: the rules for figures (inclusion, ∩, ∪, closures of complements) are stated. Both were used silently; they were found in the Lean transcription.
- Clarifications without change of meaning: I2 (n = 0), VI2 and VI3 (the surface F′ is described by a slightly larger ball C′), VII1 (range of a, b), VII3 (a saddle is connected), D3.1, D3.6, D3.12. Problem 7.2: the remark on 2χ was wrong and is corrected. Proposition 6.2 is stated as an expectation. Section 5 and Problem 7.1 refer to the proofs of the working draft that are under review.
- Proposition 6.1: the sources are given by reference to `CP_PL_model_check.md`, and written-out PL proofs, including a direct proof of VII2, are proposed in `CP_PL_proofs.md` (not yet checked by others).

**Changes in Release Candidate 5.** A consistency audit (report `CP_RC5_audit.md`) found that Release Candidate 4, read literally, is contradictory, and that several other statements are false in the PL model in cases that were not intended. The corrections restrict or complete the wording; the number of axioms remains 23, and no number changes.
- IV1 (contradiction). RC4 allowed arbitrary subobjects to be made transverse. For X = Y = ∂B³ every isotopic copy of X is ∂B³ again (I2, II3), so transversality would give ∂B³ the dimension 1. Only proper subobjects of positive codimension are now moved. The support of the isotopy is described by a neighbourhood U of X ∩ Y, since X ∩ Y need not be a manifold before the move.
- II1 (false in the model). An isomorphism of pairs can exchange the two sides of F, so it need not carry F₊ to F′₊; with II2(d), RC4 would give an isomorphism M ⊔ N ≅ N ⊔ M carrying (M, A) to (N, B). The labels ± are now a choice on each component of F.
- III1, III2. “X ⊂ int N(X)” is given one meaning, X ∩ cl(M − N(X)) = ∅, also when X meets ∂M. *One-sided* is defined for connected F only; for disconnected F the frontier need not be connected. The collar of a subsurface G ⊑ ∂M with ∂G ≠ ∅ meets ∂M in a neighbourhood of G, not in G.
- III3(b): the curve c lies in int F.
- IV2(a): the model of a corner in RC2–RC4 lay in a single plane and was not a corner; it is replaced. The rounding is required to be a collar C × I in N(C); without this it is not unique (a handle can be added inside N(C)). IV2(b): the position of ∂D in F is stated.
- VI2: the ball C lies in int M and D₁ in int F. VI3: the three disks have disjoint interiors.
- §1.3: intersections, unions and closures of complements are *figures* and need not be manifolds; ∅ counts as a manifold of every dimension.
- VIII1: the wording of the relative version. T4.35: the relative version is corrected (two compression bodies). Proposition 6.1: subobjects are interpreted as all compact PL submanifolds, including those of codimension zero.

**Changes in Release Candidate 4.** Two clarifications, found while writing out proofs in §16 of the working draft line by line. Both hold in the PL model; the number of axioms remains 23, and no definition, theorem or number changes.
- II1: the converse of “a subobject of M transverse to F induces a subobject of M｜F” is stated: proper subobjects of M｜F whose traces on the two copies of F correspond under q can be put back together in M.
- II3: the phrase “an isotopy fixing Z pointwise”, used in III1, IV1 and VII2, is defined.

**Changes in Release Candidate 3.** An audit of Release Candidate 2 (report `CP_RC3_audit.md`) found three places where an axiom, read literally, is false in the PL model, so that Proposition 6.1 failed as stated, together with notions used but not stated and gaps in proofs of the working draft. The number of axioms remains 23.
- VII2, VII3 (false in the model). In F₀ × I with F₀ not a sphere, the saddle model of RC2 forced every level curve through a saddle to bound a disk in F₀; a horizontal torus T² × {½} ⊂ T² × I cannot be put in that position. Saddles are now given by a local model (a disk neighbourhood of the band), which covers saddles through essential curves and, in F₀ × I, twisted saddles. The disk form of RC2 is now Theorem T4.37 for sphere levels.
- VII2 (false in the model). RC2 allowed arbitrary surfaces and arcs in S³; arcs in S³ have free endpoints and surfaces may have boundary, for which no model was given. VII2 now treats closed surfaces and closed curves in S³ and in int Bₜ, and proper surfaces and arcs in Bₜ and F₀ × I.
- III2 (false in the model). For a one-sided F with ∂F ≠ ∅, ∂N(F) is closed and is not a double cover of F; the statement now concerns the frontier F̃ = cl(∂N(F) − ∂M). The word “double cover”, which was undefined, is replaced by the I-bundle structure of D3.14.
- I3: an isomorphism h induces h × id, which carries products G × J to h(G) × J; this is what the literal (strong) reading of VII2 and the local saddle of VII3 require.
- III2: local models in manifolds of dimension one and two (points, proper arcs in surfaces) and a uniform definition of two-sidedness, used throughout §4 of the working draft but not stated. IV1: the dimension count refers to the ambient dimension. V2: the list of realized triples, used in the working draft (for example in T4.20 and for planar surfaces), is now part of the axiom. VI4: the relative version is stated.
- Definitions: connectedness and components (D3.18), directions of arcs and circles (D3.19, now the meaning of “preserves direction” in T4.24 and of “preserves orientation” for S¹ in D3.17, which made T4.24 a tautology in RC2), and the terms used in the statements of T4.12, T4.17, T4.21, T4.27–T4.31 (D3.20–D3.24). D3.1 (one-sided curves), D3.2 (D × ∂I), D3.4 (precise boundary parallelism, compressibility of boundary components, one-sided surfaces) and D3.6 (equivalence of knots is isotopy) are corrected.
- §4: T4.37 is new; T4.15 requires two-sided families; the conclusion of T4.16 is stated with D3.4; the axiom lists of T4.4, T4.6, T4.7, T4.9, T4.10, T4.16, T4.18–T4.21 are completed, with the theorems they use; §4.0 lists the theorems whose proofs in the working draft have known gaps. Proposition 6.1 interprets subobjects as PL submanifolds, not only proper ones. Problems 7.10 and 7.11 are new. The Lean 4 transcription in `lean/` is updated accordingly and type-checks with Lean 4.15.0; VII3 is transcribed there for sphere levels only, in the global form of T4.37.

**Changes in Release Candidate 2.** A transcription of the axioms into Lean 4 (directory `lean/` of the repository) showed notions that Release Candidate 1 used without stating them. They are now stated; the number of axioms remains 23.
- §1.2 lists the operations on subobjects, supported isotopy ≃_U, the operation id × g on products, and the product structures Φ\[a, b\] of the sweepout. §1.3 states that all manifolds are compact and fixes the order of composition.
- I1: cutting I at an interior point; the order on I is now defined (D3.0). I2: isomorphisms preserve subobjects and boundaries. I3: the operation id × g.
- II1: naturality of cutting; restoration (gluing M｜F back by q) is now stated only in II1, and the title of II3 is shortened accordingly. II3: supported isotopy is primitive, with its rules of restriction, enlargement and composition, and is realized by automorphisms fixing every point outside U.
- III1: regular neighbourhoods are a relation, not a function. III3: the centre of D² is defined.
- IV1, IV2: the local models are written with standard objects and products instead of coordinates; corners are given a model.
- VI2: the surface obtained by moving across a ball is described by the rounding of IV2.
- VII1: the product structures of the slabs are compatible. VII2: vertical parts and critical pieces are literally products and models under these product structures (the strong reading); “thin” is replaced by “containing exactly one critical value”. VII3: reflections are id × τ.
- VIII1: the attaching regions on the side of the handles are stated, and the relative version (handle decompositions built on F × I for a surface F ⊑ ∂M) is added.
- D3.0 (order on I) and D3.17 (orientations) are new; D3.8 is reworded. T4.33 (collars between balls), used by D3.17, T4.34–T4.36 (handle decompositions) and Problem 7.9 (orientations) are added.

**Changes in Release Candidate 1.** Three principles that the proofs of the working draft used tacitly (its §4.14, readings (2)–(4)) are now part of the axioms, so that no axiom need be added after freezing: the compatibility of products with cutting and gluing (added to I3); the realization of an isotopy supported in U by an automorphism that is the identity outside U (added to II3); and the existence of a proper arc joining two boundary points of a connected surface (V1(d)). The naturality of gluing (the former reading (1)) is II2(c). The number of axioms remains 23.

**Relation to the working draft.** The Japanese working draft 「切り貼り幾何学の公理系 CP（草案 v0.2）」 is the research notebook of the project: it contains the proofs, the discussion of alternatives, and the checklists. This canonical text records statements only. Each theorem gives a reference to its proof in the working draft until the proof is transferred here. Where the two texts differ, this text is authoritative for numbering and wording.

**Language.** English is the canonical language of this text; a Japanese companion text follows the same numbering.

**License and citation.** © 2026 Makoto Ozawa. Released under the Creative Commons Attribution 4.0 International License (CC BY 4.0). Cite as: M. Ozawa, *CP: Cut-and-Paste Axioms for 3-Manifold Topology, Canonical Text, Version 1.0*, https://github.com/musubimeriron/cp-axioms. A DOI will be assigned at the time of freezing.

**Acknowledgments.** The text was prepared with the assistance of an AI system (Claude, Anthropic).

## 1. Language

**1.1 Background.** The background logic is many-sorted first-order logic, together with the theory of finite sets (finite families of objects and finite index sets) and the arithmetic of the integers (values of the Euler characteristic, numbers of components and of intersection points). No real numbers and no coordinates enter the language; the interval I is a primitive object characterized by axiom I1, not a set of real numbers.

**1.2 Primitive notions.**

| Symbol | Name | Governed by |
| --- | --- | --- |
| M, N, X, … | manifolds of dimension 0, 1, 2, 3 | I1, I2 |
| I, S¹, D², S², B³, S³ | standard objects | I1–I3, VI1, VII1 |
| X ⊑ M | X is a subobject of M | throughout |
| ∩, ∪, cl(M − X), int, ⊔, ∅ | operations on subobjects and manifolds | throughout |
| f(X), f｜X | image of a subobject under an isomorphism, restriction | I2 |
| X ≅ Y | isomorphism | throughout |
| ∂M | boundary | I2 |
| X × I, X × {t}, id × g | product with the interval, its levels, and the action of an automorphism g of I (dim X ≤ 2) | I3 |
| M｜F, F₊, F₋, q | cutting along a two-sided surface, the two copies, the identification | II1 |
| M ∪φ N, M/φ | gluing along boundary pieces, self-gluing | II2 |
| X ≃ Y | isotopy | II3 |
| X ≃\_U Y | isotopy supported in U | II3 |
| χ | Euler characteristic | II4 |
| N is a regular neighbourhood of X; written N(X) | regular neighbourhood (a relation) | III1–III3 |
| X ⋔ Y | transversality | IV1 |
| Sₜ, P\[a, b\], Φ\[a, b\] | level spheres, slabs and their product structures in the standard sweepout | VII1 |

**1.3 Conventions.** A *surface* is a manifold of dimension 2, a *curve* one of dimension 1. A subobject is *proper* if it meets the boundary exactly in its own boundary. A *ball* is a manifold isomorphic to B³, a *disk* one isomorphic to D², a *sphere* one isomorphic to S². “Supported in U” refers to the primitive relation ≃\_U of II3. All manifolds are compact; the word “compact” in the text is a reminder only. Composites are written g ∘ f (first f, then g). The points of I are ordered by D3.0, and (0, 1), \[a, b\] refer to that order. The symbol ⊔ denotes disjoint union. The empty manifold ∅ counts as a manifold of every dimension; N(∅) = ∅. For subobjects of M, the results of finitely many operations ∩, ∪ and cl(M − ·) are called **figures** of M. A figure need not be a manifold; it is a subobject when it is one, and a statement that uses a figure as a subobject assumes, or asserts, that it is one. Inclusion, disjointness and images under isomorphisms are defined for figures. Figures obey the rules of closed subsets: inclusion ⊂ is a partial order with least element ∅ and greatest element M; X ∩ Y is the largest figure contained in X and Y, and X ∪ Y the smallest containing both; ∩ and ∪ distribute over each other; cl(X − Y) is the smallest figure Z with X ⊂ Y ∪ Z, and it is empty exactly when X ⊂ Y. For a subobject A of M, the subobjects of A are the subobjects of M contained in A. ∅, M and ∂M are subobjects of M. Every statement of the form “there is an isotopy” refers to the primitive relation ≃ of II3; isotopy of maps is a defined notion (Definition D3.9). *Connected* and *component* are defined in D3.18. Unless stated otherwise, n denotes the dimension of the ambient manifold M.

## 2. The Axioms of CP₀

CP₀ consists of 23 axioms in eight groups. Their labels are frozen.

| Group | Name | Axioms | Character |
| --- | --- | --- | --- |
| I | Construction | I1–I3 | combinatorial |
| II | Cutting and gluing | II1–II4 | combinatorial |
| III | Regular neighbourhoods | III1–III3 | local |
| IV | General position | IV1–IV2 | local |
| V | Dimension two | V1–V2 | global facts in low dimension |
| VI | Balls | VI1–VI5 | local and global facts in dimension three |
| VII | Sweepouts | VII1–VII3 | global, dynamic |
| VIII | Finiteness | VIII1 | Archimedean |

### I. Construction

**I1 (Dimension and finiteness).** Every manifold has finitely many components. A 0-manifold is a disjoint union of finitely many points. A connected 1-manifold is isomorphic to I or to S¹. The interval I has an automorphism τ that exchanges its endpoints and fixes exactly one interior point m. For an interior point p of I, I｜p consists of two arcs, one containing each endpoint of I. The standard objects pt, I, S¹, D², S², B³, S³ are connected and have dimensions 0, 1, 1, 2, 2, 3, 3.

**I2 (Boundary).** The boundary ∂M of an n-manifold M is an (n−1)-manifold with ∂∂M = ∅ (∂M = ∅ if n = 0), and ∂(M ⊔ N) = ∂M ⊔ ∂N. For the standard objects, ∂I is two points, ∂D² ≅ S¹, ∂B³ ≅ S², and ∂S¹ = ∂S² = ∂S³ = ∅. An isomorphism f : M → N carries subobjects of M to subobjects of N, preserving ⊑, ∩, ∪, closures of complements and dimension; it carries ∂M onto ∂N; and for X ⊑ M it restricts to an isomorphism f｜X : X → f(X).

**I3 (Product with the interval).** For a manifold X of dimension n ≤ 2 there is an (n+1)-manifold X × I, and each level X × {t} is a subobject of it. Its boundary is the union of X × {0}, ∂X × I and X × {1}; moreover D² ≅ I × I and B³ ≅ D² × I. The product is functorial: if X′ ⊑ X then X′ × I ⊑ X × I; for a subinterval J of I, X × J ⊑ X × I; and an isomorphism h : X → Y induces an isomorphism h × id : X × I → Y × I with (h × id)(G × J) = h(G) × J for every G ⊑ X and every subinterval J (in particular it carries each X × {t} to Y × {t}). For an automorphism g of I there is an automorphism id × g of X × I carrying each X × {t} to X × {g(t)}. The product is compatible with cutting and gluing: if Y ⊑ X is two-sided of codimension one, then (X × I)｜(Y × I) ≅ (X｜Y) × I, level by level; and for a gluing X ∪φ X′ of manifolds of dimension at most two, (X ∪φ X′) × I is isomorphic, level by level, to (X × I) ∪(φ × id) (X′ × I).

### II. Cutting and gluing

**II1 (Cutting).** Let F ⊑ M be a two-sided (III2) proper subobject of codimension one. There are a manifold M｜F, two copies F₊, F₋ of F in its boundary and an isomorphism q : F₊ → F₋, such that M is isomorphic to M｜F glued by q. A subobject of M that is transverse to F (IV1) or disjoint from F induces a subobject of M｜F. Conversely, let Y be a proper subobject of M｜F of positive codimension such that ∂Y is transverse to ∂F₊ ∪ ∂F₋ in ∂(M｜F) and q carries Y ∩ F₊ onto Y ∩ F₋; then Y is induced by a unique subobject of M transverse to F. The labels + and − are a choice on each component of F: exchanging the two copies of a component, and q with q⁻¹ on it, gives the same cutting. Cutting is natural: an isomorphism of pairs f : (M, F) → (M′, F′) induces an isomorphism g : M｜F → M′｜F′ that carries the subobject induced by X to the one induced by f(X), carries F₊ ∪ F₋ to F′₊ ∪ F′₋, and is compatible with the identifications: for each component S of F, with S′ = f(S), either g carries S₊, S₋ to S′₊, S′₋ and g ∘ q = q′ ∘ g on S₊, or g carries S₊, S₋ to S′₋, S′₊ and g ∘ q = q′⁻¹ ∘ g on S₊.

**II2 (Gluing).** Let M, N be n-manifolds, A ⊑ ∂M and B ⊑ ∂N compact (n−1)-submanifolds, and φ : A → B an isomorphism. (a) *Existence.* There is an n-manifold M ∪φ N containing M and N as subobjects, whose intersection is A = B identified by φ. (b) *Isotopy invariance.* If φ ≃ φ′ (Definition D3.9), there is an isomorphism M ∪φ N ≅ M ∪φ′ N preserving M and N. (c) *Naturality.* If isomorphisms f : M → M′ and g : N → N′ satisfy f(A) = A′ and g(B) = B′, there is an isomorphism M ∪φ N ≅ M′ ∪φ′ N′ extending f and g, where φ′ = g ∘ φ ∘ f⁻¹ : A′ → B′. (d) *Inverse to cutting.* A is a two-sided proper subobject of M ∪φ N, (M ∪φ N)｜A = M ⊔ N, the two copies of II1 are A and B, and the identification q is φ (for the choice of labels A = A₊). When N = M and A, B are disjoint (self-gluing), M/φ exists and the corresponding statements (a)–(d) hold; in (c), f : M → M′ carries A, B to A′, B′ and φ′ = f ∘ φ ∘ f⁻¹; in (d), (M/φ)｜A = M.

**II3 (Commutativity and isotopy invariance).** For disjoint two-sided proper subobjects F and G of codimension one, (M｜F)｜G ≅ (M｜G)｜F, where G and F are regarded as subobjects of M｜F and M｜G (II1). Isotopy ≃ and, for each figure U of M, isotopy ≃\_U supported in U are equivalence relations on the subobjects of M. X ≃\_U Y implies X ≃\_V Y for U ⊑ V, and ≃\_M is ≃. If X ≃\_U Y and Y ≃\_V Z, then X ≃\_{U∪V} Z. If X ≃\_U Y, there is an automorphism h of M with h(X) = Y and h(p) = p for every point p of cl(M − U). The isotopy is said to **fix** Z ⊑ M (pointwise) if h can be chosen so that, in addition, h(p) = p for every point p of Z; this is the meaning of “fixing” in III1, IV1 and VII2. In particular (by II1), if X ≃ Y then M｜X ≅ M｜Y, preserving the correspondence of components and of boundary copies.

**II4 (Euler characteristic).** There is an isomorphism-invariant integer-valued function χ with χ(∅) = 0, χ(pt) = 1, χ(X × I) = χ(X), and the additivity χ(M ∪φ N) = χ(M) + χ(N) − χ(A), χ(M/φ) = χ(M) − χ(A).

### III. Regular neighbourhoods

**III1 (Existence and uniqueness).** Being a regular neighbourhood is a relation between subobjects N and X of M; N(X) denotes any regular neighbourhood of X. For every subobject X ⊑ M there is a regular neighbourhood N(X) ⊑ M, of the dimension of M, with X ⊂ int N(X); here, also when X meets ∂M, this means X ∩ cl(M − N(X)) = ∅. Regular neighbourhoods can be taken arbitrarily small: every figure U of M with X ∩ cl(M − U) = ∅ contains a regular neighbourhood of X. Any two regular neighbourhoods N, N′ contain a third one in N ∩ N′, and N, N′ are isotopic by an isotopy fixing X.

**III2 (Local models).** Regular neighbourhoods are isomorphic to the following models.

- *Two-sidedness.* A proper subobject F ⊑ M of codimension one is **two-sided** if (N(F), F) ≅ (F × I, F × {m}) with N(F) ∩ ∂M = ∂F × I; then cl(M − N(F)) ≅ M｜F (II1). A connected F that is not two-sided is **one-sided**.
- *Dimension one* (M a curve). A point p of int M: (N(p), p) ≅ (I, m). A point of ∂M: (N(p), p) ≅ ([m, 1], m) with N(p) ∩ ∂M = {m}. In particular every interior point of a curve is two-sided.
- *Dimension two* (M a surface). A point p of int M: N(p) ≅ D². A point of ∂M: N(p) ≅ D² with N(p) ∩ ∂M an arc. A proper arc α: (N(α), α) ≅ (I × I, {m} × I) with N(α) ∩ ∂M = I × ∂I; in particular proper arcs are two-sided. A simple closed curve c in int M: N(c) is an annulus or a Möbius band; in the first case (N(c), c) ≅ (c × I, c × {m}) and c is two-sided.
- *Dimension three.* A point p of int M: N(p) ≅ B³. A point of ∂M: N(p) ≅ B³ with N(p) ∩ ∂M ≅ D². A proper arc α: (N(α), α) ≅ (D² × I, {0} × I) with N(α) ∩ ∂M = D² × ∂I. A proper surface F: N(F) has an I-bundle structure (D3.14) whose base is F, F being the union of the middle levels φₖ(Dₖ × {m}), and N(F) ∩ ∂M is the part of the bundle over ∂F. If F is one-sided, its **frontier** F̃ = cl(∂N(F) − ∂M) is connected, it is the horizontal boundary of the I-bundle, and χ(F̃) = 2χ(F). For a subsurface G ⊑ ∂M, there is an isomorphism N(G) ≅ G × I carrying N(G) ∩ ∂M onto G × {0} (a **collar**), and cl(M − N(G)) ≅ M; if ∂G = ∅, then N(G) ∩ ∂M = G. In general N(G) ∩ ∂M is a regular neighbourhood of G in ∂M; an automorphism of M carries it onto G, which gives a collar meeting ∂M exactly in G.

**III3 (Neighbourhoods of loops, compatibility with surfaces).** Let 0 = (m, m) be the centre of D² = I × I (I3). For an automorphism φ of D² fixing 0, let Vφ be D² × I with D² × {1} glued to D² × {0} by φ, and call the image of {0} × I its core. V(id) is the **solid torus**. (a) For a simple closed curve c in int M there is φ with (N(c), c) ≅ (Vφ, core). Moreover N(c) is isomorphic to V(id) or to V(ρ), where D² = I × I, 0 = (m, m) and ρ = id × τ is the reflection in the diameter I × {m}; V(ρ) is the **solid Klein bottle**. (b) If c lies in int F for a surface F ⊑ M, the isomorphism of (a) can be chosen so that N(c) ∩ F = N(c; F) corresponds to J × I/φ, where J is a proper arc of D² through 0 with φ(J) = J. If F is two-sided, N(c) ∩ F is two-sided in N(c).

### IV. General position

**IV1 (Transversality).** *Definition.* Subobjects X, Y ⊑ M of positive codimension are **transverse** (X ⋔ Y) if X ∩ Y is empty, or if X ∩ Y is a proper subobject of both X and Y of dimension dim X + dim Y − n ≥ 0 (n = dim M) and every point p of X ∩ Y has a regular neighbourhood N for which (N, X ∩ N, Y ∩ N) is isomorphic to one of the following models, up to the order of X and Y, where B³ = (I × I) × I: two surfaces, (B³, (I × {m}) × I, ({m} × I) × I); a surface and a curve, (B³, (I × I) × {m}, {(m, m)} × I); two curves in a surface, (I × I, I × {m}, {m} × I). At a point of ∂M, where only two surfaces can meet, the model of two surfaces is used with the last factor I replaced by \[m, 1\] and ∂M ∩ N corresponding to the level {m}. *Axiom.* Let X, Y ⊑ M be **proper** subobjects of positive codimension, and let U ⊑ M be a subobject of dimension n with X ∩ Y ∩ cl(M − U) = ∅ (for example U = M; or U = N(X ∩ Y) if X ∩ Y is a subobject). Then X can be moved by an isotopy supported in U so that X and Y are transverse. If ∂X and ∂Y are already transverse in ∂M, the isotopy can be taken to fix ∂M pointwise. If X and Y are already transverse near a figure Z of M, the isotopy can be taken to fix a neighbourhood of Z pointwise (relative version). In particular, two transverse surfaces in a 3-manifold meet in finitely many disjoint circles and arcs proper in both, a surface and a curve meet in finitely many points, and two curves in a 3-manifold are disjoint. *Version relative to a curve* (n = 3). A figure P of M is **stratified** if there are figures P₀ ⊂ P₁ ⊂ P, P₀ a finite set of points, such that every point of (P₁ − P₀) ∩ int M has a regular neighbourhood N with (N, P ∩ N, P₁ ∩ N) ≅ (D² × I, G × I, {0} × I), where G consists of finitely many arcs (possibly none) joining the centre 0 of D² to ∂D² and disjoint otherwise, together with 0, and every point of (P − P₁) ∩ int M has one with (N, P ∩ N) ≅ (D² × I, D² × {m}). Let X ⊂ int M be a surface, a curve or a finite set of points, let C ⊑ X be a subobject of dimension less than dim X with ∂X ⊂ C, and suppose that C is disjoint from P₁ and that C crosses P − P₁ as in the model of a surface and a curve (if C is a curve) or is disjoint from P (if C is finite). Let Z be a figure of M of dimension at most one with Z ∩ X ⊂ C. Then X can be moved by an isotopy fixing C and Z pointwise so that X ∩ P₀ = ∅; X ∩ P₁ is finite, is empty if dim X ≤ 1, and (N, P ∩ N, X ∩ N) ≅ (D² × I, G × I, D² × {m}) at each of its points; X and P − P₁ are transverse at the points of X − ∂X, and disjoint if dim X = 0; and if X is a surface, X ∩ P is, away from P₁, a curve in X whose ends are the points of ∂X ∩ P. For n = 2, let X be an arc in the interior of a surface M and P a union of finitely many curves and points of M; then X can be moved by an isotopy fixing ∂X so that X ∩ P is finite.

**IV2 (Rounding corners; product neighbourhoods of disks).** (a) Let C be a simple closed curve in int M or a proper arc of M, and let P, Q ⊑ M be surfaces with P ∩ Q = C ⊂ ∂P ∩ ∂Q. They **form a corner** along C if every point p of C has a regular neighbourhood N with (N, P ∩ N, Q ∩ N) ≅ (B³, ({m} × \[m, 1\]) × I, (\[m, 1\] × {m}) × I), B³ = (I × I) × I, so that C ∩ N corresponds to {(m, m)} × I; at a point of ∂M the last factor I is replaced by \[m, 1\], with ∂M ∩ N corresponding to the level {m}. If P, Q form a corner along C, there are a regular neighbourhood N(C) with (P ∪ Q) ∩ N(C) ≅ C × I and a surface R that agrees with P ∪ Q outside N(C) and satisfies R ∩ N(C) ≅ C × I. For given N(C), R is unique up to isotopy supported in N(C); R is the **rounding** of P ∪ Q. For several curves C the rounding is made along each of them. The same holds for two curves in a surface meeting in a common endpoint; and the rounding of a union of subobjects of dimension n along corners of its boundary is the subobject bounded by the rounded boundary. (b) Let F ⊑ M be a surface and D ⊑ M a disk whose interior is disjoint from F ∪ ∂M. If D meets F in one of the following types, where ∂D ⊂ int F in the interior type, and F is proper and α is a proper arc of F in the boundary type, there is an arbitrarily small product neighbourhood N = D × I, with D = D × {m}, as in the table; the junctions are standard corners (in the boundary type, corners in a half-space).

| Type | How D meets F | N ∩ F | N ∩ ∂M |
| --- | --- | --- | --- |
| interior | D ∩ F = ∂D, D ∩ ∂M = ∅ | ∂D × I | ∅ |
| boundary | ∂D = α ∪ β (arcs sharing only their endpoints), D ∩ F = α, D ∩ ∂M = β | α × I | β × I |

### V. Dimension two

**V1 (Jordan–Schoenflies).** (a) For a simple closed curve c in S², S²｜c consists of two disks. (b) For a proper arc α of D², D²｜α consists of two disks. (c) A simple closed curve in int D² cuts D² into a disk and an annulus. (d) Any two distinct points of the boundary of a connected surface are joined by a proper arc.

**V2 (Classification of surfaces).** The isomorphism class of a compact connected surface is determined by the triple: orientability (containing no Möbius band), χ, and the number b of boundary components. A triple occurs if and only if either the surface is orientable, χ ≤ 2 − b and χ ≡ b (mod 2), or it is non-orientable and χ ≤ 1 − b. In particular a sphere is the only closed connected surface with χ = 2, a disk the only connected surface with χ = 1 and b = 1, and an orientable surface with b = 1 has χ = 1 or χ ≤ −1.

### VI. Balls

**VI1 (Gluing balls).** For balls B, B′, disks D ⊑ ∂B, D′ ⊑ ∂B′ and an isomorphism φ : D → D′, B ∪φ B′ ≅ B³. Two copies of B³ glued along their whole boundaries give S³.

**VI2 (Moving across a ball).** Let F ⊑ M be a surface and C ⊂ int M a ball with ∂C = D₁ ∪ D₂ (two disks with common boundary), F ∩ C = D₁ and D₁ ⊂ int F. Then there is a ball C′ ⊂ N(C) with C ⊂ C′ and ∂C′ = D₁⁺ ∪ D₂′ (two disks with common boundary) such that F ∩ C′ = D₁⁺, D₁ ⊂ int D₁⁺ and D₂′ ∩ C = ∅ (D₂′ is a parallel copy of D₂ outside C), and F ≃\_{N(C)} F′, where F′ is the rounding (IV2(a)) of cl(F − D₁⁺) ∪ D₂′. In particular F′ agrees with F outside N(C) and is disjoint from C. The same holds for a curve α and a disk E ⊂ int M with ∂E = α₁ ∪ α₂ (arcs sharing their endpoints), α ∩ E = α₁ and α₁ ⊂ int α, where M has dimension two or three.

**VI3 (Moving across a half-ball).** If a proper surface F ⊑ M and a ball C ⊑ M satisfy C ∩ ∂M = D₀, ∂C = D₀ ∪ D₁ ∪ D₂ (three disks with disjoint interiors) and F ∩ C = D₁, then there is a ball C′ ⊂ N(C) with C ⊂ C′ and ∂C′ = D₀′ ∪ D₁⁺ ∪ D₂′ (three disks with disjoint interiors, D₀′ = C′ ∩ ∂M) such that F ∩ C′ = D₁⁺ ⊃ D₁ and D₂′ ∩ C = ∅, and F ≃\_{N(C)} F′, where F′ is the rounding of cl(F − D₁⁺) ∪ D₂′. In particular F′ is proper, agrees with F outside N(C) and is disjoint from C.

**VI4 (Uniqueness of balls).** Any two balls in the interior of a connected M are isotopic. Relative version: if B, B′ ⊑ M are balls with B ∩ ∂M and B′ ∩ ∂M disks lying in the same component of ∂M, then B ≃ B′.

**VI5 (Cone extension).** For n = 2, 3, every automorphism of ∂Bⁿ extends to an automorphism of Bⁿ (B² = D²).

### VII. Sweepouts

**VII1 (Standard sweepout).** S³ has two points s, n (poles) and a family of subobjects Sₜ (level spheres) indexed by t ∈ (0, 1), with each Sₜ ≅ S² and Sₛ ∩ Sₜ = ∅ for s ≠ t. For a < b in (0, 1), S³｜(S(a) ∪ S(b)) consists of a ball Bₐ containing s, a slab P\[a, b\], and a ball Bᵇ containing n, and there is an isomorphism Φ\[a, b\] : P\[a, b\] → S² × \[a, b\] carrying Sₜ to S² × {t}. These isomorphisms are compatible: for a ≤ a′ < b′ ≤ b, Φ\[a′, b′\] is the restriction of Φ\[a, b\]. A product F × I is swept out by its levels F × {t}, with the identity as product structure, and a ball Bₜ by the levels Sₛ (s < t), with the restrictions of the Φ\[a, b\].

**VII2 (Morse-type general position).** Consider the sweepout of S³, of a ball Bₜ, or of F₀ × I, where F₀ is a compact connected orientable surface (VII1), and let L denote the level surface: S² for S³ and Bₜ, F₀ for F₀ × I; slabs are read as L × \[a, b\] through the product structures of VII1. An **admissible family** is a subobject F whose components are: in S³ and in int Bₜ, closed surfaces and simple closed curves; in Bₜ, also proper surfaces and proper arcs with boundary in ∂Bₜ; in F₀ × I, closed surfaces and simple closed curves in the interior and proper surfaces and proper arcs with boundary in F₀ × ∂I. No orientability of the components of F is assumed. Every admissible family can be isotoped into **general position with respect to the sweepout**, by an isotopy fixing a neighbourhood of ∂Bₜ, resp. of F₀ × ∂I, if F is already vertical there: F avoids the poles and has finitely many critical values t₁ < … < tₖ; for non-critical t, F ⋔ (level t); if \[a, b\] contains no critical value, F ∩ (L × \[a, b\]) = G × \[a, b\] for a subobject G ⊑ L (**vertical**); on an interval \[a, b\] containing exactly one critical value m, with a < m < b, F ∩ (L × \[a, b\]) = (G × \[a, b\]) ∪ Q, where G ⊑ L and Q is a critical piece of VII3 with critical level m, disjoint from G × \[a, b\]; and near ∂Bₜ, resp. near F₀ × ∂I, F is vertical.

**VII3 (Models of critical pieces).** Let L be S² or F₀ as in VII2, let a < m < b, and identify \[a, b\] with I. A **critical piece** in L × \[a, b\] is one of the following, or its image under the reflection id × τ (I3):

- **minimum:** for a disk E ⊂ L, the disk ∂(E × \[m, b\]) − E × {b};
- **arc minimum:** for an arc J ⊂ L, the arc ∂(J × \[m, b\]) − J × {b};
- **saddle:** a connected surface Q ⊂ L × \[a, b\] for which there is a disk D ⊂ L such that Q ∩ (cl(L − D) × \[a, b\]) = C₀ × \[a, b\] for a 1-manifold C₀ ⊑ cl(L − D), and an isomorphism h : D → D₀ such that h × id (I3) carries Q ∩ (D × \[a, b\]) onto the **local saddle** Y ∩ (D₀ × \[a, b\]). The local saddle is defined in S² × \[a, b\]: E₁, E₂ ⊂ S² are disjoint disks; β ⊂ S² is a **band**, a disk with an isomorphism β ≅ I × I such that β ∩ (E₁ ∪ E₂) = ({0} × I) ∪ ({1} × I), {0} × I ⊂ ∂E₁ and {1} × I ⊂ ∂E₂; E₃ is the rounding (IV2(a)) of E₁ ∪ β ∪ E₂; R is the rounding of (E₃ × \[m, b\]) ∪ ((E₁ ⊔ E₂) × \[a, m\]); Y = ∂R − (E₁ × {a} ∪ E₂ × {a} ∪ E₃ × {b}) is the **standard saddle** (a pair of pants); and D₀ ⊂ S² is a disk with β ⊂ int D₀ that meets each Eᵢ (i = 1, 2) in a disk cut off from D₀ by a single proper arc ∂Eᵢ ∩ D₀ of D₀; then ∂E₃ ∩ D₀ consists of two proper arcs of D₀ with the same four endpoints.

A saddle is thus determined by its band: below the critical level its level curves are those of C₀ together with the two arcs of ∂(E₁ ∪ E₂) ∩ D₀ transported to D by h⁻¹, above it those of C₀ together with the two arcs of ∂E₃ ∩ D₀ transported by h⁻¹. The model is local; the level curves through a saddle need not bound disks in L, and in F₀ × I the band may join a curve to itself from opposite sides (a twisted saddle). In sphere levels every saddle has the global form of the standard saddle (Theorem T4.37).

### VIII. Finiteness

**VIII1 (Finite handle decomposition).** Every 3-manifold is obtained from finitely many balls (0-handles) by successively gluing balls (handles) D² × I: along D² × ∂I to two disjoint disks in the boundary (1-handles), along ∂D² × I to an annulus in the boundary (2-handles), or along the whole boundary to a sphere component of the boundary (3-handles). More generally, for a surface F ⊑ ∂M, M is obtained from F × I, in which F × {0} corresponds to F, and finitely many balls by gluing 1-, 2- and 3-handles in the same way to the rest of the boundary (relative handle decomposition).

## 3. Basic Definitions

Definitions are numbered D3.0, D3.1, …; the reference in brackets is to the working draft v0.2.

**D3.0 (Order on I)** \[RC2\]. Call the endpoints of I 0 and 1. For points s ≠ t of I, write s < t if s = 0, or t = 1, or s, t are interior and s lies in the component of I｜t containing 0. For s < t, \[s, t\] denotes the arc in I whose boundary is {s, t} (it is unique); (0, 1) denotes the set of interior points of I. The names 0 and 1 are a choice, exchanged by τ; no statement depends on it.

**D3.1 (Essential curves and arcs)** \[Def. 3.1\]. A two-sided simple closed curve c in the interior of a surface F is **inessential** if some component of F｜c is a disk whose boundary is a copy of c; otherwise it is **essential**. A one-sided simple closed curve is essential. A proper arc α (two-sided by III2) is inessential if some component of F｜α is a disk whose boundary is a copy of α together with an arc of ∂F; otherwise it is essential.

**D3.2 (Disk surgery, compression)** \[Def. 3.2\]. If a disk D meets a surface F in one of the types of IV2(b), the surface F(D) obtained by replacing N ∩ F by D × ∂I (corners rounded by IV2(a)) is the **surgery** of F along D. In the interior type with ∂D essential in F, D is a **compressing disk** and F(D) the **compression**.

**D3.3 (Boundary compression)** \[Def. 3.3\]. In the boundary type with α essential in F, D is a **boundary-compressing disk** and F(D) the **boundary compression**; χ(F(D)) = χ(F) + 1.

**D3.4 (Incompressible and essential surfaces)** \[Def. 3.4, 4.23a\]. Let F ⊑ M be a connected two-sided proper surface that is neither a sphere nor a disk. F is **incompressible** if it has no compressing disk (D3.2), and **boundary incompressible** if it has no boundary-compressing disk (D3.3). F is **boundary parallel** if there is a subobject R ⊑ M and an isomorphism (R, F) ≅ (F × I, F × {0}) carrying R ∩ ∂M onto (F × {1}) ∪ (∂F × I). An incompressible, boundary incompressible surface that is not boundary parallel is **essential**. A component T of ∂M (not a sphere) is **compressible** if some proper disk D ⊑ M has ∂D ⊂ T essential in T; otherwise T is **incompressible**. For a one-sided F these words refer to its frontier F̃ (III2) in the exterior cl(M − N(F)) (working draft, Def. 4.23a).

**D3.5 (Irreducibility)** \[Def. 3.5\]. M is **irreducible** if every sphere in M bounds a ball, and **boundary irreducible** if every component of ∂M other than a sphere is incompressible.

**D3.6 (Knots)** \[Def. 3.6\]. A **knot** is a simple closed curve K in S³; its **exterior** is E(K) = cl(S³ − N(K)). Two knots are **equivalent** if they are isotopic (≃, II3). Moving an arc of K across a disk (VI2, version for curves) is an isotopy; that such moves generate the equivalence is Problem 7.11.

**D3.7 (Complexity)** \[Def. 3.7\]. c(F) = Σ (2 − χ(Fᵢ))², summed over the components Fᵢ that are neither spheres nor disks. Compression strictly decreases c.

**D3.8 (Orientability)** \[Def. 3.8\]. A **Möbius band** is a connected surface with χ = 0 and one boundary component (any two are isomorphic by V2). A surface is **orientable** if it contains no Möbius band. A 3-manifold M is **orientable** if N(c) ≅ V(id) for every simple closed curve c in int M.

**D3.9 (Isotopy of isomorphisms)** \[Def. 4.65\]. Isomorphisms φ, φ′ : X → Y (dim X ≤ 2) are **isotopic** if there is an automorphism of X × I equal to the identity on X × {0} and to φ⁻¹ ∘ φ′ on X × {1}. This is the meaning of “isotopy class of φ” in II2.

**D3.10 (Mapping class groups)** \[Def. 4.66\]. Mod(X) is the set of isotopy classes of automorphisms of X; Iso(X, Y)/≃ the set of isotopy classes of isomorphisms X → Y. For A ⊑ ∂M, Aut(M, A) is the set of automorphisms of M carrying A to A, and r(M, A) : Aut(M, A) → Mod(A) the restriction. Classes in the image of r(M, A) are **extendable** to M.

**D3.11 (Handlebodies)** \[Def. 4.11\]. A **handlebody** of genus g is B³ with g 1-handles D² × I glued along D² × ∂I to 2g disjoint disks of the boundary. A family of g disjoint proper disks cutting it into a ball is a **meridian system**.

**D3.12 (Gluing graphs)** \[Def. 4.69\]. A **gluing graph** 𝒢 consists of a finite graph G (loops and multiple edges allowed), an n-manifold M(v) for each vertex, and for each edge e, with a chosen orientation from v to w, disjoint boundary pieces A(e) ⊑ ∂M(v), B(e) ⊑ ∂M(w) (all pieces at a vertex pairwise disjoint) and an isomorphism φ(e) : A(e) → B(e). Its total space X(𝒢) is obtained by ordinary gluing (II2) along the edges of a spanning forest and self-gluing along the remaining edges.

**D3.13 (Dual graph)** \[Prop. 4.72\]. For a family F of disjoint two-sided proper surfaces in M, the **dual graph** 𝒢(M, F) has the components of M｜F as vertices and, for each component S of F, an edge joining the components containing S₊ and S₋, labelled by q.

**D3.14 (I-bundles)** \[Def. 13.1\]. An **I-bundle structure** on a compact 3-manifold R is a finite family of blocks φₖ : Dₖ × I → Qₖ (Dₖ disks) covering R with disjoint interiors, glued in pairs along vertical rectangles φₖ(α × I) (α an arc of ∂Dₖ) by maps of the form (x, t) ↦ (f(x), t) or (f(x), 1 − t). It has horizontal boundary ∂ₕR, vertical boundary ∂ᵥR and base S; it is a **product I-bundle** if, after reversing some blocks, all gluings have the first form, and a **twisted I-bundle** otherwise.

**D3.15 (Parallel surfaces)** \[Def. 13.3\]. Two components Sᵢ, Sⱼ of a surface are **parallel** if some R ⊑ M is a product I-bundle with ∂ᵥR = ∅ and ∂ₕR = Sᵢ ∪ Sⱼ.

**D3.16 (Normal surfaces)** \[Def. 12.5, 12.7\]. For a regular handle decomposition ξ (D3.23), a closed surface F ⊂ int M is **normal** if it misses the 3-handles, meets each 2-handle in core disks, meets each cocore in normal arcs, and meets each inflated 0-handle in disks whose boundaries are normal curves crossing each bridge at most once.

**D3.17 (Orientations)** \[RC2\]. An automorphism of S¹ **preserves orientation** if it preserves direction (D3.19); an automorphism of S² preserves orientation if it is isotopic to the identity (D3.9). Let M be a connected surface (resp. 3-manifold) and n = 2 (resp. 3). A **chart** of M is an isomorphism e from Bⁿ onto a disk (resp. ball) in int M. If e(Bⁿ) ⊂ int e′(Bⁿ), the region R = cl(Bⁿ − e′⁻¹e(Bⁿ)) is a product ∂Bⁿ × I with ∂Bⁿ = ∂Bⁿ × {1} (Theorem T4.33 below); reading the inner boundary through e′⁻¹e and the product gives an automorphism of ∂Bⁿ, and e, e′ are **directly coherent** if it preserves orientation. **Coherence** is the equivalence relation generated by direct coherence. An **orientation** of M is a coherence class of charts. That there are exactly two classes when M is orientable (D3.8) and one otherwise is Problem 7.9.

**D3.18 (Connectedness and components)** \[§1\]. A manifold M is **connected** if it is non-empty and not isomorphic to N₁ ⊔ N₂ with N₁, N₂ non-empty. By I1, M ≅ M₁ ⊔ … ⊔ M_k with each Mᵢ connected; the Mᵢ, regarded as subobjects, are the **components** of M, and #M = k. A subobject is connected if it is connected as a manifold.

**D3.19 (Directions)** \[Def. 4.47\]. A **direction** of an arc a is an ordering of its two endpoints. For a non-empty finite set X of points of a circle C, a direction of C relative to X is a choice of directions of the arcs of C｜X such that at each point of X the end of one arc meets the start of the other; two such choices are identified when they agree on a common refinement. A circle has exactly two directions (working draft, Lemma 4.48). An isomorphism between circles **preserves direction** if it carries one chosen direction to the other, and this does not depend on the choice.

**D3.20 (Checkerboard colourings)** \[Def. 4.16\]. For a family G of disjoint closed surfaces in M, a **checkerboard colouring** is an assignment of two colours to the components of cl(M − N(G)) such that, for every component of G, the components adjacent to its two sides have different colours.

**D3.21 (Reducing systems)** \[Def. 4.32\]. **Puncturing** a connected W removes the interior of a ball in int W (well defined by VI4); P^a(W) denotes a punctures. W ≈ W′ if P^a(W) ≅ P^b(W′) for some a, b ≥ 0. W is a **punctured 3-sphere** if W ≈ S³, and **punctured irreducible** if it is not a punctured 3-sphere and every sphere in int W cuts W into two components, one of which is a punctured 3-sphere. A **reducing system** of M is a family 𝒮 of disjoint spheres in int M such that every component of M｜𝒮 is a punctured 3-sphere or punctured irreducible; the multiset of ≈-classes of the punctured irreducible components is the set of **irreducible factors** of 𝒮.

**D3.22 (Reeb graph and saddle types)** \[Lem. 4.7a, §4.13\]. For a closed surface F in general position with respect to a sweepout with sphere levels, the **Reeb graph** has the critical pieces as vertices and the vertical annuli between consecutive critical values as edges. A saddle with boundary circles C₁, C₂ (on the same side) and C₃ has **type** I, II, III or IV according as none of C₁, C₂, C₃ is essential in F; exactly one of C₁, C₂ and C₃ are essential; C₁ and C₂ are essential and C₃ is not; or all three are essential. The **genus** of a closed connected orientable surface F is 1 − χ(F)/2.

**D3.23 (Handle decompositions and normal curves)** \[Def. 12.1, 12.2, 12.5\]. A handle decomposition of a compact surface P consists of 0-handles (disks), 1-handles b ≅ I × J attached along ∂I × J, and 2-handles (disks) attached along their whole boundary. A closed 1-manifold in int P is **normal** if it misses the 2-handles, meets each 1-handle in arcs running from one end to the other, and meets each 0-handle in arcs joining distinct attaching arcs. For a handle decomposition ξ of a 3-manifold (VIII1), the **inflated 0-handles** B⁺ are the components of H⁰ ∪ H¹ cut along all cocores D² × {½} of the 1-handles; ξ is **regular** if each attaching annulus of a 2-handle meets each cocore only in arcs crossing it transversely, and each attaching circle meets some cocore. The **islands**, **bridges** and **lakes** of ∂B⁺ are the cocore copies, the rectangles cut from the attaching annuli, and the rest. The number of normal disk types in B⁺ (D3.16) is denoted t(B⁺), and K(ξ) = 2 Σ t(B⁺) + 2h₂(ξ), where h₂(ξ) is the number of 2-handles.

**D3.24 (Mapping tori)** \[Prop. 4.73\]. For a surface F and an automorphism μ of F, the **mapping torus** of μ is (F × I)/μ, the self-gluing of F × I along F × {1} → F × {0} given by μ; μ is its **monodromy**.

## 4. Principal Theorems of CP₀

Theorems are numbered T4.1, T4.2, …. For each we give the place of the proof in the working draft and the axioms it uses, including those used in lemmas of the working draft that are not numbered here; theorems used are listed separately. All proofs are in the working draft and are under verification; the checklist of the working draft records the points still to be checked. A theorem is moved to the status *verified* only after its proof has been transferred to this text.

### 4.0 Known gaps

The proofs of the following theorems in the working draft v0.2 have gaps that are identified and not yet closed. The other theorems carry only the routine points of the checklist.

| Theorem | Gap | Place |
| --- | --- | --- |
| T4.8 | the local model near the curve c in the disk exchange | draft §7 |
| T4.16 | Lemma 4.25 (a horizontally parallel piece cobounds a product) needs the product structure, expected from the vertical I-bundle structure and T4.30; Lemmas 4.26, 4.27 are sketched; the case analysis of Lemma 4.29 must be rechecked with the local saddles of RC3 (its closed case is added in v0.2) | draft §4.10 |
| T4.27, T4.28 | T4.36; the exceptional case of (R2) in Lemma 12.6; monotonicity of the complexity in Theorem 12.10; Lemma 12.9 | draft §12.4 |
| T4.31 | Lemma 13.5(a), Lemma 13.2(a) | draft §13.4 |
| T4.33–T4.36 | proofs to be written (T4.33 is sketched in v0.2, §4.15) | — |

### 4.1 Elementary cut-and-paste

**T4.1** \[Prop. 4.1\] A connected two-sided closed surface cuts a connected manifold into at most two components. *Axioms:* I1, II1.

**T4.2 (Innermost circle)** \[Lem. 4.2\] Let Σ be a sphere or a disk and C a non-empty finite family of disjoint simple closed curves in int Σ. Some c ∈ C bounds a disk Δ ⊂ Σ with int Δ ∩ C = ∅; the same holds relative to any subfamily. *Axioms:* I1, IV1, V1.

**T4.3 (Outermost arc)** \[Lem. 4.3\] Let D be a disk and A a non-empty finite family of disjoint proper arcs. Some α ∈ A cuts off a disk Δ ⊂ D with ∂Δ = α ∪ β, β ⊂ ∂D, Δ ∩ A = α. *Axioms:* I1, IV1, V1.

### 4.2 Spheres and balls

**T4.4 (Alexander)** \[Thm. 4.5\] Every sphere in S³ cuts S³ into two balls. *Axioms:* I1, I3, II1, II3, II4, III2, IV1, IV2, V1, V2, VI1, VI2, VI4, VII1–VII3. *Uses:* T4.1, T4.2, T4.37.

**T4.5** \[Cor. 4.6\] S³ and B³ are irreducible, and a proper disk cuts B³ into two balls. *Axioms:* III2, VI1. *Uses:* T4.4.

**T4.6** \[Thm. 4.8\] A connected closed surface in the interior of a ball that is not a sphere has a compressing disk in the ball. *Axioms:* I1, II4, IV1, IV2, V1, V2, VII1–VII3. *Uses:* T4.2, T4.37. (The ball is identified with Bₜ by an isomorphism; VI4 is not needed.)

**T4.7** \[Lem. 4.12\] A connected proper surface in a ball that is not a sphere and has no compressing disk is a disk. *Axioms:* II4, III2, V1, V2. *Uses:* T4.2, T4.6.

**T4.8** \[Thm. 4.9\] If M is irreducible, F ⊑ M a connected incompressible surface and S ⊂ int M a sphere, then F is isotopic to a surface disjoint from S. *Axioms:* III2, IV1, VI1, VI2.

**T4.9** \[Cor. 4.10\] If M is irreducible and F a connected incompressible surface, every component of M｜F is irreducible. *Axioms:* II1. *Uses:* T4.1, T4.6.

### 4.3 Handlebodies and orientability

**T4.10** \[Lem. 4.14\] Handlebodies are irreducible. *Axioms:* II1, II3, III2, IV1, IV2, V1, VI1, VI2. *Uses:* T4.2, T4.5.

**T4.11** \[Thm. 4.15\] In a handlebody, a connected two-sided proper surface that is not a sphere and has no compressing and no boundary-compressing disk is a disk. *Axioms:* II2–II4, III2, IV1, IV2, V1, V2, VI1, VI2.

**T4.12** \[Thm. 4.20\] Every family of closed surfaces in the interior of a handlebody admits a checkerboard colouring (D3.20); in particular a connected closed surface there is two-sided and separating. *Axioms:* II, III2, IV1, VII2.

**T4.13** \[Cor. 4.21e\] A 3-manifold is non-orientable if and only if some simple closed curve in its interior has a solid Klein bottle as neighbourhood. *Axioms:* I1, III3.

**T4.14 (Orientations of surfaces)** \[Thm. 4.57\] A connected surface has an orientation (an assignment of directions to the boundaries of disks satisfying the arc condition) if and only if it contains no Möbius band; it then has exactly two, determined by the value on one disk.

### 4.4 Essential surfaces

**T4.15 (Essential transversality)** \[Thm. 4.23\] In an irreducible, boundary irreducible M, two families of two-sided, incompressible, boundary incompressible surfaces (no spheres or disks) in minimal transverse position meet in curves and arcs essential in both. *Axioms:* IV1, VI2, VI3.

**T4.16 (Waldhausen, Prop. 3.1)** \[Thm. 4.31\] Let F be a compact connected orientable surface other than a sphere, and G ⊑ F × I a proper surface with ∂G ⊂ F × {1} whose components are disks or are incompressible and not spheres. Then each component Gᵢ is parallel into F × {1}: there are R ⊑ F × I and an isomorphism (R, Gᵢ) ≅ (Gᵢ × I, Gᵢ × {0}) carrying R ∩ ∂(F × I) onto (Gᵢ × {1}) ∪ (∂Gᵢ × I). *Axioms:* I3, IV1, IV2, VI2, VII1–VII3. *Uses:* T4.2, T4.10, T4.30. *Status:* see §4.0.

**T4.17 (Uniqueness of prime decomposition)** \[Thm. 4.37\] The irreducible factors of two reducing systems of M (D3.21) agree as multisets. *Axioms:* I3, III2, VI1, VI4, VII1.

### 4.5 Surfaces in S³

**T4.18** \[Thm. 4.41\] Every closed surface in S³ is orientable. *Axioms:* I3, II1–II4, III2, IV1, V1, VII1–VII3. *Uses:* T4.12 (in a ball), T4.14, T4.37.

**T4.19** \[Cor. 4.42\] S³ is orientable; the Klein bottle does not embed in S³. *Axioms:* III1, III3, V2, VI1. *Uses:* T4.18.

**T4.20 (Torus theorem in S³)** \[Thm. 4.43\] A connected closed surface in S³ with χ = 0 is a torus and bounds, on at least one side, an orientable handlebody of genus one. Moreover the side containing any compressing disk is such a handlebody. *Axioms:* II4, V2. *Uses:* T4.4, T4.6, T4.19.

**T4.21 (Saddle types and genus)** \[Thm. 4.46\] For a connected closed surface in S³ in general position with respect to the sweepout, the genus (D3.22) is read off from the types of its saddles: it is a sphere iff all saddles have type I; a torus iff there is no saddle of type IV and some saddle of type III; of genus at least two iff some saddle has type IV. *Axioms:* II4, V1, V2, VII2. *Uses:* T4.19, T4.37.

### 4.6 Balls, solid tori and mapping classes

**T4.22 (Realizing cell decompositions)** \[Thm. 4.59\] A combinatorial isomorphism between cell decompositions of the boundaries of two balls, extending given compatible isomorphisms on some edges and faces, is realized by an isomorphism of the balls. *Axioms:* VI5.

**T4.23** \[Cor. 4.60\] For a ball B and disjoint disks Δ₀, Δ₁ ⊑ ∂B, (B; Δ₀, Δ₁) ≅ (D² × I; D² × {0}, D² × {1}).

**T4.24 (Annulus lemma)** \[Lem. 4.61, Cor. 4.62–4.64\] An automorphism g of S¹ extends to S¹ × I as the identity on S¹ × {0} and g on S¹ × {1} iff g preserves direction (D3.19). Consequently Vφ ≅ V(id) or V(ρ) according as φ｜∂D² preserves or reverses direction; a genus-one handlebody is V(id) or V(ρ); and gluing a solid torus along an annulus meeting a meridian disk in one spanning arc does not change a manifold.

**T4.25 (Mapping classes and gluing)** \[Prop. 4.67, Cor. 4.68\] Mod(X) is a group, and M ∪φ N depends only on the double coset of φ under the extendable classes of M and N.

**T4.26 (Gluing graphs)** \[Thm. 4.70, Cor. 4.71, Prop. 4.72–4.73\] The total space of a gluing graph is independent of the spanning forest and of the order of gluing; it depends only on the orbit of the labels under the automorphisms of the vertices; χ(X(𝒢)) = Σ χ(M(v)) − Σ χ(A(e)); cutting and gluing graphs are inverse (dual graph); a cycle of products is a mapping torus (D3.24) determined by the conjugacy class of its monodromy. *Axioms:* II2(b)–(d), II3, II4.

### 4.7 Normal surfaces and finiteness

**T4.27 (Normalization in dimension two)** \[Thm. 12.3\] A closed 1-manifold in a surface with no component bounding a disk is isotopic to a normal curve system (D3.23); minimal weight implies normality. *Uses:* T4.36.

**T4.28 (Normalization in dimension three)** \[Thm. 12.10\] In an irreducible M with a regular handle decomposition (D3.23), a closed surface whose components are incompressible and not spheres is isotopic to a normal surface (D3.16). *Status:* see §4.0.

**T4.29 (Normal coordinates)** \[Prop. 12.11, Thm. 12.12\] Normal surfaces correspond to non-negative integer solutions of the compatibility conditions and matching equations, up to isotopy preserving the handle structure.

**T4.30 (Recognition of products)** \[Lem. 13.2\] A connected I-bundle with empty vertical boundary is a product S × I if its horizontal boundary is disconnected, and twisted otherwise.

**T4.31 (Kneser–Haken finiteness)** \[Thm. 13.7\] Let M be compact and irreducible with a regular handle decomposition ξ. If F = S₁ ∪ … ∪ Sₙ ⊂ int M is a disjoint union of closed surfaces, each two-sided, incompressible and not a sphere, no two parallel, then n ≤ K(ξ) + c(M), where K(ξ) is as in D3.23 and c(M) is the number of components of M. The proof uses no homology.

**T4.32 (Maximal families)** \[Cor. 13.8\] Families as in T4.31 extend to maximal ones; in particular maximal families of disjoint non-parallel incompressible tori exist.

**T4.33 (Collars between balls)** \[§4.15; proof sketched\]. If B, B′ are disks (resp. balls) with B ⊂ int B′, then cl(B′ − B) ≅ ∂B′ × I with ∂B′ = ∂B′ × {1} and ∂B = ∂B′ × {0}. (For balls this is the three-dimensional annulus theorem in its PL form. Sketch in the working draft v0.2: the collar of III2 gives an inner ball B₁ with cl(B′ − B₁) ≅ ∂B′ × I; VI4 moves B₁ to B, and II3 turns the isotopy into an automorphism of B′. *Axioms:* II3, III2, VI4.)

**T4.34 (Rearrangement of handles)** \[RC2; proof to be written\]. Every handle decomposition of VIII1 (absolute or relative) can be changed, by isotopies of the attaching regions, into one in which all 1-handles are attached before all 2-handles and all 2-handles before all 3-handles.

**T4.35 (Heegaard splittings)** \[RC2; proof to be written\]. Every closed connected 3-manifold M is the union of two handlebodies of the same genus along their common boundary: for a handle decomposition ordered as in T4.34, H⁰ ∪ H¹ and H² ∪ H³ are handlebodies, the second read through the dual handle decomposition. The relative version gives, for a connected M with ∂M ≠ ∅ and a surface F ⊑ ∂M, a decomposition of M into two compression bodies, one on F (F × I with 0- and 1-handles) and one on F′ = cl(∂M − F) (F′ × I with 0- and 1-handles, by the dual decomposition), along the rest of their boundaries; if F = ∅ or F′ = ∅, the corresponding compression body is a handlebody.

**T4.36 (Handle decompositions of surfaces)** \[RC2; proof to be written\]. Every compact surface has a handle decomposition by 0-, 1- and 2-handles (working draft, Definition 12.1); it is obtained from the standard surfaces of V2.

### 4.8 Saddles in sphere levels

**T4.37 (Global form of saddles)** \[Lem. 4.5b; new in RC3\] In the sweepout of S³ or of Bₜ, every saddle piece (VII3) is, up to the reflection id × τ, the standard saddle of VII3: there are disjoint disks E₁, E₂ ⊂ S² and a band β as in VII3 such that, with E₃ and R as there, the piece agrees with ∂R − (E₁ × {a} ∪ E₂ × {a} ∪ E₃ × {b}) up to the choice of roundings (IV2(a)). In particular it is a pair of pants that merges two level circles into one or splits one into two; no saddle in sphere levels is twisted. *Axioms:* I3, IV2, V1, V2. *Uses:* T4.14.

## 5. Layers and Walls

CP is organized in layers. The core CP₀ is to be frozen with Version 1.0; further layers add new notions and axioms on top of it and never change it. Each theorem is recorded with the smallest layer in which it is proved. Adding a layer is not a conservative extension: a layer may prove new statements in the language of CP₀ (for example the existence of hierarchies), and this is exactly what the record measures.

- **CP₀ (core).** The 23 axioms of Section 2. All theorems of Section 4 belong here (T4.34–T4.36 are expected here, their proofs still to be written; for the gaps in other proofs see §4.0).
- **CP₀ + Σ (wall W1).** Homology with coefficients in ℤ and ℤ/p, built from the finite chain complex of a handle decomposition (VIII1), together with the cohomology of walls and the ℤ/p colourings of the working draft. Its central requirement is a CP version of the theorem that any two handle decompositions are related by handle moves; this does not follow from the sweepout axioms VII.
- **CP₀ + Σ + Π (walls W1, W2).** A new sort of maps (loops, singular disks), the fundamental group and covering spaces. Dehn’s lemma, the loop theorem and the sphere theorem belong here; whether they are theorems of Π or axioms of this layer is to be stated explicitly when the layer is written.
- **Outside CP.** Geometrization, the analytic theory of pseudo-Anosov maps, and four-dimensional phenomena.

| Theorem | Smallest layer at present | Reference |
| --- | --- | --- |
| Alexander’s theorem; compressibility of closed surfaces in a ball | CP₀ | T4.4, T4.6 |
| Global form of saddles in sphere levels | CP₀ | T4.37 |
| Kneser–Haken finiteness | CP₀ | T4.31 |
| Existence of JSJ decompositions (finiteness step) | CP₀ | T4.32 |
| Uniqueness of JSJ decompositions | CP₀, once Seifert pieces are defined in CP | draft §11 |
| Existence of prime decompositions | expected in CP₀ | draft Problem 13.9 |
| Uniqueness of prime decompositions: irreducible factors | CP₀ | T4.17 |
| Uniqueness of prime decompositions: number of S¹ × S² factors | expected in CP₀ + Σ | draft Problem 6.6 |
| Haken hierarchies | CP₀ + Σ (“half lives, half dies”) | draft §11 |
| Invariance of the winding number of an annulus in a solid torus | CP₀ + Σ expected; a proof in CP₀ is proposed and under review | draft Lemma 14.10 |
| Dehn’s lemma, loop theorem, sphere theorem | CP₀ + Σ + Π; proofs in CP₀ are proposed and under review | draft §§16–20 |
| Annulus and torus theorems for singular maps | CP₀ + Σ + Π | draft §11 |
| Geometrization | outside CP | — |

## 6. Models and Consistency

**Proposition 6.1 (The PL model).** Interpret manifolds as compact PL manifolds of dimension at most three, figures as compact subpolyhedra, subobjects as compact PL submanifolds of any codimension, proper or not, isomorphisms as PL homeomorphisms, isotopy as PL ambient isotopy, regular neighbourhoods as PL regular neighbourhoods, and χ as the Euler characteristic of a triangulation. This interpretation is expected to satisfy all axioms of CP₀; the argument is by reference to the literature, axiom by axiom, and has not been checked line by line. If it does, CP₀ is consistent relative to ZFC (indeed to a much weaker theory). By Gödel’s incompleteness theorem CP₀, which contains the arithmetic of the integers, is then incomplete: some statement of its language is neither provable nor refutable.

*Literal reading.* Release Candidates 1–4 did not have this property: see the Preface and `CP_RC5_audit.md`. That a transcription into Lean type-checks shows that the statements are well formed, not that they are consistent.

*Sources, by axiom.* The table in `CP_PL_model_check.md` lists for each axiom the results used, mainly from Rourke–Sanderson, *Introduction to Piecewise-Linear Topology* and *Block bundles II*, and with the references whose numbers are still to be checked; the arguments that have to be added are written out in `CP_PL_proofs.md`. For VII2 a direct PL proof is proposed: the vertices of F are moved to different heights, the piece of F near a vertex is replaced by minima, maxima and k − 1 local saddles, and the parts between are made vertical by level-preserving isotopies. An alternative is the equivalence of PL and DIFF in dimension at most three (Whitehead, Munkres, Moise) together with Morse theory. Completing the table is part of the work towards freezing Version 1.0.

**Proposition 6.2 (Other categories).** DIFF and TOP are expected to give models of CP₀ as well; this has not been checked for the present text. In both, a suitable class of figures (§1.3) has to be chosen, since intersections of submanifolds can be arbitrary closed sets; in DIFF, products such as I × I have corners and isomorphisms such as D² ≅ I × I have to be read after rounding. In TOP, the triangulation theorem and Hauptvermutung of Moise and Bing reduce the verification to PL, and VI5 is the Alexander trick by coning. In DIFF, VI5 for n = 3 is Smale’s theorem Diff(S²) ≃ O(3), and the remaining axioms are compared with PL through smoothing. Both reductions are special to dimension at most three.

**Remark 6.3 (Dimension four).** CP is a system for dimension at most three. In dimension four at least three of its features fail: the categories are no longer equivalent (there are topological 4-manifolds without triangulations, such as Freedman’s E₈ manifold, so VIII1 fails in TOP and Proposition 6.2 has no analogue); codimension-one objects (3-manifolds) are not classified by a few invariants, so V2 has no analogue; and the smooth Schoenflies problem in S⁴ is open, so V1 has no established analogue. Cut-and-paste in dimension four requires a different axiom system for each category.

## 7. Open Problems

The problems below are stated in the language of CP. The first is the guiding question of the system, in the role that the independence of the parallel postulate played for Euclidean geometry.

**Problem 7.1 (Necessity of the walls).** Is Dehn’s lemma provable in CP₀? More sharply: is there a model of CP₀ in which Dehn’s lemma, the loop theorem, or the invariance of the winding number (Problem 7.3) fails? A model in which one of them fails would prove that the corresponding wall is necessary; a proof in CP₀ would show that CP₀ is stronger than its design assumes. (Proofs in CP₀ of Dehn’s lemma, the loop theorem and the sphere theorem, and of the invariance of the winding number, are proposed in the working draft, §§14.7 and 16–20; they are under review.)

**Problem 7.2 (Independence of the axioms).** Which axioms of CP₀ are independent of the others? A primitive symbol may be governed by several axioms: for example, the function 2χ violates II4 only in χ(pt) = 1, but it also violates V2, so that it does not show the independence of II4. The geometric axioms V2, VI4, VI5 and VIII1 are the essential cases. Candidates for derivability: VI4 from VI2 and T4.4; V1(a) from V2 and II4 (the key point is that a simple closed curve in S² separates); II4 from VIII1, with well-definedness becoming a theorem. Independence is not a requirement of CP: an axiom shown to be derivable keeps its place and number (Preface), and the derivation is recorded as a theorem, so that the record shows which axioms follow from which.

**Problem 7.3 (Winding number).** Let V be a solid torus and A ⊂ ∂V an annulus that winds p times with respect to a meridian disk D (A ∩ D consists of p spanning arcs of A and A meets the ball V｜D in p rectangles running from one copy of D to the other). If A winds p\* times with respect to another meridian disk, is p = p\*? A proof by ℤ/p colourings places it in CP₀ + Σ; a proof in CP₀ is open. Essentiality of the annulus in the model of a torus knot exterior reduces to this statement (draft §14.7).

**Problem 7.4 (Existence of prime decompositions).** Prove in CP₀ that the number of disjoint spheres in M, none bounding a ball and no two parallel, is bounded by a constant depending on a handle decomposition. The counting of T4.31 applies unchanged; what is missing is the normalization of sphere systems.

**Problem 7.5 (Handle moves).** Prove in CP that any two handle decompositions of a 3-manifold are related by a finite sequence of handle moves. This is the foundation of the layer CP₀ + Σ.

**Problem 7.6 (Seifert pieces and JSJ uniqueness).** Define Seifert fibred pieces in CP (local models of fibred solid tori, built from cyclic permutations of arcs extended by VI5) and prove that incompressible tori and annuli in them are vertical or horizontal. This gives uniqueness of JSJ decompositions in CP₀.

**Problem 7.7 (Mapping classes of the torus).** Compute Mod(T²) in CP and describe genus-one Heegaard splittings; identify which gluings of two solid tori along annuli are knot exteriors in S³.

**Problem 7.8 (The Neuwirth conjecture in CP form).** For a nontrivial knot K, does K lie on a closed surface F in S³, with F ∩ E(K) essential in E(K) and representativity at least two, such that K is non-separating in F? The CP form of the conjecture and its relation to the walls are discussed in §10 of the working draft.

**Problem 7.9 (Orientations).** Prove in CP₀ that, for the coherence of charts in D3.17, a connected manifold has exactly two coherence classes if it is orientable (D3.8) and one if it is not, that the automorphism of ∂Bⁿ in D3.17 is well defined up to isotopy, that every automorphism of S² is isotopic to the identity or to a reflection, and that for surfaces the chart orientations agree with the orientations of T4.14. The sign rule for arcs of intersection of two oriented surfaces (working draft, Lemma 9.7), and with it the longitude arguments of §9.3 of the working draft, depend on this problem.

**Problem 7.10 (Sweepouts with knots).** Formulate and justify in the PL model the version of VII2 that puts a knot K and proper surfaces of E(K) (with boundary on ∂N(K)) simultaneously in general position with respect to the sweepout, with the boundary critical pieces this requires, and the corresponding thin position. Closed curves are already admissible in VII2 (bridge position); what is missing are surfaces with boundary on ∂N(K). Gabai’s lemma and the classification of essential annuli in the working draft (§9.6) depend on it.

**Problem 7.11 (Equivalence of knots).** Prove in CP₀ that two isotopic knots are related by finitely many moves of an arc across a disk (VI2, version for curves), so that the two traditional definitions of knot equivalence agree.
