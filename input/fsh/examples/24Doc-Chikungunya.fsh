Instance: 24Doc-Chikungunya
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "24Doc - Chikungunya fever"
Description: "Example Document for Chikungunya fever"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9331adb23aab"
* type = #document
* timestamp = "2024-09-05T12:00:00+02:00"
* insert Entry(24Doc-Chikungunya-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(24Doc-Chikungunya-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(24Doc-Chikungunya-Spec)
* insert Entry(24Doc-Chikungunya-SR)
* insert Entry(24Doc-Chikungunya-DR)

Alias: $24Doc-Chikungunya-Comp = urn:uuid:cbbcbb8c-fc19-402c-b1d4-9c796fb2a9f8
Instance: 24Doc-Chikungunya-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9331adb23aab"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-09-05T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 2.9.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($24Doc-Chikungunya-Obs)

Alias: $24Doc-Chikungunya-Obs = urn:uuid:dbb29790-a4eb-4d2a-ae45-98bb2b5eb45b
Instance: 24Doc-Chikungunya-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#86515-4
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-07-25T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($24Doc-Chikungunya-Spec)

Alias: $24Doc-Chikungunya-Spec = urn:uuid:b22e5a28-98cd-46a7-a535-1459785a36ca
Instance: 24Doc-Chikungunya-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-07-23T14:20:00+02:00"

Alias: $24Doc-Chikungunya-SR = urn:uuid:c7f98f89-3553-42f4-a7fb-ccbcc263e16d
Instance: 24Doc-Chikungunya-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#86515-4
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($24Doc-Chikungunya-Spec)

Alias: $24Doc-Chikungunya-DR = urn:uuid:6a89b39a-6e01-4733-9cec-a91771224803
Instance: 24Doc-Chikungunya-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($24Doc-Chikungunya-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3401332d-6012-443f-9690-9331adb23aab"
* basedOn = Reference($24Doc-Chikungunya-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($24Doc-Chikungunya-Spec)
* result = Reference($24Doc-Chikungunya-Obs)
