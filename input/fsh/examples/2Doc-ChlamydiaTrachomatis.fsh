RuleSet: 2Doc-ChlamydiaTrachomatis-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* type = #document
* timestamp = "2023-08-05T11:30:00+02:00"
* insert Entry(2Doc-ChlamydiaTrachomatis-Comp)
* insert Entry(2Doc-ChlamydiaTrachomatis-DR)
* insert Entry(Pat-002)
* insert Entry(2Doc-ChlamydiaTrachomatis-Obs)
* insert Entry(2Doc-ChlamydiaTrachomatis-Spec)
* insert Entry(2Doc-ChlamydiaTrachomatis-SR)
* insert Entry(Org-Lab)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Instance: 2Doc-ChlamydiaTrachomatis
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 2Doc-ChlamydiaTrachomatis-Content

Instance: 2Doc-ChlamydiaTrachomatis-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "2Doc - Chlamydia Trachomatis"
Description: "Example for a CH ELM Document: Laboratory Report (collection material in addition to the leading LOINC code)"
* id = "2Doc-ChlamydiaTrachomatis"
* insert TestData
* insert 2Doc-ChlamydiaTrachomatis-Content

Alias: $2Doc-ChlamydiaTrachomatis-Comp = urn:uuid:da065461-34df-4e2e-b69f-4181908575d0
Instance: 2Doc-ChlamydiaTrachomatis-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-002)
* subject.type = "Patient"
* date = "2023-08-05T11:30:00+02:00"
* author = Reference($Org-Lab)
* author.type = "Organization"
* title = "Laborbericht vom 05.08.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($2Doc-ChlamydiaTrachomatis-Obs)
* section[lab-no-subsections].entry.type = "Observation"

Alias: $2Doc-ChlamydiaTrachomatis-DR = urn:uuid:2f69f609-e3bf-4863-bc42-3cbf0568cab1
Instance: 2Doc-ChlamydiaTrachomatis-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($2Doc-ChlamydiaTrachomatis-Comp)
* extension[DiagnosticReportCompositionR5].valueReference.type = "Composition"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1301332d-6012-443f-9690-929132b2e155"
* basedOn = Reference($2Doc-ChlamydiaTrachomatis-SR)
* basedOn.type = "ServiceRequest"
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-002)
* subject.type = "Patient"
* performer = Reference($Org-Lab)
* performer.type = "Organization"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Spec)
* specimen.type = "Specimen"
* result = Reference($2Doc-ChlamydiaTrachomatis-Obs)
* result.type = "Observation"

Alias: $2Doc-ChlamydiaTrachomatis-Obs = urn:uuid:632a79ff-42d7-49e0-97ca-69a3a2015760
Instance: 2Doc-ChlamydiaTrachomatis-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference($Pat-002)
* subject.type = "Patient"
* effectiveDateTime = "2023-08-04T08:25:00+02:00"
* performer = Reference($Org-Lab)
* performer.type = "Organization"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Spec)
* specimen.type = "Specimen"

Alias: $2Doc-ChlamydiaTrachomatis-Spec = urn:uuid:b2b24ded-fd9f-40bc-a822-1fb07e14c2ef
Instance: 2Doc-ChlamydiaTrachomatis-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#119393003 "Specimen from urethra (specimen)"
* subject = Reference($Pat-002)
* subject.type = "Patient"
* collection.collectedDateTime = "2023-07-29"

Alias: $2Doc-ChlamydiaTrachomatis-SR = urn:uuid:9d409938-5af8-4fae-88d1-541f35111c1f
Instance: 2Doc-ChlamydiaTrachomatis-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference($Pat-002)
* subject.type = "Patient"
* requester = Reference($PR-Orderer-Practice)
* requester.type = "PractitionerRole"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Spec)
* specimen.type = "Specimen"