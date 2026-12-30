// Imported from SEAMAT standalone IG 4b7cc42: generated/ValueSets-SegmentFindings.fsh
ValueSet: JP_CoronaryCT_StenosisValue_VS
Id: jp-coronaryct-stenosis-value-vs
Title: "JP Coronary CT Stenosis ValueSet"
Description: "SEAMAT冠動脈CTマスタで定義された狭窄所見の選択値を収載するValueSetである。"
* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/ValueSet/JP_CoronaryCT_StenosisValue_VS"
* ^experimental = false

* $Loinc_CS|2.82#LA15243-1
* $SEAMAT_CCTLOCAL#CCT-A017 "軽度(1-49%)"
* $Loinc_CS|2.82#LA15328-0
* $SEAMAT_CCTLOCAL#CCT-A018 "高度(70-99%)"
* $Loinc_CS|2.82#LA15253-0
* $SEAMAT_CCTLOCAL#CCT-A019 "低形成"
* $SEAMAT_CCTLOCAL#CCT-A020 "診断困難"
