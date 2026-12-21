### 実装上の注意

#### 基底Profile

このProfileは検査情報項目に共通する制約を定義するabstract Profileである。実際のFHIRインスタンスでは、各検査情報項目に対応する派生Profileを使用する。

#### 項目コード

`Observation.code` には、SEAMAT冠動脈CTマスタの検査情報項目コードを使用する。

CCT-LOCALを使用する場合、`Coding.display` は本IGのCCT-LOCAL CodeSystemで定義された正式表示を使用する。

#### 値の型

各項目の `value[x]` は、SEAMAT冠動脈CTマスタで定義されたデータ型に対応して制約する。

主な例は以下である。

- 文字列：`valueString`
- 選択肢：`valueCodeableConcept`
- 数量：`valueQuantity`

数量値では、可能な場合UCUMコードを使用する。

#### 選択肢

SEAMAT冠動脈CTマスタでCCT-LOCALの選択肢コードが定義されている場合は、そのコードを保持する。

SEAMAT冠動脈CTマスタでLOINC Answer Codeが指定されている場合は、CCT-LOCALへ置き換えずLOINCコードを保持する。

#### effective[x] と performer

本IGの共通Report Item Observationと同様に、`effective[x]` および `performer` はMust Supportとして扱う。

元データに存在しない情報を推測して補完することは求めない。
