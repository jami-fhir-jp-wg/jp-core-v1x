### 実装上の注意

#### 基底Profile

このProfileはサマリ項目に共通する制約を定義するabstract Profileである。実際のFHIRインスタンスでは、所見または診断に対応する派生Profileを使用する。

#### 所見

SEAMATのサマリ所見は、所見用の項目コードを持つObservationとして表現し、本文を `valueString` に格納する。

#### 診断

SEAMATのサマリ診断は、診断用の項目コードを持つObservationとして表現し、本文を `valueString` に格納する。

診断内容は構造化Observationとして保持するとともに、人がレポートを参照しやすいよう `DiagnosticReport.conclusion` に同内容を反映できる。

`DiagnosticReport.conclusion` はDiagnosis Observationの代替ではない。

#### 元データの保持

サマリ本文は臨床的な自由記載を含むため、FHIR化の際に内容を推測・要約・正規化して置き換えない。

標準用語への追加mappingを行う場合も、原文のObservationを保持した上で意味的妥当性を確認する。
