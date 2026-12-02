Instance: 46Doc-Yersinia-pestis
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "46Doc - Yersinia pestis"
Description: "Example Document for Yersinia pestis"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:8ccb3323-aa13-4089-82c4-d8ce1107e28f"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(46Doc-Yersinia-pestis-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(46Doc-Yersinia-pestis-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(46Doc-Yersinia-pestis-Spec)
* insert Entry(46Doc-Yersinia-pestis-SR)
* insert Entry(46Doc-Yersinia-pestis-DR)

Alias: $46Doc-Yersinia-pestis-Comp = urn:uuid:26463134-5ff6-4a7e-9fce-25b79d7a4a08
Instance: 46Doc-Yersinia-pestis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:8ccb3323-aa13-4089-82c4-d8ce1107e28f"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($46Doc-Yersinia-pestis-Obs)

Alias: $46Doc-Yersinia-pestis-Obs = urn:uuid:404fa7d8-3398-4ad0-9c72-eeec3ad577ac
Instance: 46Doc-Yersinia-pestis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#33685-9
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($46Doc-Yersinia-pestis-Spec)

Alias: $46Doc-Yersinia-pestis-Spec = urn:uuid:7f16e4dc-75fb-43cc-b30b-094db4d763d1
Instance: 46Doc-Yersinia-pestis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $46Doc-Yersinia-pestis-SR = urn:uuid:8eb43154-7efb-4d25-bcaf-d23a90b75707
Instance: 46Doc-Yersinia-pestis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#33685-9
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($46Doc-Yersinia-pestis-Spec)

Alias: $46Doc-Yersinia-pestis-DR = urn:uuid:82c85952-1ae3-4fba-9898-7b847774df32
Instance: 46Doc-Yersinia-pestis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($46Doc-Yersinia-pestis-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:8ccb3323-aa13-4089-82c4-d8ce1107e28f"
* basedOn = Reference($46Doc-Yersinia-pestis-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($46Doc-Yersinia-pestis-Spec)
* result = Reference($46Doc-Yersinia-pestis-Obs)
