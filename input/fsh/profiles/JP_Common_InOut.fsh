// ==============================
//   Extension 定義
// ==============================
Extension: JP_Common_InOut
Id: jp-common-inout
Title: "JP Core Common In-Out Extension"
Description: "診療行為の入外区分について記述する。"
Context: DomainResource
* ^url = $JP_Common_InOut
* ^status = #active
* ^date = "2026-12-18"
* ^purpose = "任意のリソースにおいて診療行為の入外区分を記述できるようにする。"
* . ^short = "入外区分"
* . ^definition = "診療行為の入外区分を記述するための拡張"
* url = $JP_Common_InOut (exactly)
* value[x] 1..1
* value[x] only CodeableConcept
* valueCodeableConcept.coding from $JP_Common_InOut_VS (required)
* valueCodeableConcept.coding 1..1
* valueCodeableConcept.coding.system = $v3-ActCode (exactly)
* valueCodeableConcept.coding.code 1..1
* value[x] ^short = "入外区分"
* value[x] ^definition = "診療行為の入外区分を記述する"
