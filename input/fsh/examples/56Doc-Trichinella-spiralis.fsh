Instance: 56Doc-Trichinella-spiralis
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "56Doc - Trichinella spiralis"
Description: "Example Document for Trichinella"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b4d9ac50-e72b-4404-adbf-b6006e396e34"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(56Doc-Trichinella-spiralis-Comp)
* insert Entry(Pat-AntoineDupont-Initials)
* insert Entry(Org-SanLab)
* insert Entry(56Doc-Trichinella-spiralis-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(56Doc-Trichinella-spiralis-Spec)
* insert Entry(56Doc-Trichinella-spiralis-SR)
* insert Entry(56Doc-Trichinella-spiralis-DR)

Alias: $56Doc-Trichinella-spiralis-Comp = urn:uuid:7fb8e916-e27c-4ca6-98c1-da6e5be60a37
Instance: 56Doc-Trichinella-spiralis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b4d9ac50-e72b-4404-adbf-b6006e396e34"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont-Initials)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($56Doc-Trichinella-spiralis-Obs)

Alias: $56Doc-Trichinella-spiralis-Obs = urn:uuid:20b76b2c-7f6b-496d-aada-dface60cf531
Instance: 56Doc-Trichinella-spiralis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#23499-7
* subject = Reference($Pat-AntoineDupont-Initials)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($56Doc-Trichinella-spiralis-Spec)

Alias: $56Doc-Trichinella-spiralis-Spec = urn:uuid:58fbf06c-2856-48e7-a07a-8b094eb61d8c
Instance: 56Doc-Trichinella-spiralis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont-Initials)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $56Doc-Trichinella-spiralis-SR = urn:uuid:328627a3-185c-446c-88bf-09e65f06e283
Instance: 56Doc-Trichinella-spiralis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#23499-7
* subject = Reference($Pat-AntoineDupont-Initials)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($56Doc-Trichinella-spiralis-Spec)

Alias: $56Doc-Trichinella-spiralis-DR = urn:uuid:156e37d2-43fd-4bd9-b596-ff9856ea0360
Instance: 56Doc-Trichinella-spiralis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($56Doc-Trichinella-spiralis-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b4d9ac50-e72b-4404-adbf-b6006e396e34"
* basedOn = Reference($56Doc-Trichinella-spiralis-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont-Initials)
* performer = Reference($Org-SanLab)
* specimen = Reference($56Doc-Trichinella-spiralis-Spec)
* result = Reference($56Doc-Trichinella-spiralis-Obs)
