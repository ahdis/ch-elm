Instance: ChlamydiaPatientPartialBirthdate
InstanceOf: Bundle
Usage: #example
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:09389231-1de1-4aa5-9997-853fd04facfb"
* type = #document
* timestamp = "2026-03-15T13:49:29+00:00"
* entry[0].fullUrl = "http://test.fhir.ch/r4/Composition/ChlamydiaPatientPartialBirthdate-Comp"
* entry[=].resource = ChlamydiaPatientPartialBirthdate-Comp
* entry[+].fullUrl = "http://test.fhir.ch/r4/DiagnosticReport/ChlamydiaPatientPartialBirthdate-DR"
* entry[=].resource = ChlamydiaPatientPartialBirthdate-DR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Patient/Pat-QB-2"
* entry[=].resource = Pat-QB-2
* entry[+].fullUrl = "http://test.fhir.ch/r4/Observation/ChlamydiaPatientPartialBirthdate-Obs"
* entry[=].resource = ChlamydiaPatientPartialBirthdate-Obs
* entry[+].fullUrl = "http://test.fhir.ch/r4/Specimen/ChlamydiaPatientPartialBirthdate-Spec"
* entry[=].resource = ChlamydiaPatientPartialBirthdate-Spec
* entry[+].fullUrl = "http://test.fhir.ch/r4/ServiceRequest/ChlamydiaPatientPartialBirthdate-SR"
* entry[=].resource = ChlamydiaPatientPartialBirthdate-SR
* entry[+].fullUrl = "http://test.fhir.ch/r4/Organization/Org-LaboratoryJJ"
* entry[=].resource = Org-LaboratoryJJ
* entry[+].fullUrl = "http://test.fhir.ch/r4/Practitioner/Pract-MusterTestArztName"
* entry[=].resource = Pract-MusterTestArztName
* entry[+].fullUrl = "http://test.fhir.ch/r4/PractitionerRole/PR-MusterTestArztName"
* entry[=].resource = PR-MusterTestArztName

Instance: ChlamydiaPatientPartialBirthdate-Comp
InstanceOf: Composition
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
* subject = Reference(Pat-QB-2)
* date = "2026-03-15T13:49:29+00:00"
* author = Reference(Org-LaboratoryJJ)
* title = "Laborbericht vom 07-11-2024"
* section.title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section.code = $loinc#18725-2 "Microbiology studies (set)"
* section.entry = Reference(ChlamydiaPatientPartialBirthdate-Obs)

Instance: ChlamydiaPatientPartialBirthdate-DR
InstanceOf: DiagnosticReport
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-diagnosticreport"
* extension.url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension.valueReference = Reference(ChlamydiaPatientPartialBirthdate-Comp)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:09389231-1de1-4aa5-9997-853fd04facfb"
* basedOn = Reference(ChlamydiaPatientPartialBirthdate-SR)
* status = #final
* code = $loinc#11502-2 "Laborbericht"
* subject = Reference(Pat-QB-2)
* performer = Reference(Org-LaboratoryJJ)
* specimen = Reference(ChlamydiaPatientPartialBirthdate-Spec)
* result = Reference(ChlamydiaPatientPartialBirthdate-Obs)

Instance: ChlamydiaPatientPartialBirthdate-Obs
InstanceOf: Observation
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-observation-results-laboratory"
* status = #final
* category = $observation-category#laboratory "Laboratory"
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference(Pat-QB-2)
* effectiveDateTime = "2026-04-17T13:49:29+00:00"
* performer = Reference(Org-LaboratoryJJ)
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference(ChlamydiaPatientPartialBirthdate-Spec)

Instance: ChlamydiaPatientPartialBirthdate-Spec
InstanceOf: Specimen
Usage: #inline
* subject = Reference(Pat-QB-2)
* collection.collectedDateTime = "2026-03-15T13:49:29+00:00"

Instance: ChlamydiaPatientPartialBirthdate-SR
InstanceOf: ServiceRequest
Usage: #inline
* meta.profile = "http://fhir.ch/ig/ch-elm/StructureDefinition/ch-elm-servicerequest-laboratory-order"
* identifier.value = "6665554444"
* status = #completed
* intent = #order
* code = $loinc#16600-9 "Chlamydia trachomatis rRNA [Presence] in Genital specimen by Probe"
* subject = Reference(Pat-QB-2)
* requester = Reference(PR-MusterTestArztName)
* specimen = Reference(ChlamydiaPatientPartialBirthdate-Spec)
