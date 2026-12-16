Instance: 16Doc-Dengue-Titer
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "16Doc - Dengue Titer"
Description: "Example Document Dengue with high IgG Ab-Titer"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ae659833-0162-47b7-a2f9-41a7d90f3f9d"
* type = #document
* timestamp = "2024-07-25T08:30:00+02:00"
* insert Entry(16Doc-Dengue-Titer-Comp)
* insert Entry(Pat-Default)
* insert Entry(Org-Lab)
* insert Entry(16Doc-Dengue-Titer-Obs)
* insert Entry(Pract-Orderer-Hospital-B)
* insert Entry(Org-Hospital-B)
* insert Entry(PR-Orderer-Hospital-B)
* insert Entry(16Doc-Dengue-Titer-Spec)
* insert Entry(16Doc-Dengue-Titer-SR)
* insert Entry(16Doc-Dengue-Titer-DR)

Alias: $16Doc-Dengue-Titer-Comp = urn:uuid:510debf2-79b6-4bcd-a5dd-b1ea7b42110e
Instance: 16Doc-Dengue-Titer-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #fr-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ae659833-0162-47b7-a2f9-41a7d90f3f9d"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-Default)
* date = "2024-07-25T08:30:00+02:00"
* author = Reference($Org-Lab)
* title = "Rapport de laboratoire du 25.7.2024"
* section[lab-no-subsections].title = "Résultats de l'analyse microbiologique"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($16Doc-Dengue-Titer-Obs)

Alias: $16Doc-Dengue-Titer-Obs = urn:uuid:3abbe6de-d08a-4861-b5cf-48f331601adc
Instance: 16Doc-Dengue-Titer-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#6811-4
* subject = Reference($Pat-Default)
* effectiveDateTime = "2024-07-24T07:40:00+02:00"
* performer = Reference($Org-Lab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#U
* specimen = Reference($16Doc-Dengue-Titer-Spec)

Alias: $16Doc-Dengue-Titer-Spec = urn:uuid:908a7c59-e96e-4310-931a-6d776174b32e
Instance: 16Doc-Dengue-Titer-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-Default)
* collection.collectedDateTime = "2024-07-22T07:40:00+02:00"

Alias: $16Doc-Dengue-Titer-SR = urn:uuid:ea16c47f-7f89-4c23-b45e-9f9e09faa74e
Instance: 16Doc-Dengue-Titer-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "28541215633"
* status = #completed
* intent = #order
* code = $loinc#6811-4
* subject = Reference($Pat-Default)
* requester = Reference($PR-Orderer-Hospital-B)
* specimen = Reference($16Doc-Dengue-Titer-Spec)

Alias: $16Doc-Dengue-Titer-DR = urn:uuid:193e382c-db95-4b56-9373-5250ef8f4dc6
Instance: 16Doc-Dengue-Titer-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($16Doc-Dengue-Titer-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:ae659833-0162-47b7-a2f9-41a7d90f3f9d"
* basedOn = Reference($16Doc-Dengue-Titer-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-Default)
* performer = Reference($Org-Lab)
* specimen = Reference($16Doc-Dengue-Titer-Spec)
* result = Reference($16Doc-Dengue-Titer-Obs)
