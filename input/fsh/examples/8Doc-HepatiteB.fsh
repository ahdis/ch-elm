Instance: 8Doc-HepatiteB
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "8Doc - HepatiteB"
Description: "Document for Hepatite B"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2101332d-6012-443f-9690-9291adb23a5c"
* type = #document
* timestamp = "2024-04-10T12:00:00+02:00"
* insert Entry(8Doc-HepatiteB-Comp)
* insert Entry(Pat-MonikaDelemat)
* insert Entry(Org-SanLab)
* insert Entry(8Doc-HepatiteB-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(8Doc-HepatiteB-Spec)
* insert Entry(8Doc-HepatiteB-SR)
* insert Entry(8Doc-HepatiteB-DR)

Alias: $8Doc-HepatiteB-Comp = urn:uuid:1361f52d-88e9-4038-aaa6-578c9e6d4af0
Instance: 8Doc-HepatiteB-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2101332d-6012-443f-9690-9291adb23a5c"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-MonikaDelemat)
* date = "2024-04-10T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 10.04.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($8Doc-HepatiteB-Obs)

Alias: $8Doc-HepatiteB-Obs = urn:uuid:de0dfe6f-ef91-4838-a14a-676b2d76ad33
Instance: 8Doc-HepatiteB-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#31204-1
* subject = Reference($Pat-MonikaDelemat)
* effectiveDateTime = "2024-04-10T12:00:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#10828004 "Positive (qualifier value)"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($8Doc-HepatiteB-Spec)

Alias: $8Doc-HepatiteB-Spec = urn:uuid:d026a615-390e-4d5f-b173-031e66e37224
Instance: 8Doc-HepatiteB-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-MonikaDelemat)
* collection.collectedDateTime = "2024-04-09"

Alias: $8Doc-HepatiteB-SR = urn:uuid:69dd2553-f40e-4c6c-85e6-1bacf84b9766
Instance: 8Doc-HepatiteB-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#31204-1
* subject = Reference($Pat-MonikaDelemat)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($8Doc-HepatiteB-Spec)

Alias: $8Doc-HepatiteB-DR = urn:uuid:f5fd096b-51ec-4bb9-b7e1-117715d54f48
Instance: 8Doc-HepatiteB-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($8Doc-HepatiteB-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:2101332d-6012-443f-9690-9291adb23a5c"
* basedOn = Reference($8Doc-HepatiteB-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-MonikaDelemat)
* performer = Reference($Org-SanLab)
* specimen = Reference($8Doc-HepatiteB-Spec)
* result = Reference($8Doc-HepatiteB-Obs)
