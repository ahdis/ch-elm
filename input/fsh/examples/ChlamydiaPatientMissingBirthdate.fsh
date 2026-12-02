Instance: ChlamydiaPatientMissingBirthdate
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "Chlamydia - Patient missing birthdate"
Description: "Example document for Chlamydiosis where patient birthdate is missing"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* type = #document
* timestamp = "2026-03-15T13:49:29+00:00"
* insert Entry(ChlamydiaPatientMissingBirthdate-Comp)
* insert Entry(ChlamydiaPatientMissingBirthdate-DR)
* insert Entry(Pat-QB-UnknownBirthDate)
* insert Entry(ChlamydiaPatientMissingBirthdate-Obs)
* insert Entry(ChlamydiaPatientMissingBirthdate-Spec)
* insert Entry(ChlamydiaPatientMissingBirthdate-SR)
* insert Entry(Org-LaboratoryJJ)
* insert Entry(Pract-MusterTestArztName)
* insert Entry(PR-MusterTestArztName)

Alias: $ChlamydiaPatientMissingBirthdate-Comp = urn:uuid:2ba85506-c255-4bf4-b3d1-04e83236f19a
Instance: ChlamydiaPatientMissingBirthdate-Comp
InstanceOf: ChElmComposition
Usage: #inline
* meta.profile[0] = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-composition"
* meta.profile[+] = "http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab"
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-QB-UnknownBirthDate)
* date = "2026-03-15T13:49:29+00:00"
* author = Reference($Org-LaboratoryJJ)
* title = "Laborbericht vom 07-11-2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($ChlamydiaPatientMissingBirthdate-Obs)

Alias: $ChlamydiaPatientMissingBirthdate-DR = urn:uuid:97d6fd24-1ba6-4d55-aa62-7b87e62c55e5
Instance: ChlamydiaPatientMissingBirthdate-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-diagnosticreport"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($ChlamydiaPatientMissingBirthdate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:dc4af815-87e6-469a-8209-61e48ab9f240"
* basedOn = Reference($ChlamydiaPatientMissingBirthdate-SR)
* status = #final
* code = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-QB-UnknownBirthDate)
* performer = Reference($Org-LaboratoryJJ)
* specimen = Reference($ChlamydiaPatientMissingBirthdate-Spec)
* result = Reference($ChlamydiaPatientMissingBirthdate-Obs)

Alias: $ChlamydiaPatientMissingBirthdate-Obs = urn:uuid:d0795c0a-bc6a-4e23-ad11-276e510e0c32
Instance: ChlamydiaPatientMissingBirthdate-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-observation-results-laboratory"
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-QB-UnknownBirthDate)
* effectiveDateTime = "2026-04-17T13:49:29+00:00"
* performer = Reference($Org-LaboratoryJJ)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($ChlamydiaPatientMissingBirthdate-Spec)

Alias: $ChlamydiaPatientMissingBirthdate-Spec = urn:uuid:e7a44d38-e30f-46b7-a56c-1a0df38512b5
Instance: ChlamydiaPatientMissingBirthdate-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-QB-UnknownBirthDate)
* collection.collectedDateTime = "2026-03-15T13:49:29+00:00"

Alias: $ChlamydiaPatientMissingBirthdate-SR = urn:uuid:da57d11b-89bf-43e6-8ddc-9618a8af9859
Instance: ChlamydiaPatientMissingBirthdate-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-servicerequest-laboratory-order"
* identifier.value = "6665554444"
* status = #completed
* intent = #order
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-QB-UnknownBirthDate)
* requester = Reference($PR-MusterTestArztName)
* specimen = Reference($ChlamydiaPatientMissingBirthdate-Spec)
