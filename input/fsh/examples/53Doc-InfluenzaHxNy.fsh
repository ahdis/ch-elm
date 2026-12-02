Instance: 53Doc-InfluenzaHxNy
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "53Doc - Influenza HxNy"
Description: "Example Document for Influenza A virus reporting a specific subtype"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:44c4f804-ee10-47e6-9df8-4bf7d2b28d94"
* type = #document
* timestamp = "2024-09-05T12:00:00+02:00"
* insert Entry(53Doc-InfluenzaHxNy-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(53Doc-InfluenzaHxNy-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(53Doc-InfluenzaHxNy-Spec)
* insert Entry(53Doc-InfluenzaHxNy-SR)
* insert Entry(53Doc-InfluenzaHxNy-DR)

Alias: $53Doc-InfluenzaHxNy-Comp = urn:uuid:3ffaae06-906a-4ace-8efd-076be29fe2b8
Instance: 53Doc-InfluenzaHxNy-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:44c4f804-ee10-47e6-9df8-4bf7d2b28d94"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-09-05T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 2.9.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($53Doc-InfluenzaHxNy-Obs)

Alias: $53Doc-InfluenzaHxNy-Obs = urn:uuid:3490cbb7-8960-4feb-ada8-4e2c6718ccad
Instance: 53Doc-InfluenzaHxNy-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#59423-4
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-08-28T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* valueCodeableConcept = $sct#700349009
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($53Doc-InfluenzaHxNy-Spec)

Alias: $53Doc-InfluenzaHxNy-Spec = urn:uuid:0dbfd048-029c-44ff-8e13-86d72a7342ff
Instance: 53Doc-InfluenzaHxNy-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-08-26T14:20:00+02:00"

Alias: $53Doc-InfluenzaHxNy-SR = urn:uuid:ed759928-9be1-4109-8364-84945008f974
Instance: 53Doc-InfluenzaHxNy-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#59423-4
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($53Doc-InfluenzaHxNy-Spec)

Alias: $53Doc-InfluenzaHxNy-DR = urn:uuid:8242cb53-3ab4-4ec2-9861-5bf37b3ea0a5
Instance: 53Doc-InfluenzaHxNy-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($53Doc-InfluenzaHxNy-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:44c4f804-ee10-47e6-9df8-4bf7d2b28d94"
* basedOn = Reference($53Doc-InfluenzaHxNy-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($53Doc-InfluenzaHxNy-Spec)
* result = Reference($53Doc-InfluenzaHxNy-Obs)
