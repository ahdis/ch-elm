Instance: 42Doc-Lassa
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "42Doc - Lassa"
Description: "Example Document for Lassa virus"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1981d8aa-85af-4aa0-853c-40ad70662dab"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(42Doc-Lassa-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(42Doc-Lassa-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(42Doc-Lassa-Spec)
* insert Entry(42Doc-Lassa-SR)
* insert Entry(42Doc-Lassa-DR)

Alias: $42Doc-Lassa-Comp = urn:uuid:7f2998b3-ff18-4f7b-804b-6bf854b5e2f8
Instance: 42Doc-Lassa-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1981d8aa-85af-4aa0-853c-40ad70662dab"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($42Doc-Lassa-Obs)

Alias: $42Doc-Lassa-Obs = urn:uuid:98a38efe-5a30-44e5-b7bd-e9f8ec4c720f
Instance: 42Doc-Lassa-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#97646-4
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($42Doc-Lassa-Spec)

Alias: $42Doc-Lassa-Spec = urn:uuid:0a0ef3ab-f18c-4a1c-a84e-693b973fef2f
Instance: 42Doc-Lassa-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $42Doc-Lassa-SR = urn:uuid:cac3eed5-4a84-44fd-b4a3-856b004be734
Instance: 42Doc-Lassa-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#97646-4
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($42Doc-Lassa-Spec)

Alias: $42Doc-Lassa-DR = urn:uuid:fcd23698-f29d-492b-892c-afa34e74905b
Instance: 42Doc-Lassa-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($42Doc-Lassa-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1981d8aa-85af-4aa0-853c-40ad70662dab"
* basedOn = Reference($42Doc-Lassa-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($42Doc-Lassa-Spec)
* result = Reference($42Doc-Lassa-Obs)
