
本Implementation Guideでは、SEAMAT冠動脈CTマスタで定義されているコード体系を保持しつつ、意味的な妥当性が確認された場合にはLOINC、SNOMED CT等の標準用語体系との対応付けを可能とする。

## 命名規則

本IGで定義するFHIR用語リソースの `name` は、JP Coreで用いられている命名形式に合わせて `JP_` で開始し、ValueSetは `_VS`、CodeSystemは `_CS` で終了する英字識別子とする。

FHIR `id` は小文字のkebab-caseで表現し、ValueSetは `-vs`、CodeSystemは `-cs` で終了する。`title` は英語の人間可読名とし、説明文は日本語で記述する。

## 用語リソース一覧

### CodeSystem

- [JP Coronary CT Local CodeSystem](CodeSystem-jp-coronaryct-local-cs.html)
- [JP Coronary CT Provisional CodeSystem](CodeSystem-jp-coronaryct-provisional-cs.html)（暫定）

### 検査情報

- [JP Coronary CT Examination Information Item Code ValueSet](ValueSet-jp-coronaryct-exam-info-item-code-vs.html)
- [JP Coronary CT Coronary History ValueSet](ValueSet-jp-coronaryct-coronary-history-value-vs.html)
- [JP Coronary CT Pre-examination Medication ValueSet](ValueSet-jp-coronaryct-pre-examination-medication-value-vs.html)
- [JP Coronary CT Image Quality ValueSet](ValueSet-jp-coronaryct-image-quality-value-vs.html)
- [JP Coronary CT Poor Image Quality Cause ValueSet](ValueSet-jp-coronaryct-poor-image-quality-cause-value-vs.html)
- [JP Coronary CT Coronary Dominance ValueSet](ValueSet-jp-coronaryct-coronary-dominance-value-vs.html)

### セグメント所見

- [JP Coronary CT Stenosis Item Code ValueSet](ValueSet-jp-coronaryct-stenosis-item-code-vs.html)
- [JP Coronary CT Stenosis ValueSet](ValueSet-jp-coronaryct-stenosis-value-vs.html)
- [JP Coronary CT Calcification Item Code ValueSet](ValueSet-jp-coronaryct-calcification-item-code-vs.html)
- [JP Coronary CT Calcification ValueSet](ValueSet-jp-coronaryct-calcification-value-vs.html)
- [JP Coronary CT PR Item Code ValueSet](ValueSet-jp-coronaryct-pr-item-code-vs.html)
- [JP Coronary CT LA Item Code ValueSet](ValueSet-jp-coronaryct-la-item-code-vs.html)
- [JP Coronary CT SC Item Code ValueSet](ValueSet-jp-coronaryct-sc-item-code-vs.html)
- [JP Coronary CT NR Item Code ValueSet](ValueSet-jp-coronaryct-nr-item-code-vs.html)
- [JP Coronary CT Aneurysm Item Code ValueSet](ValueSet-jp-coronaryct-aneurysm-item-code-vs.html)
- [JP Coronary CT Stent Item Code ValueSet](ValueSet-jp-coronaryct-stent-item-code-vs.html)
- [JP Coronary CT Graft Item Code ValueSet](ValueSet-jp-coronaryct-graft-item-code-vs.html)
- [JP Coronary CT Graft ValueSet](ValueSet-jp-coronaryct-graft-value-vs.html)
- [JP Coronary CT Segment Comment Item Code ValueSet](ValueSet-jp-coronaryct-comment-item-code-vs.html)
- [JP Coronary CT Segment Finding Presence ValueSet](ValueSet-jp-coronaryct-segment-finding-presence-vs.html)
- [JP Coronary CT Segment Existence Item Code ValueSet](ValueSet-jp-coronaryct-segment-existence-item-code-vs.html)（暫定コード）
- [JP Coronary CT Segment Existence ValueSet](ValueSet-jp-coronaryct-segment-existence-value-vs.html)

すべてのFHIR用語リソースは[Artifacts一覧](artifacts.html)からも参照できる。

## CCT-LOCAL

SEAMAT冠動脈CTローカルコード体系は、以下のOIDで識別される。

`urn:oid:1.2.392.200250.3.2.100.700.19358409878`

本IGのCodeSystemは、SEAMAT冠動脈CTマスタの「ローカルコード一覧」シートから生成する。

現行マスタには以下のコードが含まれる。

- 項目コード：178
- 選択肢コード：26
- 合計：204コード

CCT-LOCALの `Coding.display` は、「ローカルコード一覧」に記載された表示名を正とする。

そのため、マスタの他シートや実際のユーザインターフェース上の表示名とFHIRの `Coding.display` が異なる場合がある。

## セグメント所見の3値表現

SEAMAT冠動脈CTマスタで `Yes` のみが選択肢として定義されているPR、LA、SC、NR、冠動脈瘤、Stentの各セグメント所見について、本IGでは明示的な評価結果を表現できるよう、共通ValueSet `JP_CoronaryCT_SegmentFindingPresence_VS` を使用する。

