// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Summary.fsh
Profile: JP_Observation_CoronaryCT_Comment
Parent: JP_Observation_CoronaryCT_Summary
Id: jp-observation-coronaryct-comment
Title: "SEAMAT 冠動脈CT 所見 Observation"
Description: "SEAMAT冠動脈CTレポートのサマリにCoronaryCT_commentとして記録される所見本文を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_Comment"
* code = $SEAMAT_CCTLOCAL#CCT-25173-0 "CoronaryCT_comment"
* value[x] only string
