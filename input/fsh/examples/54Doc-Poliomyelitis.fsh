Instance: 54Doc-Poliomyelitis
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "54Doc - Poliomyelitis"
Description: "Example Document for Polio"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:66e5d63d-423c-404b-8f54-85367c86b097"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(54Doc-Poliomyelitis-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(54Doc-Poliomyelitis-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(54Doc-Poliomyelitis-Spec)
* insert Entry(54Doc-Poliomyelitis-SR)
* insert Entry(54Doc-Poliomyelitis-DR)

Alias: $54Doc-Poliomyelitis-Comp = urn:uuid:d9e3feef-c643-43ea-bc51-767dd3e3ca1a
Instance: 54Doc-Poliomyelitis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:66e5d63d-423c-404b-8f54-85367c86b097"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($54Doc-Poliomyelitis-Obs)

Alias: $54Doc-Poliomyelitis-Obs = urn:uuid:b208b302-762b-4684-9613-2b76c21aa51a
Instance: 54Doc-Poliomyelitis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#73907-8
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($54Doc-Poliomyelitis-Spec)

Alias: $54Doc-Poliomyelitis-Spec = urn:uuid:e5518d4d-36a7-4109-b491-b24c5b115b76
Instance: 54Doc-Poliomyelitis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $54Doc-Poliomyelitis-SR = urn:uuid:ccdadba8-cd74-4a10-9ce6-833c992ef5b2
Instance: 54Doc-Poliomyelitis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#73907-8
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($54Doc-Poliomyelitis-Spec)

Alias: $54Doc-Poliomyelitis-DR = urn:uuid:c0fdffc7-f4b1-44c6-8d34-a25cb80a2ecf
Instance: 54Doc-Poliomyelitis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($54Doc-Poliomyelitis-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:66e5d63d-423c-404b-8f54-85367c86b097"
* basedOn = Reference($54Doc-Poliomyelitis-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($54Doc-Poliomyelitis-Spec)
* result = Reference($54Doc-Poliomyelitis-Obs)
