Instance: ChlamydiaPatientPartialBirthdate
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "Chlamydia - Patient with partial birthdate"
Description: "Example document for Chlamydiosis where patient birthdate is partial (year-month only)"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:09389231-1de1-4aa5-9997-853fd04facfb"
* type = #document
* timestamp = "2026-03-15T13:49:29+00:00"
* insert Entry(ChlamydiaPatientPartialBirthdate-Comp)
* insert Entry(ChlamydiaPatientPartialBirthdate-DR)
* insert Entry(Pat-QB-PartialBirthDate)
* insert Entry(ChlamydiaPatientPartialBirthdate-Obs)
* insert Entry(ChlamydiaPatientPartialBirthdate-Spec)
* insert Entry(ChlamydiaPatientPartialBirthdate-SR)
* insert Entry(Org-LaboratoryJJ)
* insert Entry(Pract-MusterTestArztName)
* insert Entry(PR-MusterTestArztName)

Alias: $ChlamydiaPatientPartialBirthdate-Comp = urn:uuid:affd02c6-cdc6-4914-b853-10e90231c600
Instance: ChlamydiaPatientPartialBirthdate-Comp
InstanceOf: ChElmComposition
Usage: #inline
* meta.profile[0] = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-composition"
* meta.profile[+] = "http://hl7.eu/fhir/laboratory/StructureDefinition/Composition-eu-lab"
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:09389231-1de1-4aa5-9997-853fd04facfb"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-QB-PartialBirthDate)
* date = "2026-03-15T13:49:29+00:00"
* author = Reference($Org-LaboratoryJJ)
* title = "Laborbericht vom 07-11-2024"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($ChlamydiaPatientPartialBirthdate-Obs)

Alias: $ChlamydiaPatientPartialBirthdate-DR = urn:uuid:018ab958-f038-44b3-ae65-6eb81c90bb0b
Instance: ChlamydiaPatientPartialBirthdate-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-diagnosticreport"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($ChlamydiaPatientPartialBirthdate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:09389231-1de1-4aa5-9997-853fd04facfb"
* basedOn = Reference($ChlamydiaPatientPartialBirthdate-SR)
* status = #final
* code = $loinc#11502-2 "Laborbericht"
* subject = Reference($Pat-QB-PartialBirthDate)
* performer = Reference($Org-LaboratoryJJ)
* specimen = Reference($ChlamydiaPatientPartialBirthdate-Spec)
* result = Reference($ChlamydiaPatientPartialBirthdate-Obs)

Alias: $ChlamydiaPatientPartialBirthdate-Obs = urn:uuid:fdd95a84-b7bb-4afb-a624-2b637e6d9a06
Instance: ChlamydiaPatientPartialBirthdate-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-observation-results-laboratory"
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-QB-PartialBirthDate)
* effectiveDateTime = "2026-04-17T13:49:29+00:00"
* performer = Reference($Org-LaboratoryJJ)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($ChlamydiaPatientPartialBirthdate-Spec)

Alias: $ChlamydiaPatientPartialBirthdate-Spec = urn:uuid:7bb23609-7335-4943-9337-c4ac7a6bdb70
Instance: ChlamydiaPatientPartialBirthdate-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-QB-PartialBirthDate)
* collection.collectedDateTime = "2026-03-15T13:49:29+00:00"

Alias: $ChlamydiaPatientPartialBirthdate-SR = urn:uuid:898ad705-1453-47be-a4b6-a76869cd23b2
Instance: ChlamydiaPatientPartialBirthdate-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-servicerequest-laboratory-order"
* identifier.value = "6665554444"
* status = #completed
* intent = #order
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference($Pat-QB-PartialBirthDate)
* requester = Reference($PR-MusterTestArztName)
* specimen = Reference($ChlamydiaPatientPartialBirthdate-Spec)
