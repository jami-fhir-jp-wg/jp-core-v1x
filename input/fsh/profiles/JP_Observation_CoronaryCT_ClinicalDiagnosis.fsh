// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_ClinicalDiagnosis
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-clinical-diagnosis
Title: "SEAMAT 冠動脈CT 臨床診断 Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される臨床診断を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ClinicalDiagnosis"
* code = $SEAMAT_CCTLOCAL#CCT-25001-0 "臨床診断"
* value[x] only string
