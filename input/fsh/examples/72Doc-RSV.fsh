Instance: 72Doc-RSV
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "72Doc-RSV"
Description: "Example Document for RSV with Specimen"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:84edb280-1ee5-408f-bc8c-44fe6fddbb67"
* type = #document
* timestamp = "2023-09-20T07:35:00+02:00"
* insert Entry(72Doc-RSV-Comp)
* insert Entry(Pat-FridaHildetter-Initials)
* insert Entry(Org-SanLab)
* insert Entry(72Doc-RSV-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(72Doc-RSV-Spec)
* insert Entry(72Doc-RSV-SR)
* insert Entry(72Doc-RSV-DR)

Alias: $72Doc-RSV-Comp = urn:uuid:bb5c22f6-7255-44ba-a4de-3dd4354004fb
Instance: 72Doc-RSV-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:84edb280-1ee5-408f-bc8c-44fe6fddbb67"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-FridaHildetter-Initials)
* date = "2023-09-20T07:35:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.09.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($72Doc-RSV-Obs)

Alias: $72Doc-RSV-Obs = urn:uuid:b6cc1ef9-eeda-4599-891f-f098ad6ed3c0
Instance: 72Doc-RSV-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#40988-8
* subject = Reference($Pat-FridaHildetter-Initials)
* effectiveDateTime = "2023-09-19T17:50:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#10828004 "Positive (qualifier value)"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($72Doc-RSV-Spec)

Alias: $72Doc-RSV-Spec = urn:uuid:3ad12429-8ad6-4c94-bbc8-8768e3fe5695
Instance: 72Doc-RSV-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#447154002
* type.text = "Specimen from nose"
* subject = Reference($Pat-FridaHildetter-Initials)
* collection.collectedDateTime = "2023-09-19"

Alias: $72Doc-RSV-SR = urn:uuid:8476eccd-8406-474d-a928-646e6f4a8261
Instance: 72Doc-RSV-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26955847714"
* status = #completed
* intent = #order
* code = $loinc#40988-8
* subject = Reference($Pat-FridaHildetter-Initials)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($72Doc-RSV-Spec)

Alias: $72Doc-RSV-DR = urn:uuid:2dfb77fc-55cd-4e02-a1fa-74a18993edb2
Instance: 72Doc-RSV-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($72Doc-RSV-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:84edb280-1ee5-408f-bc8c-44fe6fddbb67"
* basedOn = Reference($72Doc-RSV-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-FridaHildetter-Initials)
* performer = Reference($Org-SanLab)
* specimen = Reference($72Doc-RSV-Spec)
* result = Reference($72Doc-RSV-Obs)
