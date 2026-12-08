# CP 正典テキスト RC2 の文言案（重要5項目）

2026年12月8日 · 対象：Version 1.0 Release Candidate 1 · 根拠：Lean 4 書き下しの点検メモ `CP_Lean_audit_rc1.md`

各項目は次の順に並べた。
- 現行の文言
- 問題
- 選択肢
- **推奨案**（正典の言語である英語。和訳を添える）
- 他への影響
- ご判断いただく点

公理の内容に触れる変更（A04、A19）は、凍結前の今なら RC2 として扱える。凍結後なら v2.0 が必要になる種類のものである。

---

## A02　I の点とその順序

**現行.**
- I1 は、I の端点を交換し内点 m をちょうど一つ固定する自己同型 τ を与えるだけである。
- しかし次の箇所は、I の点の順序を使っている。
  - I3 の水準 \(X\times\{t\}\) と部分区間 \(J\)
  - VII1 の「\(t\in(0,1)\)」「\(a<b\)」「\([a,b]\)」
  - VII2 の「\(t_1<\dots<t_k\)」
- \((0,1)\) が何の集合なのかも書かれていない。

**選択肢.**
- (i) 順序 \(<\) を原始概念として加え、その公理（全順序、端点が最小・最大、稠密、τ が順序を逆にする）を I1 に書く。
- (ii) 順序を切断から**定義**する。I1 には一文だけ加え、定義を §3 に置く。

**推奨：(ii).**
- 原始概念を増やさずに済む。
- 「区間は切って調べる」という CP の考え方に合う。
- 必要な性質（全順序、稠密）は定理として出る。稠密性は、どの弧も I に同型で、I1 により内点を持つことから従う。

**文言案.**

I1 の末尾に加える：

> For an interior point p of I, I｜p consists of two arcs, one containing each endpoint of I.
>
> （和訳）I の内点 p について、I｜p は二つの弧からなり、それぞれが I の端点を一つずつ含む。

§3 の冒頭に新しい定義を置く（番号は既存の定義を動かさないよう D3.0 とする）：

> **D3.0 (Order on I).** Call the endpoints of I 0 and 1. For points s ≠ t of I, write s < t if s = 0, or t = 1, or s, t are interior and s lies in the component of I｜t containing 0. For s < t, [s, t] denotes the arc in I whose boundary is {s, t} (it is unique); (0, 1) denotes the set of interior points of I.
>
> （和訳）I の端点を 0, 1 と呼ぶ。I の相異なる点 s, t について、s = 0 のとき、t = 1 のとき、または s, t が内点で s が I｜t の 0 を含む成分にあるとき、s < t と書く。s < t のとき、[s, t] は I の中の弧で境界が {s, t} であるものとする（一意である）。(0, 1) は I の内点の集合を表す。

VII1 の「indexed by t ∈ (0, 1)」は、D3.0 により意味が確定する。文言は変えない。

**他への影響.**
- 「< が全順序であり、τ が順序を逆にする」と「境界が {s, t} の弧は一意である」は、§4 に定理として加える（証明は短い）。
- Lean：`IPt`、`lt`、`seg` は原始概念から外れ、定義になる。

**ご判断いただく点.** 0 と 1 の名前の付け方（どちらの端点を 0 とするか）は選択であり、τ で入れ替わる。結果は名前に依らない、と注記する。

---

## A04　同型は境界を保つ

**現行.** 「同型 \(M\to N\) は \(\partial M\) を \(\partial N\) に写す」がどの公理にもない。VI5（境界の自己同型の延長）、II2(c)、D3.9 は、これを暗黙に使っている。

**推奨.** I2 に一文を加える。部分対象への作用もここでまとめて述べる（A01 と合わせる）。

**文言案.**

I2 の末尾に加える：

> An isomorphism f : M → N carries subobjects of M to subobjects of N, preserving ⊑, ∩, ∪, closures of complements and dimension, and it carries ∂M onto ∂N. For X ⊑ M it restricts to an isomorphism X → f(X).
>
> （和訳）同型 f : M → N は M の部分対象を N の部分対象に写し、⊑、∩、∪、補集合の閉包、次元を保つ。また ∂M を ∂N の上へ写す。X ⊑ M に対し、f は同型 X → f(X) に制限される。

**他への影響.**
- 公理の内容の追加だが、全てのモデル（PL・DIFF・TOP）で明らかに成り立つ。
- Lean：`I2_iso` がこの文言に対応する。

---

## A07　台を持つ同位

**現行.**
- §1.3 は「U に台を持つ同位」を「U の補集合を固定する同位」と定義する。
- しかし同位 \(\simeq\) は二項の原始関係で、同位の途中を語る手段がない。したがって「補集合を固定する」は定義できない。
- この概念は III1、IV1、VI2、VI3、II3 の後半で使われている。

