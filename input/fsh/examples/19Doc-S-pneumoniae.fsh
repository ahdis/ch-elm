Instance: 19Doc-S-pneumoniae
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "19Doc - Streptococcus pneumoniae"
Description: "Example Document for Streptococcus pneumoniae"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b175e5c9-c3a6-484a-af15-4998efcca123"
* type = #document
* timestamp = "2024-08-14T11:00:00+02:00"
* insert Entry(19Doc-S-pneumoniae-Comp)
* insert Entry(Pat-MonikaDelemat-Initials)
* insert Entry(Org-SanLab)
* insert Entry(19Doc-S-pneumoniae-Obs)
* insert Entry(Pract-MonikaGiacometti)
* insert Entry(Org-KantonsspitalABC)
* insert Entry(PR-MonikaGiacometti)
* insert Entry(19Doc-S-pneumoniae-Spec)
* insert Entry(19Doc-S-pneumoniae-SR)
* insert Entry(19Doc-S-pneumoniae-DR)

Alias: $19Doc-S-pneumoniae-Comp = urn:uuid:8286ee53-a1d3-4d84-b9da-92bdb006f277
Instance: 19Doc-S-pneumoniae-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b175e5c9-c3a6-484a-af15-4998efcca123"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-MonikaDelemat-Initials)
* date = "2024-08-14T11:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 14.8.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($19Doc-S-pneumoniae-Obs)

Alias: $19Doc-S-pneumoniae-Obs = urn:uuid:e2031620-ed27-4b1e-83a7-3cb3c3f0d734
Instance: 19Doc-S-pneumoniae-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#20489-1
* subject = Reference($Pat-MonikaDelemat-Initials)
* effectiveDateTime = "2024-08-12T09:15:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($19Doc-S-pneumoniae-Spec)

Alias: $19Doc-S-pneumoniae-Spec = urn:uuid:2db83d92-58b9-42d6-8f7f-beaff3382e5b
Instance: 19Doc-S-pneumoniae-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-MonikaDelemat-Initials)
* collection.collectedDateTime = "2024-08-10T09:15:00+02:00"

Alias: $19Doc-S-pneumoniae-SR = urn:uuid:a83c06cb-d584-47d4-8c1b-da752c30cfdc
Instance: 19Doc-S-pneumoniae-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "50002755"
* status = #completed
* intent = #order
* code = $loinc#20489-1
* subject = Reference($Pat-MonikaDelemat-Initials)
* requester = Reference($PR-MonikaGiacometti)
* specimen = Reference($19Doc-S-pneumoniae-Spec)

Alias: $19Doc-S-pneumoniae-DR = urn:uuid:df207584-65dd-4e46-a1f5-72d3685f4acd
Instance: 19Doc-S-pneumoniae-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($19Doc-S-pneumoniae-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:b175e5c9-c3a6-484a-af15-4998efcca123"
* basedOn = Reference($19Doc-S-pneumoniae-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-MonikaDelemat-Initials)
* performer = Reference($Org-SanLab)
* specimen = Reference($19Doc-S-pneumoniae-Spec)
* result = Reference($19Doc-S-pneumoniae-Obs)
