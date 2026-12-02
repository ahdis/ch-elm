Instance: 3Doc-CPE
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "Carbapenemase-producing Enterobacteriaceae"
Description: "Example Document for reporting Carbapenemase-producing Enterobacteriaceae"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:54013a2d-6012-443f-9a90-6331adb23aab"
* type = #document
* timestamp = "2025-01-20T12:00:00+02:00"
* insert Entry(3Doc-CPE-Comp)
* insert Entry(Pat-AntoineDupont)
* insert Entry(Org-SanLab)
* insert Entry(3Doc-CPE-Obs)
* insert Entry(Pract-PeterHauser)
* insert Entry(Org-PeterHauser)
* insert Entry(PR-PeterHauser)
* insert Entry(3Doc-CPE-Spec)
* insert Entry(3Doc-CPE-SR)
* insert Entry(3Doc-CPE-DR)

Alias: $3Doc-CPE-Comp = urn:uuid:9e3f344c-0173-4a5f-9f6c-e93b3fa568ba
Instance: 3Doc-CPE-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:54013a2d-6012-443f-9a90-6331adb23aab"
* status = #final
* insert LabReportCompositionType
* subject = Reference($Pat-AntoineDupont)
* date = "2025-01-20T12:00:00+02:00"
* author = Reference($Org-SanLab)
* title = "Laborbericht vom 20.01.2025"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($3Doc-CPE-Obs)

Alias: $3Doc-CPE-Obs = urn:uuid:f9804304-d17a-4bf1-9cf5-527acf805505
Instance: 3Doc-CPE-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $sct#734351004
* subject = Reference($Pat-AntoineDupont)
* effectiveDateTime = "2025-01-19T14:20:00+02:00"
* performer = Reference($Org-SanLab)
* dataAbsentReason = $data-absent-reason-cs#not-applicable
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($3Doc-CPE-Spec)

Alias: $3Doc-CPE-Spec = urn:uuid:ebfbe6a5-d325-4045-b9cb-fa933f64ce29
Instance: 3Doc-CPE-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-AntoineDupont)
* collection.collectedDateTime = "2025-01-15T14:20:00+02:00"

Alias: $3Doc-CPE-SR = urn:uuid:897b01e3-5394-4714-b5ef-d9b2efb22547
Instance: 3Doc-CPE-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923675"
* status = #completed
* intent = #order
* code = $sct#734351004
* subject = Reference($Pat-AntoineDupont)
* requester = Reference($PR-PeterHauser)
* specimen = Reference($3Doc-CPE-Spec)

Alias: $3Doc-CPE-DR = urn:uuid:396c8c64-5557-43d2-8765-ab6bab09cb16
Instance: 3Doc-CPE-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].valueReference = Reference($3Doc-CPE-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:54013a2d-6012-443f-9a90-6331adb23aab"
* basedOn = Reference($3Doc-CPE-SR)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-AntoineDupont)
* performer = Reference($Org-SanLab)
* specimen = Reference($3Doc-CPE-Spec)
* result = Reference($3Doc-CPE-Obs)