**選択肢.**
- (i) 「U に台を持つ同位」\(X\simeq_U Y\) を原始関係とし、その性質を II3 に述べる。
- (ii) 台を持つ同位を、II3 の後半の自己同型で定義する。すなわち「U の外の点を全て固定する M の自己同型で X を Y に写すもの」とする。
  - これは同位ではなく「U の外で恒等な自己同型」であり、同位より弱い（Dehn ひねりのような、恒等と同位でない自己同型も含む）。
  - したがって VI2 などの主張が変わってしまう。

**推奨：(i).** (ii) は意味が変わるので採らない。

なお、「U の外で恒等」は、点が部分対象であることを使えば言語の中で述べられる。「cl(M − U) の全ての点 p について h(p) = p」とすればよい。

**文言案.**

§1.2 の表の \(X\simeq Y\) の行を次の2行にする：

> | X ≃ Y | isotopy | II3 |
> | X ≃_U Y | isotopy supported in U | II3 |

§1.3 の該当文を置き換える：

> “Supported in U” refers to the primitive relation ≃_U of II3.
>
> （和訳）「U に台を持つ」は II3 の原始関係 ≃_U を指す。

II3 の「Isotopy ≃ is an equivalence relation, …」以下を次で置き換える：

> Isotopy ≃ and, for each U ⊑ M, isotopy ≃_U supported in U are equivalence relations on the subobjects of M. X ≃_U Y implies X ≃_V Y for U ⊑ V, and ≃_M is ≃. If X ≃_U Y and Y ≃_V Z, then X ≃_{U∪V} Z. If X ≃_U Y, there is an automorphism h of M with h(X) = Y and h(p) = p for every point p of cl(M − U); in particular M｜X ≅ M｜Y, preserving the correspondence of components and of boundary copies.
>
> （和訳）同位 ≃ と、各 U ⊑ M に対する U に台を持つ同位 ≃_U は、M の部分対象の上の同値関係である。U ⊑ V なら X ≃_U Y は X ≃_V Y を導き、≃_M は ≃ に等しい。X ≃_U Y かつ Y ≃_V Z なら X ≃_{U∪V} Z である。X ≃_U Y なら、h(X) = Y であり cl(M − U) の全ての点 p について h(p) = p となる M の自己同型 h がある。特に M｜X ≅ M｜Y であり、成分と境界の複製の対応が保たれる。

**他への影響.**
- 原始概念が一つ増え、23個の公理の数は変わらない。
- Lean：`isotopicIn` が原始概念として正式になる。`II3_support` の「U の外で恒等」は、点を使った形に書き直せる。

**ご判断いただく点.** 合成の規則（\(U\cup V\)）を公理に含めるか。含めない場合、VI2 を続けて使う議論（例えば補題13.6）で台を追跡できなくなる。

---

## A11　座標による模型

**現行.**
- IV1 は横断性の局所模型を「座標平面の対」と書き、境界では「半空間 \(z\ge0\)」を使う。
- IV2(b) は \(D\times[-1,1]\) を使う。
- §1.1 は座標を言語から除いているので、これと合わない。

**推奨.** 模型を、標準対象と積と中点 m だけで書く。横断性は局所的な性質なので、**点ごとの模型**で述べる。

以下、\(B^3=D^2\times I\)、\(D^2=I\times I\)（I3）と書く。

**文言案.**

IV1 の「in N(X ∩ Y) the pair (X, Y) is isomorphic to the model of a pair of coordinate planes」と、境界についての文を、次で置き換える：

> … and that every point p of X ∩ Y has a regular neighbourhood N for which (N, X ∩ N, Y ∩ N) is isomorphic to one of the following models, where B³ = (I × I) × I:
> - two surfaces: (B³, (I × {m}) × I, ({m} × I) × I);
> - a surface and an arc: (B³, (I × I) × {m}, {(m, m)} × I);
> - two curves in a surface: (I × I, I × {m}, {m} × I).
>
> At a point of ∂M the same models are used with the last factor I replaced by [m, 1] and ∂M ∩ N corresponding to the level {m}.
>
> （和訳）… かつ、X ∩ Y の各点 p が正則近傍 N を持ち、(N, X ∩ N, Y ∩ N) が次の模型のいずれかと同型であることをいう。ここで B³ = (I × I) × I とする。
> - 二つの曲面：(B³, (I × {m}) × I, ({m} × I) × I)
> - 曲面と弧：(B³, (I × I) × {m}, {(m, m)} × I)
> - 曲面の中の二曲線：(I × I, I × {m}, {m} × I)
>
> ∂M の点では、最後の因子 I を [m, 1] に替えた同じ模型を使い、∂M ∩ N を水準 {m} に対応させる。

IV2(b) の「N = D × [−1, 1]」を「N = D × I with D = D × {m}」に、表の「[−1, 1]」を「I」に替える。

**他への影響.**
- 二つの曲面の交わりが「互いに交わらない円と固有な弧」になること（IV1 の In particular の文）は、点ごとの模型と I1 から定理として出る。
- Lean：IV1 の局所模型を転写できるようになる（現在は未転写）。
- 境界の模型で [m, 1] を使うには A02 の区間 [s, t] が要る。したがって A02 と一緒に採用する。

