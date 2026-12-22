// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_Stenosis
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-stenosis
Title: "SEAMAT 冠動脈CT 狭窄 Observation Profile"
Description: "冠動脈セグメント単位の狭窄所見を表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_Stenosis"
* code from JP_CoronaryCT_StenosisItemCode_VS (required)
* hasMember 0..0
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_StenosisValue_VS (required)
