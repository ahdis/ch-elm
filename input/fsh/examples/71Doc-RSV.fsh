Instance: 71Doc-RSV
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "71Doc-RSV"
Description: "Example Document for RSV"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:e808dd54-171f-4c29-a669-0c19dba7601a"
* type = #document
* timestamp = "2023-09-20T07:35:00+02:00"
* insert Entry(71Doc-RSV-Comp)
* insert Entry(Pat-FridaHildetter-Initials)
* insert Entry(Org-SanLab)
* insert Entry(71Doc-RSV-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(71Doc-RSV-Spec)
* insert Entry(71Doc-RSV-SR)
* insert Entry(71Doc-RSV-DR)

Alias: $71Doc-RSV-Comp = urn:uuid:fda4f7c0-561b-482f-880f-16937b8aeb7b
Instance: 71Doc-RSV-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:e808dd54-171f-4c29-a669-0c19dba7601a"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-FridaHildetter-Initials)
* date = "2023-09-20T07:35:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.09.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($71Doc-RSV-Obs)

Alias: $71Doc-RSV-Obs = urn:uuid:f24a2ba5-e83e-4089-b0e4-941cd7f99afd
Instance: 71Doc-RSV-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#105211-7
* subject = Reference($Pat-FridaHildetter-Initials)
* effectiveDateTime = "2023-09-19T17:50:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#10828004 "Positive (qualifier value)"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($71Doc-RSV-Spec)

Alias: $71Doc-RSV-Spec = urn:uuid:f7ca2be4-7f64-4a74-af60-537e8be35801
Instance: 71Doc-RSV-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-FridaHildetter-Initials)
* collection.collectedDateTime = "2023-09-19"

Alias: $71Doc-RSV-SR = urn:uuid:1302ef67-be56-4d9f-8f30-99fa163d07b4
Instance: 71Doc-RSV-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26955847714"
* status = #completed
* intent = #order
* code = $loinc#105211-7
* subject = Reference($Pat-FridaHildetter-Initials)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($71Doc-RSV-Spec)

Alias: $71Doc-RSV-DR = urn:uuid:85eda2f6-c98a-44a2-9fd9-f374ccb58c13
Instance: 71Doc-RSV-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($71Doc-RSV-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:e808dd54-171f-4c29-a669-0c19dba7601a"
* basedOn = Reference($71Doc-RSV-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-FridaHildetter-Initials)
* performer = Reference($Org-SanLab)
* specimen = Reference($71Doc-RSV-Spec)
* result = Reference($71Doc-RSV-Obs)
