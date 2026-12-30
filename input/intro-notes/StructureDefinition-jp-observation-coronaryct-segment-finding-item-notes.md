### 実装上の注意

#### セグメントの表現

本IGでは、冠動脈セグメント番号を別要素として追加するのではなく、SEAMAT冠動脈CTマスタで定義されたセグメント別の項目コードによって所見対象セグメントを識別する。

このため、`Observation.code` は「所見種別」と「対象セグメント」の組合せを表す。

#### セグメント区分

本IGのセグメント区分は、SEAMAT冠動脈CTマスタの区分に従う。SEAMATの区分はAHA分類に基づく16区分（seg1〜seg15。seg4はseg4AVとseg4PDに分ける）である。

SCCTの18区域モデル等、他のセグメント区分とは、同じ番号でも対象とする血管が異なる場合がある。例えば、SCCTの区域16（右冠動脈由来の後側壁枝）、区域17（中間枝）、区域18（回旋枝由来の後側壁枝）に対応する番号はSEAMATの区分にはない。他の区分のデータと対応付ける場合は、番号の一致ではなく、解剖学的な定義に基づいて対応付けなければならない。

#### 所見の入れ子の禁止

所見を表す各Profile（狭窄、石灰化、PR、LA、SC、NR、冠動脈瘤、Stent、Graft、セグメントコメント）では、`hasMember` を使用しない。所見Observationは他の所見Observationを子として持たない。

#### セグメントの存在

セグメントが解剖学的に存在するか否かは、[セグメント存在 Observation](StructureDefinition-jp-observation-coronaryct-segment-existence.html)（`JP_Observation_CoronaryCT_SegmentExistence`）で表現する。セグメント存在Observationは、当該セグメントの所見Observationを `hasMember` で参照する親となる。

- 所見Observationを生成する場合は、同じセグメントのセグメント存在Observation（Present）の `hasMember` から参照されなければならない。
- セグメントが存在しない（Absent）場合は、当該セグメントの所見Observationを生成してはならない。

#### 所見種別

派生Profileごとに、使用可能な項目コードおよび値をValueSetで制約する。

例：

- 狭窄：狭窄項目コード + 狭窄値
- 石灰化：石灰化項目コード + 石灰化値
- Graft：Graft項目コード + Graft種別
- PR / LA / SC / NR / 冠動脈瘤 / Stent：所見あり・所見なし・判定不能の3値
- コメント：`valueString`

#### セグメント所見の3値表現

PR、LA、SC、NR、冠動脈瘤、Stentでは、SEAMAT冠動脈CTマスタでLOINC Answer Code `LA33-6`（Yes）のみが選択肢として定義されている。本IGでは明示的な評価結果を表現できるよう、共通ValueSet `JP_CoronaryCT_SegmentFindingPresence_VS` に `LA33-6`（Yes）、`LA32-8`（No）、`LA11137-9`（Unable to determine）の3値を定義する。

`No` は評価の結果として所見がないことを、`Unable to determine` は評価を試みたが所見の有無を判定できないことを表す。

元データに当該項目が存在するが値が欠損している場合は、3値のいずれかへ強制的に変換せず、`value[x]` を省略して `dataAbsentReason` に欠損理由を記述する。元データに当該項目自体が存在しない場合は、Observationの生成を必須としない。

#### コード体系

CCT-LOCALで定義される項目コード・選択肢は元のコードを保持し、LOINCで定義されるAnswer CodeはLOINCとして保持する。

表示文字列の類似だけを根拠にコード体系を置き換えてはならない。
