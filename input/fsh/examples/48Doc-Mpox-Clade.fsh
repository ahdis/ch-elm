Instance: 48Doc-Mpox-Clade
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "48Doc - Mpox Clade"
Description: "Example Document for Mpox Clade"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6e8ac014-e712-4803-96a2-9ff2424ae6b2"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(48Doc-Mpox-Clade-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(48Doc-Mpox-Clade-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(48Doc-Mpox-Clade-Spec)
* insert Entry(48Doc-Mpox-Clade-SR)
* insert Entry(48Doc-Mpox-Clade-DR)

Alias: $48Doc-Mpox-Clade-Comp = urn:uuid:e831ca55-8f4f-4597-8403-7a27d1351c8e
Instance: 48Doc-Mpox-Clade-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6e8ac014-e712-4803-96a2-9ff2424ae6b2"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($48Doc-Mpox-Clade-Obs)

Alias: $48Doc-Mpox-Clade-Obs = urn:uuid:d1e718eb-6624-4378-ae88-fd09d18e2eca
Instance: 48Doc-Mpox-Clade-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#101003-2
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#258368005 "Group 1B (qualifier value)"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($48Doc-Mpox-Clade-Spec)

Alias: $48Doc-Mpox-Clade-Spec = urn:uuid:d625b718-5b57-4091-9b79-ecd5f41e3fab
Instance: 48Doc-Mpox-Clade-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $48Doc-Mpox-Clade-SR = urn:uuid:e2f88afd-92c1-41e2-ad27-18d21cd24d38
Instance: 48Doc-Mpox-Clade-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#101003-2
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($48Doc-Mpox-Clade-Spec)

Alias: $48Doc-Mpox-Clade-DR = urn:uuid:f9fe458b-b4fd-4953-92ef-492cb19c4488
Instance: 48Doc-Mpox-Clade-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($48Doc-Mpox-Clade-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:6e8ac014-e712-4803-96a2-9ff2424ae6b2"
* basedOn = Reference($48Doc-Mpox-Clade-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($48Doc-Mpox-Clade-Spec)
* result = Reference($48Doc-Mpox-Clade-Obs)
