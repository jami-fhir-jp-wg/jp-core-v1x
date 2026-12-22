### 冠動脈CT DiagnosticReport

このProfileは、SEAMAT冠動脈CT検査レポート全体をFHIR `DiagnosticReport` として表現するためのProfileである。

JP Coreの `JP_DiagnosticReport_Radiology` を基盤とし、SEAMAT冠動脈CTマスタで定義される検査情報、冠動脈セグメント別所見およびサマリを、`result` から参照される構造化 `Observation` として表現する。

本Profileでは、レポート全体と個々の構造化項目を分離し、以下の考え方で表現する。

- `DiagnosticReport`：冠動脈CT検査レポート全体
- `Observation`：検査情報、セグメント別所見、サマリ等の個別項目
- `DiagnosticReport.result`：本IGで定義するReport Item Observationへの参照
- `DiagnosticReport.conclusion`：サマリの診断内容を人が読める文字列として表現

患者、医療従事者等についてJP Core Profileが定義されている場合は、JP Core Profileを利用する。

元のSEAMAT情報に存在しない値を、FHIRリソースを完全に見せる目的だけで推測して追加しない。
