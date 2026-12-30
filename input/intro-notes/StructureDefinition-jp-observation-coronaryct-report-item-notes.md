### 実装上の注意

#### JP Coreの利用

本Profileは `JP_Observation_Common` を継承する。JP Coreで定義済みの要素制約や参照先Profileを尊重し、SEAMAT固有の制約のみを追加する。

#### 基底Profile

このProfileは共通制約を定義するためのabstract Profileである。実際のFHIRインスタンスでは、用途に対応した派生Profileを使用する。

#### status

本IGでは、確定した冠動脈CTレポート内の項目を表現するため `status = final` を使用する。最終確定に至るまでのレポート状態を保持する場合は`JP_DiagnosticReport_Radiology`と本IGの中間形態の存在が想定されるが、各システムの運用に合わせて適切な形態でデータを保持すること。

#### category

JP Coreとの整合性を保つため、画像診断に対応するcategoryを使用する。

#### code

`Observation.code` はSEAMAT冠動脈CTマスタで定義された項目を識別する。

CCT-LOCALを使用する場合、`Coding.display` は本IGのCCT-LOCAL CodeSystemで定義された正式表示を使用する。

#### value[x]

各派生Profileでは、SEAMATマスタのデータ型および選択肢に基づいて `value[x]` の型やValueSet bindingを定義する。

例：

- 文字列項目：`valueString`
- 選択項目：`valueCodeableConcept`
- 数量項目：`valueQuantity`

本Profileでは、Observationを生成する場合に `value[x]` または `dataAbsentReason` の少なくとも一方が存在することをInvariantで要求する。FHIR Observationの標準制約により、`value[x]` と `dataAbsentReason` を同時に設定してはならない。

元データに値が存在する場合は `value[x]` を使用する。元データに項目自体は存在するが値が欠損している場合は、`value[x]` を省略し、欠損理由を `dataAbsentReason` に記述する。元データに当該項目自体が存在しない場合は、Observationの生成を必須としない。

#### effective[x] と performer

`effective[x]` および `performer` は、本IGではMust Supportとして扱う。

ただし、元データに存在しない値を推測して追加することは求めない。実装システムが当該情報を保持している場合に、FHIRへ適切に反映できることを求めるものである。

#### 用語

SEAMAT由来コードを原則として保持する。LOINC等への追加codingやConceptMapによるmappingは、意味的妥当性が確認された場合にのみ使用する。

詳細はIGの「用語・コード体系」ページを参照すること。
