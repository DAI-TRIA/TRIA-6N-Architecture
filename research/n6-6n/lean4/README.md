# N6 in Lean 4 · Three cells are necessary and sufficient

**[日本語](#日本語) · [Build log](verification.log) · [Research index](../)**

Each of nine ordered input pairs can produce any of three values. That gives 3⁹ = **19,683** functions. Here the number three counts N6 cells needed in the worst case. Many individual functions need fewer.

| Result | What Lean checks |
| --- | --- |
| [One N6](Tria/Basic.lean) | The EDMC formula agrees with the published table on all 729 cases. All 81 coefficient settings give distinct functions. |
| [Upper bound](Tria/Face.lean) | For every function, a three-cell circuit agrees on all nine inputs. The proof replays 177,147 cases. |
| [Lower bound](Tria/Minimum.lean) | Output 0 only on (−1, −1), and −1 otherwise. None of the 324 one-cell or 236,196 two-cell configurations realizes this function. |

Each cell independently selects four ternary coefficients and two ordered sources from the external inputs and earlier cells on a triangular face. Repetition and fan-out are allowed. The final cell supplies the output. There are no external constants, feedback, memory or time multiplexing.

### Reproduce from the repository root

```sh
cd research/n6-6n/lean4
lake build
```

Use Lean 4.14.0 with Lake. No external Lean packages are required. On Linux, run `./verify.sh` to check SHA-256 hashes, regenerate the data modules from the CSV files using Python 3, check them again and build.

The elementary results use ordinary Lean proofs. The upper and lower bounds use `native_decide`, which also trusts the Lean compiler and runtime via `Lean.ofReduceBool`. The build log lists axiom dependencies. The proofs concern this circuit model only.

## 日本語

二入力・一出力の三値関数を、最大何個の N6 で表せるかを検証する。Lean 4.14.0、外部 Lean パッケージなし。

### 再実行

展開後にこのディレクトリで `lake build` を実行する。Linux で Python 3 と sha256sum が使える場合は `./verify.sh` で CSV から Lean データを再生成し、生成前後のハッシュも照合できる。初回は空のビルドキャッシュから開始する。証明の依存公理はビルド時に表示される。

### 表現と検証範囲

- Tria/Basic.lean は −1, 0, +1 を Fin 3 の 0, 1, 2 に対応させる。E は一致なら +1、他は −1。D は差の符号、M は絶対差 0, 1, 2 に対して順に 0, −1, +1、C は和の符号。出力は四項の重み付き和の符号。
- coefficients は E,D,M,C 順（上位から）の係数番号への符号化と復元。cells は 81 設定 × 9 入力と公開表の各桁の一致。distinct は異なる設定が同一の関数にならないことを示す。いずれも通常の Lean 証明で、依存公理は多くても propext のみ。
- Tria/Face.lean では各頂点が独立の係数と順序付き入力対を持つ。同一信号の二重入力と分岐を許す。第1頂点が使えるのは x,y、第2はさらに第1出力、第3はさらに第2出力。最終頂点から出力する。定数線、記憶、時間多重は使わない。辺の利用は任意。
- replay は出力9桁の全組合せと入力2桁の全組合せを検査する。complete は任意の関数 f に対し face (table f) が f と各入力で一致することを示す。真理値表は入力を辞書順に並べ、先頭を最下位桁とする。CSV の回路を探索し直す必要はない。
- Tria/Minimum.lean の target は (−1,−1) のときだけ 0、残りが −1。1素子の324設定と2素子の236,196設定のいずれでも実現できないことを検査する。入力の直結でもこの関数は作れない。この配線モデルで全関数を網羅するための最悪時の最小素子数は3となる。
- 回路の網羅性と下限では native_decide を使用するため、Lean.ofReduceBool により Lean のコンパイラと実行系も信頼する。CSV の転記は generate.py とハッシュで確認する。定理は Lean 内の定義に対するもので、実機の動作、固定係数での万能性、新規性、論文全体の正しさを保証しない。

### 元資料

[DAI-TRIA 公開資料](https://github.com/DAI-TRIA/TRIA-6N-Architecture/tree/main/research/n6-6n) の統合プレプリント v1.0 に対応。
元 ZIP の SHA-256 は 611acfcef260483c85cc1702a30f88aa8a9cbac1d8d78a482d79abca24ede8b7。
data/n6.csv は repro/architecture/n6_truth_table.csv、data/face.csv は repro/spatial/all_19683_witnesses.csv の内容を保持する。
