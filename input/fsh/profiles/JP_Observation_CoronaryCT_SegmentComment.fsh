// Imported from SEAMAT standalone IG 4b7cc42: Profiles-Observation.fsh
Profile: JP_Observation_CoronaryCT_SegmentComment
Parent: JP_Observation_CoronaryCT_SegmentFindingItem
Id: jp-observation-coronaryct-segment-comment
Title: "SEAMAT 冠動脈CT セグメントコメント Observation Profile"
Description: "冠動脈セグメント単位の自由記載コメントを表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_SegmentComment"
* code from JP_CoronaryCT_CommentItemCode_VS (required)
* hasMember 0..0
* value[x] only string