| 意味 | LOINC Answer Code | LOINC display |
|---|---|---|
| 所見あり | `LA33-6` | Yes |
| 所見なし | `LA32-8` | No |
| 判定不能 | `LA11137-9` | Unable to determine |

「判定不能」は評価を試みたが所見の有無を決定できない場合を表す。項目自体が未評価または値が取得されていない場合とは区別する。

## セグメントの存在

冠動脈セグメントが解剖学的に存在するか否かは、[セグメント存在 Observation](StructureDefinition-jp-observation-coronaryct-segment-existence.html) で表現する。値にはLOINC Answer Codeを用いる。

| 意味 | LOINC Answer Code | LOINC display |
|---|---|---|
| セグメントが存在する | `LA9633-4` | Present |
| セグメントが存在しない | `LA9634-2` | Absent |

セグメントの存在を表す項目（`segN_existence`）は、SEAMAT冠動脈CTマスタへの追加を提案中であり、正式な項目コードは未採番である。正式な項目コードが採番されるまでの間、本IGは以下の暫定CodeSystemの暫定コード（`seg1_existence`〜`seg15_existence`（seg4は`seg4AV_existence`と`seg4PD_existence`に分割）の16件）を用いる。

`http://jpfhir.jp/fhir/core/CodeSystem/JP_CoronaryCT_Provisional_CS`

暫定コードはCCT-LOCAL（SEAMATのOID）とは別のCodeSystemに定義し、CCT-LOCALに仮の番号を付与しない。正式な項目コードの採番後は、CCT-LOCALの項目コードに置き換え、暫定CodeSystemは使用しない。

## LOINC Answer Code

SEAMAT冠動脈CTマスタでLOINC Answer Codeが指定されている場合は、CCT-LOCALへ置き換えず、LOINCコードをそのまま保持する。

| 用途 | コード |
|---|---|
| Yes | `LA33-6` |
| No | `LA32-8` |
| Unable to determine | `LA11137-9` |
| Present（セグメントが存在する） | `LA9633-4` |
| Absent（セグメントが存在しない） | `LA9634-2` |
| 狭窄なし | `LA15243-1` |
| 中等度狭窄 | `LA15328-0` |
| 閉塞 | `LA15253-0` |
| 石灰化なし | `LA137-2` |
| 軽度石灰化 | `LA6752-5` |
| 中等度石灰化 | `LA6751-7` |
| 高度石灰化 | `LA6750-9` |

SEAMAT冠動脈CTマスタに記載された日本語表示名をLOINCの正式な `Coding.display` としては使用しない。

本IGの生成物では、再現可能なterminology validationのためLOINC version `2.82` を明示する。これはSEAMATマスタ自体がLOINC 2.82を指定していることを意味しない。

## UCUM

数量値については、可能な場合UCUMによる単位コードを使用する。

| 項目 | UCUMコード |
|---|---|
| 撮影時心拍数 | `/min` |
| 造影剤使用量 | `mL` |
| 線量 | `mGy` |

IG Publisherによる検証では、terminology expansion parameterとしてUCUM version `2.2` を指定する。これはbuild時の検証条件であり、FHIR Quantityが表す臨床的意味を変更するものではない。

## SEAMATコードと標準用語の対応

SEAMAT冠動脈CTマスタで定義されているコードは、原則として元のコード体系を保持する。

LOINC、SNOMED CT等への追加mappingは、意味的な同等性または関連性が確認された場合にのみ追加する。

表示文字列が類似することだけを根拠に標準コードとの対応付けを行ってはならない。

`Observation.code` には、該当する項目がSEAMAT冠動脈CTマスタに定義されている場合、そのコードを優先する。SEAMATに項目コードがない場合は、検査方法、解剖学的部位および評価内容が一致する既存LOINCコードを利用できる。適切な既存コードが確認できない場合は、正式なコード体系と区別した暫定コードを使用する。

本段階（Phase 1）では、SEAMATとLOINCの包括的な対応表や `ConceptMap` の定義・実装を適合要件としない。将来、対応関係を公開する場合は、意味的な一致の程度、参照コード体系の版、マッピングの方向を確認し、FHIR `ConceptMap` 等で明示する。LOINCの追加codingは必須ではない。

## CodeableConceptに複数のcodingを持たせる場合

同一の臨床概念を妥当に表現している場合は、ひとつの `CodeableConcept` にSEAMAT由来のcodingと標準用語体系のcodingを併記できる。

意味の異なる概念を単に関連付ける目的で複数のcodingを格納してはならない。

## 用語リソースの生成

本IGのFHIR用語リソースは、SEAMAT冠動脈CTマスタを基礎として自動生成する。マスタに存在しないIG固有の追加定義（例：セグメント所見の3値表現）は、生成ロジックで明示的に付加する。