**ご判断いただく点.** IV2(a) の「角」も同じ方法で模型化するか。案：C の各点 p で \((N, P\cup Q)\cong(B^3, (I\times\{m\})\times[m,1]\ \cup\ ([m,1]\times\{m\})\times I)\)。

---

## A19　鉛直性と積構造の両立

**現行.**
- VII1 は、各 \(a<b\) ごとに同型 \(P[a,b]\cong S^2\times[a,b]\) を与える。これらが互いに両立するかは書かれていない。
- VII2 の「鉛直」は「\(F\cap P[a,b]\) は \((F\cap S_a)\times[a,b]\) と水準を保って同型」と書かれている。抽象的な同型（弱い読み）なのか、VII1 の同型の下で文字どおり積になる（強い読み）のか、区別がつかない。
- RG の階段位置（射影がそのまま図式になる）には、強い読みが要る。

**推奨：強い読みを採る.**

VII1 に両立性を加える：

> … and P[a, b] ≅ S² × [a, b] with Sₜ corresponding to S² × {t}. These isomorphisms Φ[a, b] are compatible: for a ≤ a′ < b′ ≤ b, Φ[a′, b′] is the restriction of Φ[a, b].
>
> （和訳）… P[a, b] ≅ S² × [a, b] であり、Sₜ は S² × {t} に対応する。これらの同型 Φ[a, b] は両立する：a ≤ a′ < b′ ≤ b なら Φ[a′, b′] は Φ[a, b] の制限である。

VII2 の「vertical」と「critical piece」の定義を次で置き換える：

> … if [a, b] contains no critical value, Φ[a, b](F ∩ P[a, b]) = G × [a, b] for a subobject G ⊑ S² (**vertical**); and on [a, b] containing exactly one critical value, Φ[a, b](F ∩ P[a, b]) = (G × [a, b]) ∪ Q, where G ⊑ S² and Q is one of the models of VII3 disjoint from G × [a, b].
>
> （和訳）… [a, b] が臨界値を含まないなら、ある G ⊑ S² について Φ[a, b](F ∩ P[a, b]) = G × [a, b] である（**鉛直**）。臨界値をちょうど一つ含む [a, b] では、Φ[a, b](F ∩ P[a, b]) = (G × [a, b]) ∪ Q である。ここで G ⊑ S² であり、Q は G × [a, b] と交わらない VII3 の模型の一つである。

「薄い [a, b]」は「臨界値をちょうど一つ含む [a, b]」に替える（A21）。B_t と F₀ × I の場合も同じ形で述べる。

**モデルでの成立（命題6.1 の確認事項）.**
- 標準的な掃引（PL では頂点からの錐構造、DIFF では動径関数）では、両立性は明らかである。
- 強い読みの一般位置は、弱い読みから得られる。弱い読みの水準を保つ同型を、水準ごとの同位の族として周囲に延長し、F を文字どおり鉛直にすればよい。
- この延長が PL と DIFF で成り立つことを、命題6.1 の文献照合で確認する必要がある。

**他への影響.**
- 公理の内容の強化である。凍結前なので RC2 で扱える。
- RG v0.5 の規約5.0 の「要照合」が解消し、射影 \(\pi\) と階段位置が CP の中で定義できるようになる。
- Lean：`vertical` と `genPos` を強い形に書き直す。原始概念として Φ[a, b] を加える。

**ご判断いただく点.** 強い読みを公理に置くか、弱い読みの公理から強い読みを定理として導くか。後者なら公理は変わらないが、「水準を保つ同型を周囲の同位に延長する」という補題を CP₀ の中で証明する必要がある。それにはおそらく VII に一パラメータの延長の公理が要る。

---

## その他の項目（小さな修正）

| 項目 | 案 |
|---|---|
| A01 | §1.2 の表に「部分対象の演算：⊑, ∩, ∪, cl(M − X), int, ⊔, ∅、同型による像と制限」の一行を加える |
| A08 | II1 に「対の同型 (M, F) ≅ (M′, F′) は同型 M｜F ≅ M｜F′ を誘導し、複製と q を保つ」（切断の自然性）を加え、II3 の該当部分を定理にする |
| A13 | I3 に「I の自己同型 g に対し、各水準 X × {t} を X × {g(t)} に写す同型 id × g : X × I → X × I がある」を加える |
| A14 | III3 の「the centre 0 of D²」を「the point 0 = (m, m) of D² = I × I」とする |
| A16 | D3.8 の「(unique by V2)」を「(any two are isomorphic by V2)」とする |
| A22 | §1.3 に「All manifolds are compact.」を加え、本文の「compact」は注記にする |
| A23 | §3 に向きの定義を加える（RG のため。CP₀ の公理には影響しない） |

## 採用した場合の作業

1. 正典テキストを RC2 として改訂する。改訂の一覧は Preface の「Changes in Release Candidate 2」に書く。
2. 作業草稿の該当箇所に注記を加える。
3. Lean の書き下しを RC2 に合わせて書き直し、型検査する。
4. RG v0.5 の規約5.0 と補題5.6′ の扱いを更新する。
