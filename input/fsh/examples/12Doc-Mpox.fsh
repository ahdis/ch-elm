Instance: 12Doc-Mpox
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "12Doc - Mpox"
Description: "Example Document for Mpox"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6041-443f-9690-9291adb2cb3b"
* type = #document
* timestamp = "2024-04-28T07:35:00+02:00"
* insert Entry(12Doc-Mpox-Comp)
* insert Entry(Pat-FridaHildetter)
* insert Entry(Org-SanLab)
* insert Entry(12Doc-Mpox-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(12Doc-Mpox-Spec)
* insert Entry(12Doc-Mpox-SR)
* insert Entry(12Doc-Mpox-DR)

Alias: $12Doc-Mpox-Comp = urn:uuid:27dca233-af94-49d1-a963-66fe7ac556be
Instance: 12Doc-Mpox-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6041-443f-9690-9291adb2cb3b"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-FridaHildetter)
* date = "2024-04-28T07:35:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 28.04.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($12Doc-Mpox-Obs)

Alias: $12Doc-Mpox-Obs = urn:uuid:900ae999-c43f-4b7a-84d5-974110b02081
Instance: 12Doc-Mpox-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#100383-9
* subject = Reference($Pat-FridaHildetter)
* effectiveDateTime = "2024-04-28T07:35:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#10828004 "Positive (qualifier value)"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($12Doc-Mpox-Spec)

Alias: $12Doc-Mpox-Spec = urn:uuid:ab0698da-0a47-4eac-a03f-6a1493b530c0
Instance: 12Doc-Mpox-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#608969007
* subject = Reference($Pat-FridaHildetter)
* collection.collectedDateTime = "2024-04-26"

Alias: $12Doc-Mpox-SR = urn:uuid:ad258e1e-18da-43ff-ba0c-122930545820
Instance: 12Doc-Mpox-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26955847714"
* status = #completed
* intent = #order
* code = $loinc#100383-9
* subject = Reference($Pat-FridaHildetter)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($12Doc-Mpox-Spec)

Alias: $12Doc-Mpox-DR = urn:uuid:acff667e-de1f-4c12-810c-9083752c6967
Instance: 12Doc-Mpox-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($12Doc-Mpox-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6041-443f-9690-9291adb2cb3b"
* basedOn = Reference($12Doc-Mpox-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-FridaHildetter)
* performer = Reference($Org-SanLab)
* specimen = Reference($12Doc-Mpox-Spec)
* result = Reference($12Doc-Mpox-Obs)
