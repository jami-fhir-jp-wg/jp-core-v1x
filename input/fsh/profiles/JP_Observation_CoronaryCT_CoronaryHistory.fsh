// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_CoronaryHistory
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-coronary-history
Title: "SEAMAT 冠動脈CT 冠動脈既往 Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される冠動脈既往を表現するObservation Profileである。複数選択は複数のObservationとして表現する。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_CoronaryHistory"
* code = $SEAMAT_CCTLOCAL#CCT-25003-0 "冠動脈既往"
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_CoronaryHistoryValue_VS (required)
