# 切り貼り幾何学の公理系 CP

結び目・3次元多様体の切り貼り論法を、PL・位相・微分のいずれの圏にも依らず、8群23個の公理から演繹する体系 CP（Cut-and-Paste）の草案です。

- **正典テキスト（英語）**：[CP_canonical_v1.0-rc6.md](CP_canonical_v1.0-rc6.md) — Version 1.0 Release Candidate 6（案、2026-12-25）。公理・定義・定理の主張のみを凍結予定の番号で記録したもの。RC1 以降の変更点は Preface にあります。旧版 [RC5](CP_canonical_v1.0-rc5.md)、[RC4](CP_canonical_v1.0-rc4.md)、[RC3](CP_canonical_v1.0-rc3.md)、[RC2](CP_canonical_v1.0-rc2.md)、[RC1](CP_canonical_v1.0-rc1.md) も残しています。
- **PL モデルとの照合**：[CP_PL_model_check.md](CP_PL_model_check.md) — 23公理を文献と突き合わせた表と、VII2 の PL での直接証明の案。各公理の証明の第1稿は [CP_PL_proofs.md](CP_PL_proofs.md)（いずれも点検待ち）。
- **RC4 の無矛盾性の点検報告**：[CP_RC5_audit.md](CP_RC5_audit.md) — RC4 は文言どおりに読むと矛盾していました（IV1）。その導出、他の公理の訂正、完全性について。
- **RC2 の点検報告**：[CP_RC3_audit.md](CP_RC3_audit.md) — RC2 で PL モデルにおいて偽だった公理（VII2・VII3 の F₀ × I 版など）、公理の不足、未定義語、草稿の証明の穴の一覧と、RC3 での対応。
- **Lean 4 書き下し**：[lean/](lean/) — 23公理の主張の書き下し（RC6 案に準拠、Lean 4.15.0 で型検査済み。未転写の部分は lean/README.md）と、RC1 の点検メモ・RC2 の文言案。
- **作業草稿（日本語）**：[CP_axioms_draft_v0.2.md](CP_axioms_draft_v0.2.md) — 証明・議論・点検項目を含む研究ノート（2026-12-25 時点、RC6 案に準拠）。§7 に未点検・未解決の項目を列挙しています。旧版 [v0.1](CP_axioms_draft_v0.1.md) も残しています。
- **点検用原稿・改訂版（日本語）**：[papers/CP_three_theorems_review_RC6.pdf](papers/CP_three_theorems_review_RC6.pdf) — RC6 案に合わせた改訂版（2026-12-25、47ページ）。初版からの変更は §1.4 にあります。
- **点検用原稿・初版（日本語）**：[papers/CP_three_theorems_review.pdf](papers/CP_three_theorems_review.pdf) — Dehn の補題・ループ定理・球面定理の CP₀ での証明（作業草稿 §16–§20 を独立させたもの。第三者の点検待ち。公理の引用は RC4 によるので、[CP_RC5_audit.md](CP_RC5_audit.md) §6 も参照してください）。

## 版の方針

- 範囲は **3次元以下** に確定しています。
- Release Candidate の期間中は、公理の文言に修正が入る可能性があります。ご意見は Issues でお寄せください。
- Version 1.0 の凍結後は、公理・定義・定理の番号と文言を変えません。変更は誤植訂正（errata）と、新しい層・番号の追加（拡張）に限ります。CP₀ の公理の内容を変える場合は Version 2.0 とします。
- 凍結時に Zenodo で DOI を付与します。
- 公理の独立性（最小性）は要件にしません。他の公理から導けることがわかった公理も、番号を保ったまま残し、導出を定理として記録します。

## English summary

CP is an axiom system (23 axioms in 8 groups) for cut-and-paste arguments in the topology of manifolds of dimension at most three, independent of the PL, DIFF and TOP categories, which appear as models. The canonical English text, Version 1.0 Release Candidate 6 (draft), is [CP_canonical_v1.0-rc6.md](CP_canonical_v1.0-rc6.md); an audit of RC2 with the corrections made in RC3 is [CP_RC3_audit.md](CP_RC3_audit.md) (in Japanese); RC4, read literally, was inconsistent (axiom IV1); the audit and the corrections made in RC5 are in [CP_RC5_audit.md](CP_RC5_audit.md) (in Japanese); a Lean 4 transcription of the axioms (RC6 draft), type-checked with Lean 4.15.0, is in [lean/](lean/); comments during the review period are welcome via Issues.

## 構成

| 節 | 内容 |
| --- | --- |
| §0–§3 | 目的、原始概念、公理群 I–VIII、基本的定義 |
| §4 | 最初の帰結（Alexander の定理、圧縮可能性、素分解、S³ 内閉曲面の向き付け可能性、トーラス定理、2次元の向きと球体の標準性 など） |
| §5–§6 | メタ定理と問題 |
| §7 | 未解決項目 |
| §8 | 一般の複体への拡張（G × S¹ ⊂ S³ ⇔ G 平面的、3次元厚み付け、定義的コホモロジー） |
| §9 | 『結び目と曲面』の基本定理との対応（本質的円環の分類など） |
| §10 | Neuwirth 予想と CP |
| §11–§13 | Haken 多様体論への拡張計画、正規曲面論、Kneser–Haken の有限性（ホモロジーを使わない証明） |
| §14 | ロードマップ（層構造、PL モデル、独立性、具体例） |

## 関連

- [結び目図式幾何学の公理系 RG](https://github.com/musubimeriron/rg-axioms) — 結び目図式と Reidemeister 変形を有限データで扱う体系（草案）。三次元との対応を CP の中の定理として与えます。

## 著者

小沢 誠（駒澤大学）

## 関連する公開論文（§10 で参照）

- [Harmonic realization and tree actions for Neuwirth surfaces](https://doi.org/10.5281/zenodo.23175087)
- [Twisting essential spanning surfaces](https://doi.org/10.5281/zenodo.23206109)
- [Neuwirth surfaces for twisted torus knots](https://doi.org/10.5281/zenodo.23264003)
- [Random knots on closed surfaces and the Neuwirth conjecture](https://doi.org/10.5281/zenodo.24412598)

## ライセンス

本文書は [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)（クリエイティブ・コモンズ 表示 4.0 国際）で公開します。出典（著者名とこのリポジトリ）を示せば、改変・再配布・商用利用を含めて自由に利用できます。詳細は [LICENSE](LICENSE) を参照してください。
