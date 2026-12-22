// Migrated example snapshot from SEAMAT standalone IG 4b7cc42
// ------------------------------------------------------------
// GENERATED FILE - DO NOT EDIT MANUALLY
// Example source:
//   examples/source/coronary_ct_screen_sample.json
// Terminology source:
//   CoronaryCT_20250530.xlsx
// Generator:
//   scripts/generate_screen_sample_examples.py
// ------------------------------------------------------------

Instance: SEAMATScreenSamplePatient
InstanceOf: JP_Patient
Usage: #example
Title: "SEAMAT 冠動脈CT 画面サンプル 患者"
Description: "SEAMAT冠動脈CTレポート画面サンプルをFHIR化するために使用する最小限の患者Exampleである。"

* identifier[0].system = "https://example.org/fhir/seamat/coronaryct/sid/patient-id"
* identifier[0].value = "screen-sample-01"
* active = true


Instance: SEAMATScreenSampleClinicalDiagnosis
InstanceOf: JP_Observation_CoronaryCT_ClinicalDiagnosis
Usage: #example
Title: "SEAMAT 画面サンプル 臨床診断"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成した検査情報Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25001-0 "臨床診断"
* subject = Reference(SEAMATScreenSamplePatient)
* valueString = "依頼病名：狭心症"


Instance: SEAMATScreenSampleExaminationPurpose
InstanceOf: JP_Observation_CoronaryCT_ExaminationPurpose
Usage: #example
Title: "SEAMAT 画面サンプル 検査目的"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成した検査情報Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25002-0 "検査目的"
* subject = Reference(SEAMATScreenSamplePatient)
* valueString = "検査目的：スクリーニング\n主訴：労作時胸痛\n希望事項：冠動脈狭窄のスクリーニングをお願いします。"


Instance: SEAMATScreenSampleImageQuality
InstanceOf: JP_Observation_CoronaryCT_ImageQuality
Usage: #example
Title: "SEAMAT 画面サンプル 画像の質"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成した検査情報Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25009-0 "画像の質"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $SEAMAT_CCTLOCAL#CCT-A006 "良好"


Instance: SEAMATScreenSampleCoronaryDominance
InstanceOf: JP_Observation_CoronaryCT_CoronaryDominance
Usage: #example
Title: "SEAMAT 画面サンプル 優位冠動脈"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成した検査情報Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25011-0 "優位冠動脈"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $SEAMAT_CCTLOCAL#CCT-A016 "バランス型"


Instance: SEAMATScreenSampleSeg1Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg1_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25013-0 "seg1_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg1Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg1_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25029-0 "seg1_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg1Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg1_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg1_existence "seg1_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg1Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg1Calcification)


Instance: SEAMATScreenSampleSeg2Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg2_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25014-0 "seg2_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15328-0 "50-69%"


Instance: SEAMATScreenSampleSeg2Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg2_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25030-0 "seg2_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg2Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg2_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg2_existence "seg2_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg2Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg2Calcification)


Instance: SEAMATScreenSampleSeg3Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg3_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25015-0 "seg3_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg3Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg3_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25031-0 "seg3_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg3Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg3_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg3_existence "seg3_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg3Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg3Calcification)


Instance: SEAMATScreenSampleSeg4PDStenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg4PD_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25017-0 "seg4PD_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg4PDCalcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg4PD_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25033-0 "seg4PD_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg4PDExistence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg4PD_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg4PD_existence "seg4PD_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg4PDStenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg4PDCalcification)


Instance: SEAMATScreenSampleSeg4AVStenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg4AV_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25016-0 "seg4AV_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg4AVCalcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg4AV_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25032-0 "seg4AV_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg4AVExistence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg4AV_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg4AV_existence "seg4AV_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg4AVStenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg4AVCalcification)


Instance: SEAMATScreenSampleSeg5Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg5_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25018-0 "seg5_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg5Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg5_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25034-0 "seg5_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg5Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg5_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg5_existence "seg5_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg5Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg5Calcification)


Instance: SEAMATScreenSampleSeg6Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg6_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25019-0 "seg6_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $SEAMAT_CCTLOCAL#CCT-A018 "高度(70-99%)"


