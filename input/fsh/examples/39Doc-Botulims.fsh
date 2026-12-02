Instance: 39Doc-Botulims
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "39Doc - Botulism"
Description: "Example Document for Clostridium botulinum"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d790458b-560f-47aa-8220-b9bdb44b7479"
* type = #document
* timestamp = "2024-10-20T12:00:00+02:00"
* insert Entry(39Doc-Botulims-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(39Doc-Botulims-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(39Doc-Botulims-Spec)
* insert Entry(39Doc-Botulims-SR)
* insert Entry(39Doc-Botulims-DR)

Alias: $39Doc-Botulims-Comp = urn:uuid:17ce7475-ea87-47b2-81d9-b9f0d5c96bfa
Instance: 39Doc-Botulims-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d790458b-560f-47aa-8220-b9bdb44b7479"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2024-10-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.10.2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($39Doc-Botulims-Obs)

Alias: $39Doc-Botulims-Obs = urn:uuid:8488d4e5-4b17-40a8-9880-754928bd5003
Instance: 39Doc-Botulims-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#33696-6
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2024-10-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($39Doc-Botulims-Spec)

Alias: $39Doc-Botulims-Spec = urn:uuid:efbb6b2c-fe2d-443c-b3c8-94fd52aec51d
Instance: 39Doc-Botulims-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type.text = "Material declared by Observation.code or non-mandatory"
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2024-10-15T14:20:00+02:00"

Alias: $39Doc-Botulims-SR = urn:uuid:c76358cf-daa4-4971-8c75-c97f348ed6ce
Instance: 39Doc-Botulims-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $loinc#33696-6
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($39Doc-Botulims-Spec)

Alias: $39Doc-Botulims-DR = urn:uuid:6cab76ab-18ba-4615-a6e4-d5d8b48874b2
Instance: 39Doc-Botulims-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($39Doc-Botulims-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:d790458b-560f-47aa-8220-b9bdb44b7479"
* basedOn = Reference($39Doc-Botulims-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($39Doc-Botulims-Spec)
* result = Reference($39Doc-Botulims-Obs)
