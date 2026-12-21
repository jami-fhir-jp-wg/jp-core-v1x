// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_CTModel
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-ct-model
Title: "SEAMAT 冠動脈CT 撮影機種 Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される撮影機種を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_CTModel"
* code = $SEAMAT_CCTLOCAL#CCT-25004-0 "撮影機種"
* value[x] only string