Instance: SEAMATScreenSampleSeg6Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg6_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25035-0 "seg6_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg6Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg6_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg6_existence "seg6_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg6Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg6Calcification)


Instance: SEAMATScreenSampleSeg7Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg7_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25020-0 "seg7_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15253-0 "100%"


Instance: SEAMATScreenSampleSeg7Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg7_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25036-0 "seg7_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg7Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg7_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg7_existence "seg7_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg7Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg7Calcification)


Instance: SEAMATScreenSampleSeg8Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg8_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25021-0 "seg8_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg8Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg8_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25037-0 "seg8_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg8Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg8_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg8_existence "seg8_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg8Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg8Calcification)


Instance: SEAMATScreenSampleSeg9Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg9_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25022-0 "seg9_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg9Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg9_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25038-0 "seg9_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg9Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg9_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg9_existence "seg9_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg9Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg9Calcification)


Instance: SEAMATScreenSampleSeg10Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg10_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25023-0 "seg10_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $SEAMAT_CCTLOCAL#CCT-A018 "高度(70-99%)"


Instance: SEAMATScreenSampleSeg10Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg10_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25039-0 "seg10_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg10Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg10_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg10_existence "seg10_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg10Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg10Calcification)


Instance: SEAMATScreenSampleSeg11Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg11_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25024-0 "seg11_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg11Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg11_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25040-0 "seg11_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg11Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg11_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg11_existence "seg11_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg11Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg11Calcification)


Instance: SEAMATScreenSampleSeg12Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg12_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25025-0 "seg12_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg12Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg12_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25041-0 "seg12_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg12Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg12_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg12_existence "seg12_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg12Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg12Calcification)


Instance: SEAMATScreenSampleSeg13Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg13_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25026-0 "seg13_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15253-0 "100%"


Instance: SEAMATScreenSampleSeg13Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg13_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25042-0 "seg13_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg13Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg13_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg13_existence "seg13_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg13Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg13Calcification)


Instance: SEAMATScreenSampleSeg14Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg14_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25027-0 "seg14_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg14Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg14_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25043-0 "seg14_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg14Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg14_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg14_existence "seg14_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg14Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg14Calcification)


Instance: SEAMATScreenSampleSeg15Stenosis
InstanceOf: JP_Observation_CoronaryCT_Stenosis
Usage: #example
Title: "SEAMAT 画面サンプル seg15_Stenosis"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25028-0 "seg15_Stenosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA15243-1 "0%"


Instance: SEAMATScreenSampleSeg15Calcification
InstanceOf: JP_Observation_CoronaryCT_Calcification
Usage: #example
Title: "SEAMAT 画面サンプル seg15_calcification"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したセグメント所見Observationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25044-0 "seg15_calcification"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA137-2 "None"


Instance: SEAMATScreenSampleSeg15Existence
InstanceOf: JP_Observation_CoronaryCT_SegmentExistence
Usage: #example
Title: "SEAMAT 画面サンプル seg15_existence"
Description: "画面サンプルに当該セグメントの所見が記録されていることから、セグメントが存在すること（Present）を導いて作成したセグメント存在Observationである。画面サンプル自体はセグメントの存在を記録していない。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTPROV#seg15_existence "seg15_existence"
* subject = Reference(SEAMATScreenSamplePatient)
* valueCodeableConcept = $Loinc_CS|2.82#LA9633-4 "Present"
* hasMember[0] = Reference(SEAMATScreenSampleSeg15Stenosis)
* hasMember[1] = Reference(SEAMATScreenSampleSeg15Calcification)


Instance: SEAMATScreenSampleSummaryComment
InstanceOf: JP_Observation_CoronaryCT_Comment
Usage: #example
Title: "SEAMAT 画面サンプル サマリ所見"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルのサマリ所見を表現するObservationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25173-0 "CoronaryCT_comment"
* subject = Reference(SEAMATScreenSamplePatient)
* valueString = "Total Ca score= 62 AU.\n左右冠動脈に位置異常、走行異常は認めません。\nRCA: #2近位に非石灰化プラークによる70%程の狭窄を疑います(図2)。\nLMT: 有意狭窄は指摘できません。\nLAD: #6には非石灰化優位プラークによるdiffuseな70-90%狭窄を疑います(図3)。また、#7には約5mm長のCTOを疑います。D1近位にも高度な狭窄を疑います(図4)。\nLCX: #13に以上にshort segmentのCTOを疑います。\nその他: 心筋壁に病的な肥厚や菲薄化は指摘できません。\n\n肺内に特記すべき異常は指摘できません。\n縦隔に有意な腫大リンパ節は指摘できません。胸水貯留なし。\n結腸憩室を散見します。腎嚢胞あり。"


