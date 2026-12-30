// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_CoronaryDominance
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-coronary-dominance
Title: "SEAMAT 冠動脈CT 優位冠動脈 Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される優位冠動脈を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_CoronaryDominance"
* code = $SEAMAT_CCTLOCAL#CCT-25011-0 "優位冠動脈"
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_CoronaryDominanceValue_VS (required)
