// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_HeartRate
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-heart-rate
Title: "SEAMAT 冠動脈CT 撮影時心拍数 Observation"
Description: "冠動脈CT検査時の心拍数を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_HeartRate"
* code = $SEAMAT_CCTLOCAL#CCT-25005-0 "撮影時心拍数"
* value[x] only Quantity
* valueQuantity.value 1..1
* valueQuantity.unit 1..1
* valueQuantity.unit = "/分"
* valueQuantity.system 1..1
* valueQuantity.system = $SEAMAT_UCUM
* valueQuantity.code 1..1
* valueQuantity.code = #"/min"
