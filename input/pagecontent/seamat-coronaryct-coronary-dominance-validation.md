## 検証規則

規範的な制約は [冠動脈CT DiagnosticReport Profile](StructureDefinition-jp-diagnosticreport-radiology-coronaryct.html) のFHIRPath Invariantで定義する。以下は読影結果の再確認を促すWarningであり、解剖学的変異を禁止するErrorではない。

| Invariant | Warningとなる明示的な記録 |
|---|---|
| jp-coronaryct-dr-dominance-1 | 右優位でseg4PDがAbsent、又はseg15がPresent |
| jp-coronaryct-dr-dominance-2 | 左優位でseg4PDがPresent、又はseg15がAbsent |
| jp-coronaryct-dr-dominance-3 | 右・左・バランス型のいずれかが記録され、seg4PDとseg15がともにAbsent |

seg4PDは右冠動脈由来の後下行枝、seg15は左回旋枝由来の後下行枝として扱う。バランス型では両方がPresentであることを強制しない。seg4AVやseg14の存在だけから優位性を判定しない。複数の条件が成立する場合は複数のWarningが生じ得る。

入力画面ではPresentを初期選択としてもよいが、読影医が確認した値を明示的に記録する。未確認の初期値を確定値として送信しない。未記録はPresentにもAbsentにも変換しない。優位冠動脈から存在状態を自動変更しない。

FHIRPathの `resolve()` が参照先を解決できない場合は、Warningが検出されない場合がある。レポートと参照されるObservationを同一の検証コンテキストに用意すること。優位性未記録や存在不明の場合は、評価できる明示的な値だけを検査する。Warningなしは完全に整合していることの証明ではない。

## 参考実装（非規範的）

以下のPython 3スクリプトは実装者向けの参考例であり、FHIRPath制約の代替ではない。FHIRの構造・用語・参照整合性全体は、別途FHIR Validatorで検証する。スクリプトは標準ライブラリのみを用い、SEAMATマスタのExcelファイルを必要としない。

例では、1件のDiagnosticReport JSONとローカルのObservation JSONを含むディレクトリを指定する。CLIは `Observation/id` 形式の相対参照のみを解決する。BundleのfullUrl、絶対参照やバージョン付き参照を扱う実装では、FHIRの参照規則に沿ったresolverを `check_dominance` に渡す。未解決・未記録・矛盾した値はINCOMPLETEとして別表示する。WarningやINCOMPLETEはリソースを書き換えず、終了コードはFHIR適合性を表さない。

暫定セグメント項目コードは正式採番後に置き換える。本IGのコード体系やInvariantが更新された場合は、参考実装も同時に更新する。

### 実行例

コードを `validate_coronaryct_report.py` として保存し、例えばSUSHI生成後に以下を実行する。

```sh
python3 validate_coronaryct_report.py \
  fsh-generated/resources/DiagnosticReport-SEAMATCompleteExampleDiagnosticReport.json \
  fsh-generated/resources
```

右優位、seg15がAbsentでseg4PDが未記録のComplete ExampleではWarningは発生せず、seg4PDの評価が不完全である旨を表示する。Screen Sampleのバランス型・両セグメントPresentではWarningは発生しない。

### Pythonサンプル

```python
"""Informative sample: dominance warnings for one coronary CT report.

No third-party dependencies. This is not a FHIR profile validator.
Usage: python3 validate_coronaryct_report.py REPORT.json RESOURCE_DIRECTORY
The CLI resolves local, relative Observation/id references only.
For other reference types, supply a context-aware resolver to check_dominance.
"""

import argparse
import json
from pathlib import Path

CCTLOCAL = "urn:oid:1.2.392.200250.3.2.100.700.19358409878"
LOINC = "http://loinc.org"
# Draft item codes. Update when official SEAMAT codes are assigned.
EXISTENCE_SYSTEM = (
    "http://jpfhir.jp/fhir/core/CodeSystem/JP_CoronaryCT_Provisional_CS"
)
EXISTENCE_ITEMS = {"seg4PD": "seg4PD_existence", "seg15": "seg15_existence"}
DOMINANCE_ITEM = "CCT-25011-0"
RIGHT, LEFT, BALANCED = "CCT-A014", "CCT-A015", "CCT-A016"
PRESENT, ABSENT = "LA9633-4", "LA9634-2"
PREFIX = "jp-coronaryct-dr-dominance-"


def codes(concept, system):
    return {
        coding.get("code")
        for coding in (concept or {}).get("coding", [])
        if coding.get("system") == system
    }


def check_dominance(report, resolve):
    """Return (warning IDs, incomplete reasons); never rewrite the report.

    resolve(reference) returns a resource in the report's context or None.
    An incomplete check is not proof of consistency. Warnings may still
    be found in the subset of explicitly available observations.
    """
    dominance = set()
    states = {segment: set() for segment in EXISTENCE_ITEMS}
    incomplete = []
    for reference in report.get("result", []):
        observation = resolve(reference)
        if not observation or observation.get("resourceType") != "Observation":
            incomplete.append("Unresolved Observation: " + str(reference))
            continue
        item = observation.get("code")
        value = observation.get("valueCodeableConcept")
        if DOMINANCE_ITEM in codes(item, CCTLOCAL):
            dominance.update(codes(value, CCTLOCAL) & {RIGHT, LEFT, BALANCED})
        for segment, item_code in EXISTENCE_ITEMS.items():
            if item_code in codes(item, EXISTENCE_SYSTEM):
                states[segment].update(codes(value, LOINC) & {PRESENT, ABSENT})

    r, l = states["seg4PD"], states["seg15"]
    warnings = []
    if RIGHT in dominance and (ABSENT in r or PRESENT in l):
        warnings.append(PREFIX + "1")
    if LEFT in dominance and (PRESENT in r or ABSENT in l):
        warnings.append(PREFIX + "2")
    if dominance and ABSENT in r and ABSENT in l:
        warnings.append(PREFIX + "3")

    if len(dominance) != 1:
        incomplete.append("Dominance missing or conflicting")
    for segment, values in states.items():
        if len(values) != 1:
            incomplete.append(segment + " existence missing or conflicting")
    return warnings, incomplete


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("report", type=Path)
    parser.add_argument("resource_directory", type=Path)
    args = parser.parse_args()
    report = json.loads(args.report.read_text(encoding="utf-8"))
    if report.get("resourceType") != "DiagnosticReport":
        parser.error("report must be a DiagnosticReport JSON resource")
    resources = {}
    for path in sorted(args.resource_directory.glob("*.json")):
        resource = json.loads(path.read_text(encoding="utf-8"))
        if resource.get("resourceType") == "Observation" and resource.get("id"):
            key = "Observation/" + resource["id"]
            if key in resources:
                parser.error("Duplicate local resource identity: " + key)
            resources[key] = resource
    warnings, incomplete = check_dominance(
        report, lambda ref: resources.get(ref.get("reference"))
    )
    for key in warnings:
        print("WARNING:", key)
    for reason in incomplete:
        print("INCOMPLETE:", reason)
    if not warnings and not incomplete:
        print("No dominance warnings")
    # Advisory only: this sample does not determine FHIR conformance.


if __name__ == "__main__":
    main()
```
