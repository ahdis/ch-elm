Instance: 44Doc-Mers-CoV
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "44Doc - MERS-CoV"
Description: "Example Document for MERS coronavirus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:132e9944-25b4-43ff-bba0-c699e0c521b7"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(44Doc-Mers-CoV-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(44Doc-Mers-CoV-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(44Doc-Mers-CoV-Spec)
* insert Entry(44Doc-Mers-CoV-SR)
* insert Entry(44Doc-Mers-CoV-DR)

Alias: $44Doc-Mers-CoV-Comp = urn:uuid:f118dfbb-9173-4132-a45d-97551b447023
Instance: 44Doc-Mers-CoV-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:132e9944-25b4-43ff-bba0-c699e0c521b7"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($44Doc-Mers-CoV-Obs)

Alias: $44Doc-Mers-CoV-Obs = urn:uuid:eec07341-2657-421a-8a5f-51ef5e2bf313
Instance: 44Doc-Mers-CoV-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#94501-4
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($44Doc-Mers-CoV-Spec)

Alias: $44Doc-Mers-CoV-Spec = urn:uuid:bf7143c6-dc78-46f5-a3c5-fe9cdf9c1bf8
Instance: 44Doc-Mers-CoV-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $44Doc-Mers-CoV-SR = urn:uuid:46fd2aa5-6098-4484-b591-13d20f1af880
Instance: 44Doc-Mers-CoV-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#94501-4
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($44Doc-Mers-CoV-Spec)

Alias: $44Doc-Mers-CoV-DR = urn:uuid:d9de5c81-dd26-459f-8f72-95f68a635526
Instance: 44Doc-Mers-CoV-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($44Doc-Mers-CoV-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:132e9944-25b4-43ff-bba0-c699e0c521b7"
* basedOn = Reference($44Doc-Mers-CoV-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($44Doc-Mers-CoV-Spec)
* result = Reference($44Doc-Mers-CoV-Obs)
