Instance: 45Doc-Sars-CoV
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "45Doc - SARS-CoV"
Description: "Example Document for Sars coronavirus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3124bce7-ea66-4c6b-8c17-f01f7d76fcd1"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(45Doc-Sars-CoV-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(45Doc-Sars-CoV-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(45Doc-Sars-CoV-Spec)
* insert Entry(45Doc-Sars-CoV-SR)
* insert Entry(45Doc-Sars-CoV-DR)

Alias: $45Doc-Sars-CoV-Comp = urn:uuid:d7ac4dad-29d1-4f6d-bdbd-84a3d0f1e37e
Instance: 45Doc-Sars-CoV-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3124bce7-ea66-4c6b-8c17-f01f7d76fcd1"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($45Doc-Sars-CoV-Obs)

Alias: $45Doc-Sars-CoV-Obs = urn:uuid:4a3a68e9-78fa-466c-9f39-00d3751a4f45
Instance: 45Doc-Sars-CoV-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#41458-1
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($45Doc-Sars-CoV-Spec)

Alias: $45Doc-Sars-CoV-Spec = urn:uuid:28fa988d-0e8c-4bf7-886c-d9afd391e95d
Instance: 45Doc-Sars-CoV-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $45Doc-Sars-CoV-SR = urn:uuid:aa40c5e2-c459-4d40-ba5e-f54128fd19e0
Instance: 45Doc-Sars-CoV-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#41458-1
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($45Doc-Sars-CoV-Spec)

Alias: $45Doc-Sars-CoV-DR = urn:uuid:f9cb7ba8-e086-413e-a0c3-0021e37244ae
Instance: 45Doc-Sars-CoV-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($45Doc-Sars-CoV-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3124bce7-ea66-4c6b-8c17-f01f7d76fcd1"
* basedOn = Reference($45Doc-Sars-CoV-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($45Doc-Sars-CoV-Spec)
* result = Reference($45Doc-Sars-CoV-Obs)
