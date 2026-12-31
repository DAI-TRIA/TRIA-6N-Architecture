# TRIA 6N Architecture

**[✅ Lean 4 Verified · Lean 4 検証通過](research/n6-6n/lean4/)** — Three N6 cells cover all 19,683 functions. Two cannot. / 全19,683関数の実現にはN6が最小3素子

**N6 / 6N v1.1 · Zenodo DOI** [10.5281/zenodo.25843024](https://doi.org/10.5281/zenodo.25843024) · [Published on Zenodo / 公開済み](https://zenodo.org/records/25843024)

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
| **Tetra-4D** · Memory across time / 時間をまたぐ記憶制御 | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-JA.pdf) |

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
- **Tetra-4D:** four processing units use an additional discrete-time coordinate and a programmable decision controller. Tests examine waiting, retention, recovery and atomic state updates.
- **6N-5D:** six processing units use a complete graph (15 edges), logical time and a typed fifth axis for categories or computational meanings. The fifth axis does not mean a physical spatial dimension. Finite experiments examine coordinate operations, balanced ternary arithmetic, virtual RC state and reversible predictive representation.

### Selected research results

| Result | Evidence and boundary |
|---|---|
| 81 N6 settings, 729 input/setting cases | Exhaustive elementary-operator validation |
| 19,683 functions in a three-cell configurable DAG | Exact input/route/coefficients assumptions; one and two cells reach 91 and 6,211 |
| 177,147 matches for fixed-G time reuse | 4–193 firings, mean 124; explicit scheduling and hold required |
| 531,441 inputs for the 12-input SharedMix study | Seven contextual states under specified cuts; 27-byte manually specialized table, not universal compression |
| 4D revision 0.4.1 | Reported correction of timestamp failure and targeted recovery; bounded state tests |
| 5D revisions 0.5–0.7 | Reported nine synthetic word datasets with zero bit differences; selected checkpoint comparison and host-side RC limits remain |

Neither the geometric model nor the software trials imply fabricated hardware, arbitrary model inference performance, or hardware-independent speed advantages. Small CPU experiments are validation cases, not a requirement that the architecture run only on CPUs. The published research is independent of the private TRIA Core and dedicated KV implementation.

## 日本語

TRIAは当初、AndroidでAIを動かすことを目指して開発を始めました。その過程で、小さな三値素子を組み合わせる演算方式そのものを独立した研究として扱えることがわかりました。このリポジトリは、三値の最小素子から立体接続、時間、意味を持つ座標へと発展したアーキテクチャ研究をまとめたものです。

### 演算の仕組みと拡張

- **N6：** 順序付き二入力を四つの三値特徴と四つの係数で比較します。結果（−1・0・+1）を別の素子に渡し、枝を伸ばしたり合流させたりできます。有効な0と欠測は区別します。
- **6N：** 六素子を正八面体の十二辺で結びます。セルごとの係数選択、入力元の切替、結果の再利用を許す条件では、三角面の三セルで二入力三値関数全19,683種類を表現できます。固定係数・固定端子の場合は別問題であり、論文では成立条件と反例を明示しています。
- **Tetra-4D：** 四演算基に離散時刻参照とプログラム可能な判断制御器を加え、待機、保持、復帰、一括状態確定を検討しています。
- **6N-5D：** 六演算基の完全グラフ（15辺）と論理時間に、分類や演算上の意味を持つ型付き第五軸を加えます。物理的な第五空間次元ではありません。座標演算、平衡三進算術、仮想RC、可逆予測表現を有限の試験で研究しています。

### 主な研究結果

| 結果 | 検証範囲 |
|---|---|
| N6の81設定、729入力・設定条件 | 最小素子の全数検証 |
| 三セル可変構成で19,683関数 | 入力元・経路・係数の条件あり。一・二セルは91・6,211 |
| 固定Gの時間再利用177,147条件一致 | 発火4〜193回、平均124回。スケジュールと保持が必要 |
| 12入力SharedMixの全531,441入力 | 指定切断で七状態、人手特化した27バイト表。任意関数の圧縮ではない |
| 4D 0.4.1 | 時刻更新不良の修正と限定復帰試験を報告 |
| 5D 0.5〜0.7 | 人工語列9種でビット差0の報告。限定確認点比較、ホストRC代行など未達を記録 |

立体形状やソフトウェア検証は物理チップの完成、任意モデルの推論性能、機種を問わない高速性を立証するものではありません。小規模CPU試験は原理検証であり、対象ハードウェアや規模を限定しません。非公開TRIA Coreおよび専用KV機構の実装は含まれません。

## Papers / 論文

| Study / 研究 | English | 日本語 | Data / 再現資料 |
|---|---|---|---|
| N6 / 6N v1.1 · Lean 4 / 統合論文 | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-EN.pdf) | [PDF](research/n6-6n/TRIA-N6-6N-Integrated-Preprint-v1.1-JA.pdf) | [Index / 研究一覧](research/n6-6n/README.md) |
| Architecture specification / 仕様草案 | [PDF](research/n6-6n/TRIA-6N-r1-SPEC-EN.pdf) | [PDF](research/n6-6n/TRIA-6N-r1-SPEC-JA.pdf) | [Earlier studies / 既往研究](research/n6-6n/README.md#papers--論文) |
| Tetra-4D v1.0 | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-JA.pdf) | [ZIP](research/tetra-4d/TRIA-Tetra-4D-Formal-Preprint-v1.0-DAI-TRIA.zip) |
| 6N-5D v1.0 | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-EN.pdf) | [PDF](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-JA.pdf) | [ZIP](research/6n-5d/TRIA-6N-5D-Formal-Preprint-v1.0-DAI-TRIA.zip) |

## Reproduction / 再現

The ZIP archives contain editable bilingual source manuscripts, figures, evidence ledgers, hashes and selected public mathematical verification code. Historical benchmarks and independently re-executed tests are distinguished. Private implementation archives are not supplied, and the 4D/5D mathematical fixtures are not re-executions of the full development engines. The older N6/6N material is preserved byte-for-byte from [TRIA-project](https://github.com/DAI-TRIA/TRIA-project); this collection does not replace or delete that history.

各ZIPには日英編集原稿、図、証拠台帳、ハッシュ、公開可能な数学検証コードを収録します。歴史的な開発者報告と独立再実行を区別しています。4D/5Dの数学検算は非公開開発エンジンの全再実行ではありません。既往N6/6N資料は[TRIA-project](https://github.com/DAI-TRIA/TRIA-project)から原バイトを保持して収録し、元の履歴を変更・削除していません。

- [File manifest / ファイル台帳](MANIFEST.tsv)
- [SHA-256 / ハッシュ](SHA256SUMS.txt)

## Authorship and license / 著者・ライセンス

DAI-TRIA directs the research and makes the final decisions. GPT, Gemini, MUSE and Dots are used extensively in parallel for research, design, programming, proofs, experiments, cross-checks, writing and translation. English is AI-translated under the author's supervision. AI internal review is not external peer review. [Apache-2.0](LICENSE) applies to original materials to the extent the author may grant rights; cited and third-party materials retain their own terms.

DAI-TRIAが研究方針と最終判断を担い、GPT・Gemini・MUSE・Dotsを並列で全面活用して研究、設計、実装、証明、実験、相互検証、執筆、翻訳を行っています。著者は英語を話せないため、AIで翻訳し内容を監修しています。AI内部検証は外部査読とは異なります。[Apache-2.0](LICENSE)は著者が許諾できる独自資料に適用し、第三者資料・引用元の条件は維持します。
