Instance: ChlamydiaPatientMissingNameGiven
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "Chlamydia - Patient missing name.given"
Description: "Example document for Chlamydiosis where patient name.given is missing"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3081ffe1-adb7-4b1e-904d-db8acc332154"
* type = #document
* timestamp = "2026-03-15T13:49:29+00:00"
* insert Entry(ChlamydiaPatientMissingNameGiven-Comp)
* insert Entry(ChlamydiaPatientMissingNameGiven-DR)
* insert Entry(Pat-B-UnknownGivenName)
* insert Entry(ChlamydiaPatientMissingNameGiven-Obs)
* insert Entry(ChlamydiaPatientMissingNameGiven-Spec)
* insert Entry(ChlamydiaPatientMissingNameGiven-SR)
* insert Entry(Org-LaboratoryJJ)
* insert Entry(Pract-MusterTestArztName)
* insert Entry(PR-MusterTestArztName)

Alias: $ChlamydiaPatientMissingNameGiven-Comp = urn:uuid:372ebc48-576d-4c66-940c-23489508ee06
Instance: ChlamydiaPatientMissingNameGiven-Comp
InstanceOf: ChElmComposition
Usage: #inline
* meta.profile[0] = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-composition"
* meta.profile[+] = "http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab"
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3081ffe1-adb7-4b1e-904d-db8acc332154"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-B-UnknownGivenName)
* date = "2026-03-15T13:49:29+00:00"
* author = Reference($Org-LaboratoryJJ)
* title = "Laborbericht vom 07-11-2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($ChlamydiaPatientMissingNameGiven-Obs)

Alias: $ChlamydiaPatientMissingNameGiven-DR = urn:uuid:5105f985-56a0-40fa-8baa-0fa6a0abf747
Instance: ChlamydiaPatientMissingNameGiven-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-diagnosticreport"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($ChlamydiaPatientMissingNameGiven-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:3081ffe1-adb7-4b1e-904d-db8acc332154"
* basedOn = Reference($ChlamydiaPatientMissingNameGiven-SR)
* status = #final
* code = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-B-UnknownGivenName)
* performer = Reference($Org-LaboratoryJJ)
* specimen = Reference($ChlamydiaPatientMissingNameGiven-Spec)
* result = Reference($ChlamydiaPatientMissingNameGiven-Obs)

Alias: $ChlamydiaPatientMissingNameGiven-Obs = urn:uuid:0d518652-45a9-4945-98c5-869383c412f2
Instance: ChlamydiaPatientMissingNameGiven-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-observation-results-laboratory"
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-B-UnknownGivenName)
* effectiveDateTime = "2026-04-17T13:49:29+00:00"
* performer = Reference($Org-LaboratoryJJ)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($ChlamydiaPatientMissingNameGiven-Spec)

Alias: $ChlamydiaPatientMissingNameGiven-Spec = urn:uuid:2ce17e86-ebdd-48fb-8663-2aa2693bbf7c
Instance: ChlamydiaPatientMissingNameGiven-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-B-UnknownGivenName)
* collection.collectedDateTime = "2026-03-15T13:49:29+00:00"

Alias: $ChlamydiaPatientMissingNameGiven-SR = urn:uuid:2409f9ee-7170-4f07-bc6c-d9319a8b2e17
Instance: ChlamydiaPatientMissingNameGiven-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-servicerequest-laboratory-order"
* identifier.value = "6665554444"
* status = #completed
* intent = #order
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-B-UnknownGivenName)
* requester = Reference($PR-MusterTestArztName)
* specimen = Reference($ChlamydiaPatientMissingNameGiven-Spec)
