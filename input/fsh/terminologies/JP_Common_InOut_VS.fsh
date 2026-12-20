ValueSet: JP_Common_InOut_VS
Id: jp-common-inout-vs
Title: "JP Core Common In-Out Type ValueSet"
Description: "入外区分の値セット"
* ^url = $JP_Common_InOut_VS
* ^status = #active
* ^experimental = false
* ^date = "2026-12-18"
* ^copyright = "Copyright 日本医療情報学会FHIR国内実装基盤研究会"

* $v3-ActCode#AMB "ambulatory"
* $v3-ActCode#AMB ^designation[0].language = #ja
* $v3-ActCode#AMB ^designation[0].value = "外来"

* $v3-ActCode#IMP "inpatient encounter"
* $v3-ActCode#IMP ^designation[0].language = #ja
* $v3-ActCode#IMP ^designation[0].value = "入院"