Instance: 51Doc-Gelbfieber
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "51Doc - Gelbfieber"
Description: "Example Document for Yellow fever-virus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:63820266-2a8b-4a7d-8fad-6426de23cda5"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(51Doc-Gelbfieber-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(51Doc-Gelbfieber-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(51Doc-Gelbfieber-Spec)
* insert Entry(51Doc-Gelbfieber-SR)
* insert Entry(51Doc-Gelbfieber-DR)

Alias: $51Doc-Gelbfieber-Comp = urn:uuid:bb0a289d-79ad-47ee-a4b8-50f46998c0ac
Instance: 51Doc-Gelbfieber-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:63820266-2a8b-4a7d-8fad-6426de23cda5"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($51Doc-Gelbfieber-Obs)

Alias: $51Doc-Gelbfieber-Obs = urn:uuid:52256d69-ef5a-45a6-8a7f-e0ee2b751d11
Instance: 51Doc-Gelbfieber-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#41216-3
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($51Doc-Gelbfieber-Spec)

Alias: $51Doc-Gelbfieber-Spec = urn:uuid:ef5a30f5-8d0a-4eec-9809-6413130d950b
Instance: 51Doc-Gelbfieber-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $51Doc-Gelbfieber-SR = urn:uuid:c18b868f-c73c-4232-a631-a0c8b113304b
Instance: 51Doc-Gelbfieber-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#41216-3
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($51Doc-Gelbfieber-Spec)

Alias: $51Doc-Gelbfieber-DR = urn:uuid:5996bea7-f349-4847-99aa-5d4dd6821fe6
Instance: 51Doc-Gelbfieber-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($51Doc-Gelbfieber-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:63820266-2a8b-4a7d-8fad-6426de23cda5"
* basedOn = Reference($51Doc-Gelbfieber-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($51Doc-Gelbfieber-Spec)
* result = Reference($51Doc-Gelbfieber-Obs)
