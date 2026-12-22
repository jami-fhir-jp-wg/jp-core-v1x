### 実装上の注意

#### JP Coreの利用

本Profileは `JP_DiagnosticReport_Radiology` を継承する。患者参照等、JP Coreで利用可能なProfileがある場合は、それを利用することを原則とする。

#### category

`category:first` は親Profileである `JP_DiagnosticReport_Radiology` の制約を継承し、放射線レポートを表すLOINC `LP29684-5` を使用する。

本Profileは冠動脈CT専用であるため、`category:second` を必須とし、DICOM Modalityの `CT` に固定する。

#### result

`result` は、本IGで定義する `JP_Observation_CoronaryCT_ReportItem` の派生Profileを参照する。

主な内容は以下の3群である。

1. 検査情報
2. 冠動脈セグメント別所見（セグメント存在Observationと所見Observation）
3. サマリ

各項目はSEAMAT冠動脈CTマスタで定義された項目コードを保持して表現する。

セグメント存在Observationと、その `hasMember` が参照する所見Observationは、いずれも `result` から参照する。セグメント単位の階層は `hasMember` で、レポートに含まれるObservationの一覧は `result` で表現する。

#### セグメント存在と所見の整合

本Profileは、`result` が参照するObservationについて、以下のinvariantを定める。

| invariant | 内容 |
|---|---|
| `jp-coronaryct-dr-seg-1` | セグメント所見Observationは、同じセグメントのセグメント存在Observationの `hasMember` から参照されなければならない |
| `jp-coronaryct-dr-seg-2` | セグメント存在Observationの `hasMember` は、同じセグメントの所見Observationのみを参照しなければならない |
| `jp-coronaryct-dr-seg-3` | セグメント存在Observationは、1つのレポートにつきセグメントごとに1件までとする |
| `jp-coronaryct-dr-seg-4` | セグメント存在Observationの `hasMember` が参照するObservationは、`result` からも参照されなければならない |

セグメント存在ObservationがAbsentの場合に `hasMember` を持たないことは、セグメント存在Observationのinvariant `jp-coronaryct-seg-exist-1` で検証する。`jp-coronaryct-dr-seg-1` と組み合わせることで、Absentのセグメントに所見Observationが含まれないことが担保される。

これらのinvariantはFHIRPathの `resolve()` で参照先のObservationを参照する。参照先を解決できない環境（DiagnosticReportを単独で検証する場合等）では、違反を検出できない。その場合も、上記の規則は適用される。

#### 優位冠動脈との整合性（Warning）

優位冠動脈Observation（`CCT-25011-0`）と、seg4PD・seg15のセグメント存在Observationを `result.resolve()` で参照し、次のFHIRPath Invariantで再確認を促す。

| invariant | Warningの条件 |
|---|---|
| `jp-coronaryct-dr-dominance-1` | 右優位でseg4PDがAbsent、又はseg15がPresent |
| `jp-coronaryct-dr-dominance-2` | 左優位でseg4PDがPresent、又はseg15がAbsent |
| `jp-coronaryct-dr-dominance-3` | 優位冠動脈が右・左・バランス型のいずれかで、seg4PDとseg15がともにAbsent |

解剖学的変異を考慮し、これらはErrorではなくWarningとする。バランス型で両枝のPresentを必須にしない。優位性から存在状態を自動生成・変更しない。未記録・参照未解決の場合は明示された情報だけで検査するため、Warningがないことは整合性の証明ではない。

詳細および実装者向けの非規範的Python参考スクリプトは [優位冠動脈とセグメント存在の整合性](seamat-coronaryct-coronary-dominance-validation.html) を参照すること。

#### conclusion

SEAMATのサマリに含まれる診断内容は、構造化されたDiagnosis Observationとして保持するとともに、レポートを人が参照しやすいよう `DiagnosticReport.conclusion` にも表現できる。

`conclusion` は構造化Observationの代替ではない。

#### resultsInterpreter

読影医等、診断レポートの解釈責任者が明らかな場合は `resultsInterpreter` を使用する。実装例では、JP Coreの `JP_Practitioner` を利用できる場合はこれを使用する。

元データに解釈責任者の情報が存在しない場合、その値を推測して補完しない。

#### effective[x]

検査またはレポートが対象とする臨床的な日時を表現する場合は `effective[x]` を使用する。元システムから取得できる日時の意味を確認した上で設定する。