Instance: SEAMATScreenSampleDiagnosis
InstanceOf: JP_Observation_CoronaryCT_Diagnosis
Usage: #example
Title: "SEAMAT 画面サンプル 診断"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルの診断を表現するObservationである。"

* status = #final
* category[first] = $JP_SimpleObservationCategory_CS#imaging
* code = $SEAMAT_CCTLOCAL#CCT-25174-0 "CoronaryCT_diagnosis"
* subject = Reference(SEAMATScreenSamplePatient)
* valueString = "多枝病変疑い"


Instance: SEAMATScreenSampleDiagnosticReport
InstanceOf: JP_DiagnosticReport_Radiology_CoronaryCT
Usage: #example
Title: "SEAMAT 冠動脈CT 画面サンプル DiagnosticReport"
Description: "提供されたSEAMAT冠動脈CTレポート画面サンプルから作成したDiagnosticReportである。"

* status = #final
* category[first] = $Loinc_CS#LP29684-5 "放射線"
* category[second] = $dicom-ontology#CT
* code = $SEAMAT_CCTLOCAL#CCT-25175-0 "Coronary CT examination report"
* subject = Reference(SEAMATScreenSamplePatient)
* conclusion = "多枝病変疑い"
* result[0] = Reference(SEAMATScreenSampleClinicalDiagnosis)
* result[+] = Reference(SEAMATScreenSampleExaminationPurpose)
* result[+] = Reference(SEAMATScreenSampleImageQuality)
* result[+] = Reference(SEAMATScreenSampleCoronaryDominance)
* result[+] = Reference(SEAMATScreenSampleSeg1Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg1Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg2Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg2Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg3Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg3Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg4PDStenosis)
* result[+] = Reference(SEAMATScreenSampleSeg4PDCalcification)
* result[+] = Reference(SEAMATScreenSampleSeg4AVStenosis)
* result[+] = Reference(SEAMATScreenSampleSeg4AVCalcification)
* result[+] = Reference(SEAMATScreenSampleSeg5Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg5Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg6Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg6Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg7Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg7Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg8Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg8Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg9Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg9Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg10Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg10Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg11Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg11Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg12Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg12Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg13Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg13Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg14Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg14Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg15Stenosis)
* result[+] = Reference(SEAMATScreenSampleSeg15Calcification)
* result[+] = Reference(SEAMATScreenSampleSeg1Existence)
* result[+] = Reference(SEAMATScreenSampleSeg2Existence)
* result[+] = Reference(SEAMATScreenSampleSeg3Existence)
* result[+] = Reference(SEAMATScreenSampleSeg4PDExistence)
* result[+] = Reference(SEAMATScreenSampleSeg4AVExistence)
* result[+] = Reference(SEAMATScreenSampleSeg5Existence)
* result[+] = Reference(SEAMATScreenSampleSeg6Existence)
* result[+] = Reference(SEAMATScreenSampleSeg7Existence)
* result[+] = Reference(SEAMATScreenSampleSeg8Existence)
* result[+] = Reference(SEAMATScreenSampleSeg9Existence)
* result[+] = Reference(SEAMATScreenSampleSeg10Existence)
* result[+] = Reference(SEAMATScreenSampleSeg11Existence)
* result[+] = Reference(SEAMATScreenSampleSeg12Existence)
* result[+] = Reference(SEAMATScreenSampleSeg13Existence)
* result[+] = Reference(SEAMATScreenSampleSeg14Existence)
* result[+] = Reference(SEAMATScreenSampleSeg15Existence)
* result[+] = Reference(SEAMATScreenSampleSummaryComment)
* result[+] = Reference(SEAMATScreenSampleDiagnosis)
