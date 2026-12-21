// Imported from SEAMAT standalone IG 4b7cc42: generated/ValueSets-SegmentFindings.fsh
ValueSet: JP_CoronaryCT_SegmentFindingPresence_VS
Id: jp-coronaryct-segment-finding-presence-vs
Title: "JP Coronary CT Segment Finding Presence ValueSet"
Description: "冠動脈セグメント所見について、所見あり、所見なし、判定不能を明示的に表現するValueSetである。SEAMAT冠動脈CTマスタでYesのみが定義される所見項目に対し、本IGではNoおよびUnable to determineを追加する。"
* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/ValueSet/JP_CoronaryCT_SegmentFindingPresence_VS"
* ^experimental = false

* $Loinc_CS|2.82#LA33-6
* $Loinc_CS|2.82#LA32-8
* $Loinc_CS|2.82#LA11137-9
