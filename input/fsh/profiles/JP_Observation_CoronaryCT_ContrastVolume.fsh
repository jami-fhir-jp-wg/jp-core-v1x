// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_ContrastVolume
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-contrast-volume
Title: "SEAMAT 冠動脈CT 造影剤使用量 Observation"
Description: "冠動脈CT検査で使用した造影剤量を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ContrastVolume"
* code = $SEAMAT_CCTLOCAL#CCT-25007-0 "造影剤使用量"
* value[x] only Quantity
* valueQuantity.value 1..1
* valueQuantity.unit 1..1
* valueQuantity.unit = "mL"
* valueQuantity.system 1..1
* valueQuantity.system = $SEAMAT_UCUM
* valueQuantity.code 1..1
* valueQuantity.code = #mL
