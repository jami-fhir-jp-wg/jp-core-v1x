
### 入外区分の記述方法

本拡張では、CodeableConcept型を使用して入外区分を記述する。

### 用語定義

入外区分の標準コードとしてHL7 V3のActCodeコードシステムの使用を推奨する。

| 分類 | 用語集 | URI |
|-----|----|----|
| 入外区分 | HL7 V3 ActCodeコードシステム | http://terminology.hl7.org/CodeSystem/v3-ActCode |

### 使用例

```json
{
  "extension": [
    {
      "url": "http://jpfhir.jp/fhir/core/Extension/StructureDefinition/JP_Common_InOut",
      "valueCodeableConcept": {
        "coding": [
          {
            "system": "http://terminology.hl7.org/CodeSystem/v3-ActCode",
            "code": "IMP",
            "display": "入院"
          }
        ]
      }
    }
  ]
}
```

{% include markdown-link-references.md %}

