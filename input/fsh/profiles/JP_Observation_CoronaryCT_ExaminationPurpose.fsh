// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_ExaminationPurpose
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-examination-purpose
Title: "SEAMAT 冠動脈CT 検査目的 Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される検査目的を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_ExaminationPurpose"
* code = $SEAMAT_CCTLOCAL#CCT-25002-0 "検査目的"
* value[x] only string
