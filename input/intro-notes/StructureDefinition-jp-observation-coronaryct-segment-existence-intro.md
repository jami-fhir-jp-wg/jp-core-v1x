### 冠動脈CT セグメント存在 Observation

このProfileは、冠動脈セグメントが解剖学的に存在するか否かを表現する。あわせて、当該セグメントの所見Observationを `hasMember` で参照し、セグメント単位にまとめる親となる。

```text
セグメント存在 Observation（例：seg6_existence = Present）
└ hasMember
   ├ 狭窄 Observation（seg6_Stenosis）
   ├ PR Observation（seg6_PR）
   └ LA Observation（seg6_LA）
```

値はLOINC Answer Codeで表す。

| 意味 | LOINC Answer Code | LOINC display |
|---|---|---|
| セグメントが存在する | `LA9633-4` | Present |
| セグメントが存在しない | `LA9634-2` | Absent |

<div class="note-to-balloters" markdown="1">
**暫定コードについて**：セグメントの存在を表す項目（`segN_existence`）は、SEAMAT冠動脈CTマスタへの追加を提案中であり、正式な項目コードは未採番である。正式な項目コードが採番されるまでの間、本IGは暫定CodeSystem（`http://jpfhir.jp/fhir/core/CodeSystem/JP_CoronaryCT_Provisional_CS`）の暫定コードを `Observation.code` に用いる。正式な項目コードの採番後は、CCT-LOCALの項目コードに置き換える。
</div>
