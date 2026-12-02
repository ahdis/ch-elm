Instance: 37Doc-Zika
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "37Doc - Zika"
Description: "Example Document for Zika"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:237a1ca9-ec28-415c-8d1e-c9085bb01097"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(37Doc-Zika-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(37Doc-Zika-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(37Doc-Zika-Spec)
* insert Entry(37Doc-Zika-SR)
* insert Entry(37Doc-Zika-DR)

Alias: $37Doc-Zika-Comp = urn:uuid:09afd659-f32a-494c-8131-7e038e5f84f2
Instance: 37Doc-Zika-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:237a1ca9-ec28-415c-8d1e-c9085bb01097"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($37Doc-Zika-Obs)

Alias: $37Doc-Zika-Obs = urn:uuid:181f5474-0da5-4181-add5-e2308ce7559c
Instance: 37Doc-Zika-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#82731-1
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($37Doc-Zika-Spec)

Alias: $37Doc-Zika-Spec = urn:uuid:05a9de71-e7bf-4254-9397-699d682c0f66
Instance: 37Doc-Zika-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $37Doc-Zika-SR = urn:uuid:00bb99dd-e84a-4e42-b74b-97fffc57293e
Instance: 37Doc-Zika-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#82731-1
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($37Doc-Zika-Spec)

Alias: $37Doc-Zika-DR = urn:uuid:23c2bda2-ea60-400d-86af-6471e8fd4926
Instance: 37Doc-Zika-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($37Doc-Zika-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:237a1ca9-ec28-415c-8d1e-c9085bb01097"
* basedOn = Reference($37Doc-Zika-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($37Doc-Zika-Spec)
* result = Reference($37Doc-Zika-Obs)
