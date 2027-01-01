# TRIA 6N Architecture

**[✅ Lean 4 Verified · Lean 4 検証通過](research/n6-6n/lean4/)** — Three N6 cells cover all 19,683 functions. Two cannot. / 全19,683関数の実現にはN6が最小3素子

**N6 / 6N v1.1 · Zenodo DOI** [10.5281/zenodo.25843024](https://doi.org/10.5281/zenodo.25843024) · [Published on Zenodo / 公開済み](https://zenodo.org/records/25843024)

**[Tetra-4D v1.2 · Lean 4, 26 theorem checks / 26定理の形式検証](research/tetra-4d/TRIA-Tetra-4D-v1.2-Public-Reproduction.zip)** — Equality of observed timestamps across every finite event-trace prefix in the stated four-bank model. / 明示した4バンクモデルで任意有限操作列の全時点の時刻観測が一致。

**DAI-TRIA · Experimental research · Preprints, not externally peer reviewed**

[English](#english) · [日本語](#日本語) · [Papers / 論文](#papers--論文) · [Reproduction / 再現](#reproduction--再現)

## 19,683 functions. Three N6 cells. Two fall short.

**二入力三値関数の全19,683通りを、三つのN6で実現。二つでは届かない。**

A Lean 4 proof checks every three-cell witness on all nine inputs. The bound is tight for feed-forward circuits with independently configurable cells, selectable ordered inputs, signal reuse and no external constants.

三角面の各素子で係数と入力順を個別に選び、信号の分岐・再利用を許す。外部定数も記憶も使わないこの条件で、全関数を網羅するために必要な最小素子数は **3** です。

[Proof and reproduction / 証明と再現手順](research/n6-6n/lean4/) · [Three suffice / 十分性](research/n6-6n/lean4/Tria/Face.lean) · [Why two fail / 下限](research/n6-6n/lean4/Tria/Minimum.lean)

| Read first / 論文を選ぶ | English | 日本語 |
| :-- | :-- | :-- |
| **N6 / 6N v1.1** · Lean 4 verification of Theorem 3 / 定理3の形式検証 | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-EN.pdf) | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-JA.pdf) |
| **6N-5D** · A programmable fifth coordinate / 意味を切り替えられる第5軸 | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-JA.pdf) |
| **Tetra-4D v1.2** · Lean 4 timestamp equivalence and bus service / 時刻圧縮の観測等価性とバス仲裁の形式検証 | [PDF](research/tetra-4d/TRIA-Tetra-4D-v1.2-EN.pdf) | [PDF](research/tetra-4d/TRIA-Tetra-4D-v1.2-JA.pdf) |

