// Imported from SEAMAT standalone IG 4b7cc42: Profiles-ExamInfo.fsh
Profile: JP_Observation_CoronaryCT_CalciumScore
Parent: JP_Observation_CoronaryCT_ExamInfo
Id: jp-observation-coronaryct-calcium-score
Title: "SEAMAT 冠動脈CT 石灰化スコア Observation"
Description: "SEAMAT冠動脈CTレポートの検査情報に記録される石灰化スコアを表現するObservation Profileである。"

* ^status = #draft
* ^url = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Observation_CoronaryCT_CalciumScore"
* code = $SEAMAT_CCTLOCAL#CCT-25012-0 "石灰化スコア"
* value[x] only Quantity
* valueQuantity.value 1..1