#### 文書として交換する場合（将来の実装に向けた指針）

本IGは冠動脈CTレポートの内容（DiagnosticReportおよびObservation）を定めるものであり、文書として交換するためのBundleおよびCompositionのProfileは定義しない。Bundleの識別子、文書の管理責任者、文書の版管理等は、交換基盤の運用に依存するためである。以下は、将来の実装に向けた指針である。

##### 既存の文書仕様に格納する場合

電子カルテ情報共有サービスの診療情報提供書、退院時サマリー等の文書に格納する場合は、当該文書仕様に従う。本ProfileはJP Coreの `JP_DiagnosticReport_Common` を基底とする `JP_DiagnosticReport_Radiology` を継承しているため、これらの文書の検査結果を格納するセクションから参照できる。

この場合、DiagnosticReportの `result` が参照するObservationも、同じ文書Bundleに含めること。

##### 冠動脈CTレポート単独の文書とする場合

冠動脈CTレポートを単独の文書（`type = document` のBundle）とする場合は、以下の構成を推奨する。

```text
Bundle (type = document)
├ Composition
│  type = CCT-25175-0（冠動脈CT検査レポート）
│  └ section CCT-25175-0 冠動脈CT検査レポート
│      entry → DiagnosticReport
│      ├ section CCT-25176-0 検査情報        entry → 検査情報 Observation
│      ├ section CCT-25177-0 セグメント所見  entry → セグメント存在 Observation
│      └ section CCT-25178-0 サマリ          entry → サマリ Observation
├ DiagnosticReport
├ Observation
└ Patient、Practitioner 等
```

- `Composition.type` にはSEAMAT冠動脈CTマスタのレポート種別コード `CCT-25175-0` を、セクションの `code` にはマスタのセクションコード（`CCT-25176-0`〜`CCT-25178-0`）を用いる。
- マスタの「レポート ＞ セクション」の階層を、入れ子のセクションで表現する。これは電子カルテ情報共有サービスの文書（構造情報セクションの下に内容セクションを置く形）と同じ構成である。
- DiagnosticReportを最上位のセクションに置く。FHIRの標準検索パラメータ（Compositionの `section`、`entry`）は最上位のセクションのみを対象とするため、この配置により `Composition?entry=DiagnosticReport/[id]` でDiagnosticReportから文書を検索できる。
- セグメント所見セクションの `entry` はセグメント存在Observationを参照する。所見Observationへは `hasMember` でたどる。
- Bundleの識別子、文書の管理責任者、版管理等は、交換基盤の規定に従う。

#### 検索と保存

文書Bundleとして保存した場合、標準の検索ではBundle内のObservationを値で検索できない。所見を検索する用途では、文書とは別に、DiagnosticReportおよびObservationを個別のリソースとして登録することを推奨する。

個別のリソースとして登録した場合の主な検索例を以下に示す。

| 目的 | 検索 |
|---|---|
| レポートと全所見を取得する | `DiagnosticReport?code=urn:oid:1.2.392.200250.3.2.100.700.19358409878\|CCT-25175-0&_include=DiagnosticReport:result` |
| 所見を含むレポートを探す | `DiagnosticReport?result=Observation/[id]` |
| 特定の所見を探す（例：高度狭窄） | `Observation?value-concept=urn:oid:1.2.392.200250.3.2.100.700.19358409878\|CCT-A018` |
| 欠如セグメントを探す（例：seg15） | `Observation?code=[セグメント存在のsystem]\|[seg15_existenceのコード]&value-concept=http://loinc.org\|LA9634-2` |
| あるセグメントの所見一式を取得する | `Observation?code=[セグメント存在のsystem]\|[segN_existenceのコード]&_include=Observation:has-member` |

セグメント存在の項目コードは、SEAMAT冠動脈CTマスタで正式に採番されるまで暫定コードである（[用語・コード体系](seamat-coronaryct-terminology.html)参照）。

#### Example

本IGでは用途の異なる2種類のExampleを示す。

- Screen Sample：提供された画面サンプルに存在する情報を中心にFHIR化した例
- Complete Example：Profileの実装方法を示すための合成データによる例

Screen Sampleでは、元資料に存在しない `performer` や `effective[x]` 等を、Warningを消す目的だけで追加しない。
