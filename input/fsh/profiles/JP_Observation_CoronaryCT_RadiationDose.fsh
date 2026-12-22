// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_RadiationDose
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-radiation-dose
Title: "SEAMAT 冠動脈CT 線量 Observation"
Description: "冠動脈CT検査に記録される線量を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_RadiationDose"
* code = $SEAMAT_CCTLOCAL#CCT-25008-0 "線量"
* value[x] only Quantity
* valueQuantity.value 1..1
* valueQuantity.unit 1..1
* valueQuantity.unit = "mGy"
* valueQuantity.system 1..1
* valueQuantity.system = $SEAMAT_UCUM
* valueQuantity.code 1..1
* valueQuantity.code = #mGy
