// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Summary.fsh
Profile: JP_Observation_CoronaryCT_Diagnosis
Parent: JP_Observation_CoronaryCT_Summary
Id: jp-observation-coronaryct-diagnosis
Title: "SEAMAT 冠動脈CT 診断 Observation"
Description: "SEAMAT冠動脈CTレポートのサマリにCoronaryCT_diagnosisとして記録される診断を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_Diagnosis"
* code = $SEAMAT_CCTLOCAL#CCT-25174-0 "CoronaryCT_diagnosis"
* value[x] only string
