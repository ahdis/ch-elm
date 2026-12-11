Instance: 21Doc-HepatiteE
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "21Doc - Hepatite E"
Description: "Example Document for Hepatite E"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:95e1941f-9e77-4c99-8b35-65e170d29694"
* type = #document
* timestamp = "2024-08-14T11:00:00+02:00"
* insert Entry(21Doc-HepatiteE-Comp)
* insert Entry(Pat-Default)
* insert Entry(Org-Lab)
* insert Entry(21Doc-HepatiteE-Obs)
* insert Entry(Pract-Orderer)
* insert Entry(Org-Hospital)
* insert Entry(PR-Orderer)
* insert Entry(21Doc-HepatiteE-Spec)
* insert Entry(21Doc-HepatiteE-SR)
* insert Entry(21Doc-HepatiteE-DR)

Alias: $21Doc-HepatiteE-Comp = urn:uuid:ba257655-8437-47fb-a506-7d17d888b8b1
Instance: 21Doc-HepatiteE-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:95e1941f-9e77-4c99-8b35-65e170d29694"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-Default)
* date = "2024-08-14T11:00:00+02:00"
* author = Reference($Org-Lab)
* title = "Laborbericht vom 14.8.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($21Doc-HepatiteE-Obs)

Alias: $21Doc-HepatiteE-Obs = urn:uuid:a8994a66-84e9-4b3f-b900-080078092710
Instance: 21Doc-HepatiteE-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#91071-1
* subject = Reference($Pat-Default)
* effectiveDateTime = "2024-08-12T09:15:00+02:00"
* performer = Reference($Org-Lab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($21Doc-HepatiteE-Spec)

Alias: $21Doc-HepatiteE-Spec = urn:uuid:0d042b3a-2a7a-446a-92b9-abd41e242fe9
Instance: 21Doc-HepatiteE-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-Default)
* collection.collectedDateTime = "2024-08-10T09:15:00+02:00"

Alias: $21Doc-HepatiteE-SR = urn:uuid:253d6655-2589-4ed0-9954-75919b36fc35
Instance: 21Doc-HepatiteE-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "50002755"
* status = #completed
* intent = #order
* code = $loinc#91071-1
* subject = Reference($Pat-Default)
* requester = Reference($PR-Orderer)
* specimen = Reference($21Doc-HepatiteE-Spec)

Alias: $21Doc-HepatiteE-DR = urn:uuid:f2adcc80-6978-419b-b462-c6e276bb9205
Instance: 21Doc-HepatiteE-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($21Doc-HepatiteE-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:95e1941f-9e77-4c99-8b35-65e170d29694"
* basedOn = Reference($21Doc-HepatiteE-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-Default)
* performer = Reference($Org-Lab)
* specimen = Reference($21Doc-HepatiteE-Spec)
* result = Reference($21Doc-HepatiteE-Obs)
