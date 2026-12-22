// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_SegmentExistence
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-segment-existence
Title: "SEAMAT 冠動脈CT セグメント存在 Observation Profile"
Description: "冠動脈セグメントが解剖学的に存在するか否かを表現し、当該セグメントの所見Observationをまとめる親となるObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_SegmentExistence"
* code from JP_CoronaryCT_SegmentExistenceItemCode_VS (required)
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept from JP_CoronaryCT_SegmentExistenceValue_VS (required)
* dataAbsentReason 0..0
* hasMember only Reference(JP_Observation_CoronaryCT_Stenosis or JP_Observation_CoronaryCT_Calcification or JP_Observation_CoronaryCT_PR or JP_Observation_CoronaryCT_LA or JP_Observation_CoronaryCT_SC or JP_Observation_CoronaryCT_NR or JP_Observation_CoronaryCT_Aneurysm or JP_Observation_CoronaryCT_Stent or JP_Observation_CoronaryCT_Graft or JP_Observation_CoronaryCT_SegmentComment)
* hasMember MS
* obeys jp-coronaryct-seg-exist-1

* ^experimental = true
