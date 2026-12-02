Instance: 38Doc-Anthrax
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "38Doc - Anthrax"
Description: "Example Document for Bacillus anthracis"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:567b86db-a704-43e8-82e2-5d7fdef9c24b"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(38Doc-Anthrax-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(38Doc-Anthrax-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(38Doc-Anthrax-Spec)
* insert Entry(38Doc-Anthrax-SR)
* insert Entry(38Doc-Anthrax-DR)

Alias: $38Doc-Anthrax-Comp = urn:uuid:a0cea5ab-bc45-426a-b561-c2e45cf2c612
Instance: 38Doc-Anthrax-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:567b86db-a704-43e8-82e2-5d7fdef9c24b"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($38Doc-Anthrax-Obs)

Alias: $38Doc-Anthrax-Obs = urn:uuid:115b0991-f76d-4bc4-9893-a425d07aeb11
Instance: 38Doc-Anthrax-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#31726-3
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($38Doc-Anthrax-Spec)

Alias: $38Doc-Anthrax-Spec = urn:uuid:201ad70f-49f3-400c-a4e6-be65c0e696b6
Instance: 38Doc-Anthrax-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $38Doc-Anthrax-SR = urn:uuid:7fd09205-8d39-443c-9ab6-9134ca29d718
Instance: 38Doc-Anthrax-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#31726-3
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($38Doc-Anthrax-Spec)

Alias: $38Doc-Anthrax-DR = urn:uuid:54fd75a8-edec-4b9a-bc6c-0cbb8e0b058c
Instance: 38Doc-Anthrax-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($38Doc-Anthrax-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:567b86db-a704-43e8-82e2-5d7fdef9c24b"
* basedOn = Reference($38Doc-Anthrax-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($38Doc-Anthrax-Spec)
* result = Reference($38Doc-Anthrax-Obs)
