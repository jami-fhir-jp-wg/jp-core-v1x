Instance:  jp-composition-progressnote-fdar-example-1
InstanceOf: JP_Composition_ProgressNote_FDAR
Title: "JP Core Composition ProgressNote FDAR Example 看護記録"
Description: "FDAR形式経過記録の例"
Usage: #example
* meta.lastUpdated = "2024-08-19T11:07:20+09:00"
* meta.profile = "http://jpfhir.jp/fhir/core/StructureDefinition/JP_Composition_ProgressNote_FDAR"
* extension[0].url = "http://hl7.org/fhir/StructureDefinition/composition-clinicaldocument-versionNumber"
* extension[=].valueString = "1"
* extension[+].url = $JP_Common_InOut
* extension[=].valueCodeableConcept.coding[0] = $v3-ActCode#IMP "入院"
* extension[=].valueCodeableConcept.text = "入院"
* identifier.system = "http://myhospital.com/fhir/System/composition/1311234567"
* identifier.value = "00000040.1234"
* status = #final
* type = $Loinc_CS#28623-7 "Nurse Progress note"
* category = $Loinc_CS#28623-7 "Nurse Progress note"
* subject = Reference(Patient/00000040)
* date = "2024-08-19T11:00:02+09:00"
* author = Reference(Practitioner/1234567)
* title = "看護記録"
* custodian = Reference(Organization/1311234567) "ＭＹ病院"

* event[+].code.coding[0] = $JP_Composition_EventType_CS#consul-datetime "診察日時"
* event[=].period.start = "2024-08-19T11:00:02+09:00"
* event[=].period.end = "2024-08-19T11:00:02+09:00"

* section[0].title = "Focus Section"
* section[=].code = $JP_Composition_Section_ProgressNote_FDAR_CS#F "Focus Section"
* section[=].text.status = #additional
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>術後創部疼痛</p></div>"

* section[+].title = "Data Section"
* section[=].code = $JP_Composition_Section_ProgressNote_FDAR_CS#D "Data Section"
* section[=].text.status = #additional
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>「傷口が痛くて動けない」と訴えあり。NRS 7/10。血圧148/86 mmHg、脈拍92回/分。体動時に顔をしかめる様子あり。創部の出血、発赤なし。</p></div>"

* section[+].title = "Action Section"
* section[=].code = $JP_Composition_Section_ProgressNote_FDAR_CS#A "Action Section"
* section[=].text.status = #additional
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>医師の指示に基づき鎮痛薬を投与。安楽な体位に調整し、創部を支持しながら体動する方法を説明した。</p></div>"

* section[+].title = "Response Section"
* section[=].code = $JP_Composition_Section_ProgressNote_FDAR_CS#R "Response Section"
* section[=].text.status = #additional
* section[=].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>投与30分後、NRS 3/10に低下。「先ほどより楽になった」と発言あり。自力で体位変換可能となった。</p><p/></div>"
