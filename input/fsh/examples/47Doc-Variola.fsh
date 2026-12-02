Instance: 47Doc-Variola
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "47Doc - Variola"
Description: "Example Document for Variola"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d6d0384d-a77c-461f-905d-158e62837759"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(47Doc-Variola-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(47Doc-Variola-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(47Doc-Variola-Spec)
* insert Entry(47Doc-Variola-SR)
* insert Entry(47Doc-Variola-DR)

Alias: $47Doc-Variola-Comp = urn:uuid:15747b2b-74f1-4c35-a1b4-0bc61d34a88f
Instance: 47Doc-Variola-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d6d0384d-a77c-461f-905d-158e62837759"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($47Doc-Variola-Obs)

Alias: $47Doc-Variola-Obs = urn:uuid:e58bb026-2902-4d7f-9c4f-805a39a8821a
Instance: 47Doc-Variola-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#41856-6
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($47Doc-Variola-Spec)

Alias: $47Doc-Variola-Spec = urn:uuid:05fac639-7614-43b9-85e4-a9959e4f432e
Instance: 47Doc-Variola-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $47Doc-Variola-SR = urn:uuid:8c2ffef9-ba67-4da5-bae3-0d1386771850
Instance: 47Doc-Variola-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#41856-6
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($47Doc-Variola-Spec)

Alias: $47Doc-Variola-DR = urn:uuid:03f3bed9-709f-4279-9953-3e5470c83cc3
Instance: 47Doc-Variola-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($47Doc-Variola-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d6d0384d-a77c-461f-905d-158e62837759"
* basedOn = Reference($47Doc-Variola-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($47Doc-Variola-Spec)
* result = Reference($47Doc-Variola-Obs)