[TRIA project / 総合案内](https://github.com/DAI-TRIA/TRIA-project) · [BF16 compression and tools / 可逆圧縮と実験キット](https://github.com/DAI-TRIA/TRIA-Weight-Compression)

[![Orbit — ray-traced rigid bodies in TRIA Compute RS 5D proto16](https://raw.githubusercontent.com/DAI-TRIA/TRIA-project/19fb2ba74adcd9e52d63f139706a16134ef97631/docs/proto16/Orbit.jpg)](https://github.com/DAI-TRIA/TRIA-project/tree/main/docs/proto16)

**Orbit · TRIA Compute RS 5D proto16** — [Motion demos and scene files / 動作GIFと入力JSON](https://github.com/DAI-TRIA/TRIA-project/tree/main/docs/proto16)  
Development build preview. The papers above document earlier experiments.  
開発版の描画例です。上記の論文は先行する実験を報告しています。

## English

TRIA began as a project aimed at running AI on Android. As the research developed, we found that its small ternary operators could be studied independently of AI applications. This repository collects the architecture research: from elementary three-valued decisions, through connected computational units, to logical time and typed coordinates.

### How the architecture grows

- **N6:** two ordered inputs are compared using four ternary features and four independently selectable coefficients. Its output (−1, 0 or +1) can be passed to another operator, split across several paths, or combined with other results. A valid zero is distinct from missing information.
- **6N:** six operators form an octahedral graph with twelve connections. With independent coefficients, routable inputs and reuse, three cells in a triangular face can represent all 19,683 two-input ternary functions. The fixed-coefficient and fixed-port cases are different; the papers specify the assumptions and negative results.
- **Tetra-4D:** four processing units use an additional discrete-time coordinate and a programmable decision controller. Version 1.2 formally studies timestamp observation equivalence, atomic state updates and bounded cyclic service, separating the abstract models from Rust implementation tests.
- **6N-5D:** six processing units use a complete graph (15 edges), logical time and a typed fifth axis for categories or computational meanings. The fifth axis does not mean a physical spatial dimension. Finite experiments examine coordinate operations, balanced ternary arithmetic, virtual RC state and reversible predictive representation.

### Selected research results

| Result | Evidence and boundary |
|---|---|
| 81 N6 settings, 729 input/setting cases | Exhaustive elementary-operator validation |
| 19,683 functions in a three-cell configurable DAG | Exact input/route/coefficients assumptions; one and two cells reach 91 and 6,211 |
| 177,147 matches for fixed-G time reuse | 4–193 firings, mean 124; explicit scheduling and hold required |
| 531,441 inputs for the 12-input SharedMix study | Seven contextual states under specified cuts; 27-byte manually specialized table, not universal compression |
| Tetra-4D v1.2: 26 Lean 4 theorems in the public package | Includes timestamp trace equivalence for arbitrary finite event lists under the canonical abstract model and conditional cyclic service; not a proof of the complete Rust implementation. |
| Rust 0.4.1: 32,000,000 timestamp comparisons over 1,000,000 operations, with zero mismatches in the reported test | The reproduction archive includes the public canonical model and logs; the private Rust implementation is not distributed. |
| 5D revisions 0.5–0.7 | Reported nine synthetic word datasets with zero bit differences; selected checkpoint comparison and host-side RC limits remain |

Neither the geometric model nor the software trials imply fabricated hardware, arbitrary model inference performance, or hardware-independent speed advantages. Small CPU experiments are validation cases, not a requirement that the architecture run only on CPUs. The published research is independent of the private TRIA Core and dedicated KV implementation.

## 日本語

TRIAは当初、AndroidでAIを動かすことを目指して開発を始めました。その過程で、小さな三値素子を組み合わせる演算方式そのものを独立した研究として扱えることがわかりました。このリポジトリは、三値の最小素子から立体接続、時間、意味を持つ座標へと発展したアーキテクチャ研究をまとめたものです。

### 演算の仕組みと拡張

- **N6：** 順序付き二入力を四つの三値特徴と四つの係数で比較します。結果（−1・0・+1）を別の素子に渡し、枝を伸ばしたり合流させたりできます。有効な0と欠測は区別します。
- **6N：** 六素子を正八面体の十二辺で結びます。セルごとの係数選択、入力元の切替、結果の再利用を許す条件では、三角面の三セルで二入力三値関数全19,683種類を表現できます。固定係数・固定端子の場合は別問題であり、論文では成立条件と反例を明示しています。
- **Tetra-4D：** 四演算基に離散時刻参照とプログラム可能な判断制御器を加えます。v1.2では時刻圧縮の観測等価性、一括状態確定、巡回方式の進行条件を形式化し、抽象モデルの証明とRust実装試験を分けて評価しています。
- **6N-5D：** 六演算基の完全グラフ（15辺）と論理時間に、分類や演算上の意味を持つ型付き第五軸を加えます。物理的な第五空間次元ではありません。座標演算、平衡三進算術、仮想RC、可逆予測表現を有限の試験で研究しています。

### 主な研究結果

| 結果 | 検証範囲 |
|---|---|
| N6の81設定、729入力・設定条件 | 最小素子の全数検証 |
| 三セル可変構成で19,683関数 | 入力元・経路・係数の条件あり。一・二セルは91・6,211 |
| 固定Gの時間再利用177,147条件一致 | 発火4〜193回、平均124回。スケジュールと保持が必要 |
| 12入力SharedMixの全531,441入力 | 指定切断で七状態、人手特化した27バイト表。任意関数の圧縮ではない |
| Tetra-4D v1.2：公開Lean 4証明26定理 | 正規化する抽象時刻表で任意有限操作列の観測等価性、条件付き巡回進行などを証明。Rust実装全体の証明ではない。 |
| Rust 0.4.1：100万操作・3,200万回の時刻比較で不一致0の実装試験報告 | 公開再現資料に独立モデルとログを収録。非公開Rust本体は配布しない。 |
| 5D 0.5〜0.7 | 人工語列9種でビット差0の報告。限定確認点比較、ホストRC代行など未達を記録 |

立体形状やソフトウェア検証は物理チップの完成、任意モデルの推論性能、機種を問わない高速性を立証するものではありません。小規模CPU試験は原理検証であり、対象ハードウェアや規模を限定しません。非公開TRIA Coreおよび専用KV機構の実装は含まれません。

## Papers / 論文

| Study / 研究 | English | 日本語 | Data / 再現資料 |
|---|---|---|---|
| N6 / 6N v1.1 · Lean 4 / 統合論文 | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-EN.pdf) | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-JA.pdf) | [Index / 研究一覧](research/n6-6n/README.md) |
| Architecture specification / 仕様草案 | [PDF](research/n6-6n/TRIA-6N-r1-SPEC-EN.pdf) | [PDF](research/n6-6n/TRIA-6N-r1-SPEC-JA.pdf) | [Earlier studies / 既往研究](research/n6-6n/README.md#papers--論文) |
| **Tetra-4D v1.2** · Lean 4 formal verification / 形式検証 | [PDF](research/tetra-4d/TRIA-Tetra-4D-v1.2-EN.pdf) | [PDF](research/tetra-4d/TRIA-Tetra-4D-v1.2-JA.pdf) | [ZIP · 26 Lean theorems](research/tetra-4d/TRIA-Tetra-4D-v1.2-Public-Reproduction.zip) |
| Tetra-4D v1.0 · Archive / 旧版 | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-JA.pdf) | [ZIP](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-DAI-TRIA.zip) |
| 6N-5D v1.0 | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-JA.pdf) | [ZIP](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-DAI-TRIA.zip) |

## Tetra-4D v1.2: what Lean 4 proves / 形式検証の範囲

The public reproduction package includes 26 checked theorem statements (13 in Tetra.lean, nine in Trace.lean, four in Service.lean), their reported Lean 4.14.0 axiom-output log, independent model scripts and manuscript. The main trace theorem establishes the equality of all observed timestamps after every prefix of **any finite event sequence** for four eight-slot banks when banks are canonically encoded and both models receive the same events. Bounded cyclic service has its own explicit assumptions: four continuously requesting processors and a fixed grant count. In contrast, the Rust report shows a fixed-priority trial where three processors received no progress over 4,096 ticks. The reported Rust 0.4.1 test of one million operations found no differences across 32 million reads; the separate 0.4.2 / 100-theorem project report is not part of this public proof package. None of these establishes correctness of the entire machine or an implemented hardware system.

公開再現ZIPには26定理（Tetra.lean 13、Trace.lean 9、Service.lean 4）、Lean 4.14.0の公理依存ログ、モデル試験と原稿を収録。4×8スロットの抽象時刻表を正規化し、両モデルに同じイベントを与える前提で、**任意の有限操作列の各時点の全時刻観測が一致**することを示します。巡回仲裁の有限進行保証は4基が要求を継続し、付与数が一定である条件の定理です。一方、固定優先のRust試験では4,096拍にわたり3基が進行なし。Rust 0.4.1で報告された100万操作・3,200万読出しは不一致0。別環境の0.4.2／100定理という報告は公開証明には含まれず、機械全体や実チップの正しさを主張しません。

[Reproduction ZIP / 公開再現資料](research/tetra-4d/TRIA-Tetra-4D-v1.2-Public-Reproduction.zip) — extract, use Lean 4.14.0 (Std), Python 3.9+, GNU coreutils, and run `sh verify.sh`. Run with Python assertions enabled. / 展開後、この環境で同コマンドを実行（Python assert有効）。

For this repository update, the supplied Lean verification log was examined but Lean was not rerun in this environment. Both public Python scripts were independently re-executed and matched the supplied output, including the canonical model’s million events and 32 million comparisons. The public-only ZIP omits private-input inventories, Rust-dependent harness and implementation logs. The unchanged PDFs may refer to those non-distributed files.

今回のGit更新では、収録のLean検証ログを確認しましたが、当環境ではLeanそのものを再実行していません。公開Python試験2本は独立再実行し、正規化モデルの100万操作・3,200万比較を含め、収録ログと一致しました。公開専用ZIPでは非公開入力台帳、Rust依存の試験器、実装ログを除外しました。原PDFには配布しない記録への参照が残ります。

## Reproduction / 再現

The ZIP archives contain editable bilingual source manuscripts, figures, evidence ledgers, hashes and selected public mathematical verification code. Historical benchmarks and independently re-executed tests are distinguished. Private implementation archives are not supplied, and the 4D/5D mathematical fixtures are not re-executions of the full development engines. The older N6/6N material is preserved byte-for-byte from [TRIA-project](https://github.com/DAI-TRIA/TRIA-project); this collection does not replace or delete that history.

各ZIPには日英編集原稿、図、証拠台帳、ハッシュ、公開可能な数学検証コードを収録します。歴史的な開発者報告と独立再実行を区別しています。4D/5Dの数学検算は非公開開発エンジンの全再実行ではありません。既往N6/6N資料は[TRIA-project](https://github.com/DAI-TRIA/TRIA-project)から原バイトを保持して収録し、元の履歴を変更・削除していません。

- [File manifest / ファイル台帳](MANIFEST.tsv)
- [SHA-256 / ハッシュ](SHA256SUMS.txt)

## Authorship and license / 著者・ライセンス

DAI-TRIA directs the research and makes the final decisions. GPT, Gemini, MUSE and Dots are used extensively in parallel for research, design, programming, proofs, experiments, cross-checks, writing and translation. English is AI-translated under the author's supervision. AI internal review is not external peer review. [Apache-2.0](LICENSE) applies to original materials to the extent the author may grant rights; cited and third-party materials retain their own terms.

DAI-TRIAが研究方針と最終判断を担い、GPT・Gemini・MUSE・Dotsを並列で全面活用して研究、設計、実装、証明、実験、相互検証、執筆、翻訳を行っています。著者は英語を話せないため、AIで翻訳し内容を監修しています。AI内部検証は外部査読とは異なります。[Apache-2.0](LICENSE)は著者が許諾できる独自資料に適用し、第三者資料・引用元の条件は維持します。
