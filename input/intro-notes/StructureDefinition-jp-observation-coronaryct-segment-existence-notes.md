### 実装上の注意

#### 記録規則

- セグメントが存在しない場合は、当該セグメントのセグメント存在Observationを `LA9634-2`（Absent）として生成しなければならない。
- セグメントの所見Observationを生成する場合は、同じセグメントのセグメント存在Observationを `LA9633-4`（Present）として生成し、その `hasMember` から所見Observationを参照しなければならない。
- Absentのセグメント存在Observationは `hasMember` を持ってはならない。また、同一レポートに当該セグメントの所見Observationを含めてはならない。
- セグメント存在Observationは、1つのレポートにつきセグメントごとに1件までとする。
- 所見を記録せず、セグメント存在Observationも生成しないセグメントは「記録なし」として扱う。
- セグメントの存在が不明な場合は、本Observationを生成しない。`dataAbsentReason` は使用しない。

#### Absentの判断

Absentは、読影医がセグメントが存在しないと判断した結果を明示的に記録するものである。優位冠動脈の値等から機械的に導いて生成してはならない。

入力画面ではPresentを初期選択としてもよい。ただし、未確認の初期値を確定した観察結果として送信せず、読影医が確認したPresent又はAbsentを明示的に記録する。未記録をPresentと解釈しない。

優位冠動脈と後下行枝の整合性はDiagnosticReportのWarning Invariantで検証する（[参考資料](seamat-coronaryct-coronary-dominance-validation.html)）。

欠如の理由（優位性、先天的な欠如等）を記録する場合は、サマリの所見（`CoronaryCT_comment`）に記載する。

#### 既存データからのPresentの生成

セグメント存在の項目を持たない既存データで、あるセグメントに所見が記録されている場合は、Presentのセグメント存在Observationを生成し、所見を `hasMember` で参照する。セグメントが存在することは所見の記録から論理的に導かれるため、元資料に存在しない臨床情報を推測して補完することには当たらない。

#### 既存の選択肢との使い分け

| 状態 | 表現 |
|---|---|
| セグメントが存在しない | セグメント存在 = `LA9634-2`（Absent） |
| 低形成である | 狭窄 = `CCT-A019`（低形成） |
| 存在するが評価が困難である | 狭窄 = `CCT-A020`（診断困難） |
| 狭窄なし | 狭窄 = `LA15243-1`（なし(0%)） |
| 記録なし | セグメント存在・所見のObservationを生成しない |

#### 制約の検証

Absentのセグメント存在Observationが `hasMember` を持たないことは、本Profileのinvariant `jp-coronaryct-seg-exist-1` で検証する。

複数のObservationにまたがる規則（所見が同じセグメントのセグメント存在Observationの子であること等）は、`JP_DiagnosticReport_Radiology_CoronaryCT` のinvariantで検証する。詳細はDiagnosticReport Profileのページを参照すること。

#### DiagnosticReport.result

セグメント存在Observationと、その `hasMember` が参照する所見Observationは、いずれも `DiagnosticReport.result` から参照する。階層は `hasMember` で、レポートに含まれるObservationの一覧は `result` で表現する。
