Instance: 43Doc-Marburg
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "43Doc - Marburg"
Description: "Example Document for Marburg virus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:533e8f16-bdff-4e80-9360-415c0eaf3065"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(43Doc-Marburg-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(43Doc-Marburg-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(43Doc-Marburg-Spec)
* insert Entry(43Doc-Marburg-SR)
* insert Entry(43Doc-Marburg-DR)

Alias: $43Doc-Marburg-Comp = urn:uuid:61fb6643-72ab-4743-a554-98030a9b1ed1
Instance: 43Doc-Marburg-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:533e8f16-bdff-4e80-9360-415c0eaf3065"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($43Doc-Marburg-Obs)

Alias: $43Doc-Marburg-Obs = urn:uuid:537d8bd7-d0f8-41e9-a529-91194ac5af9c
Instance: 43Doc-Marburg-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#86574-1
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($43Doc-Marburg-Spec)

Alias: $43Doc-Marburg-Spec = urn:uuid:4e9c1a47-414b-4724-9b3f-3be7b790a3ef
Instance: 43Doc-Marburg-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $43Doc-Marburg-SR = urn:uuid:0e5b20c3-5a05-4c3b-bf1b-c6944e51c856
Instance: 43Doc-Marburg-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#86574-1
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($43Doc-Marburg-Spec)

Alias: $43Doc-Marburg-DR = urn:uuid:3e645270-0626-4468-8721-084a935ccbdd
Instance: 43Doc-Marburg-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($43Doc-Marburg-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:533e8f16-bdff-4e80-9360-415c0eaf3065"
* basedOn = Reference($43Doc-Marburg-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($43Doc-Marburg-Spec)
* result = Reference($43Doc-Marburg-Obs)
