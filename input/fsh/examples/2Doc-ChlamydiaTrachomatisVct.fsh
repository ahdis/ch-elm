RuleSet: 2Doc-ChlamydiaTrachomatis-Vct-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a3d2d16d-27dd-4cd4-aa13-8e916c8b7840"
* type = #document
* timestamp = "2023-08-05T11:30:00+02:00"
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-Comp)
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-DR)
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-Pat)
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-Obs)
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-Spec)
* insert Entry(2Doc-ChlamydiaTrachomatis-Vct-SR)
* insert Entry(Org-Lab)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Instance: 2Doc-ChlamydiaTrachomatis-Vct
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 2Doc-ChlamydiaTrachomatis-Vct-Content

Instance: 2Doc-ChlamydiaTrachomatis-Vct-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "2Doc - Chlamydia Trachomatis (VCT)"
Description: "Example for a CH ELM Document: Laboratory Report collection material in addition to the leading LOINC code and Patient with Patient VCT code"
* id = "2Doc-ChlamydiaTrachomatis-Vct"
* insert TestData
* insert 2Doc-ChlamydiaTrachomatis-Vct-Content

Alias: $2Doc-ChlamydiaTrachomatis-Vct-Comp = urn:uuid:7d9126ab-df2c-47ce-93f8-4ca4f4353b39
Instance: 2Doc-ChlamydiaTrachomatis-Vct-Comp
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a3d2d16d-27dd-4cd4-aa13-8e916c8b7840"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($2Doc-ChlamydiaTrachomatis-Vct-Pat)
* subject.type = "Patient"
* date = "2023-08-05T11:30:00+02:00"
* author = Reference($Org-Lab)
* author.type = "Organization"
* title = "Laborbericht vom 05.08.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"
* section[lab-no-subsections].entry = Reference($2Doc-ChlamydiaTrachomatis-Vct-Obs)
* section[lab-no-subsections].entry.type = "Observation"

Alias: $2Doc-ChlamydiaTrachomatis-Vct-DR = urn:uuid:9f5bb881-80f5-4962-8885-df6439ebe154
Instance: 2Doc-ChlamydiaTrachomatis-Vct-DR
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($2Doc-ChlamydiaTrachomatis-Vct-Comp)
* extension[DiagnosticReportCompositionR5].valueReference.type = "Composition"
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:a3d2d16d-27dd-4cd4-aa13-8e916c8b7840"
* basedOn = Reference($2Doc-ChlamydiaTrachomatis-Vct-SR)
* basedOn.type = "ServiceRequest"
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($2Doc-ChlamydiaTrachomatis-Vct-Pat)
* subject.type = "Patient"
* performer = Reference($Org-Lab)
* performer.type = "Organization"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Vct-Spec)
* specimen.type = "Specimen"
* result = Reference($2Doc-ChlamydiaTrachomatis-Vct-Obs)
* result.type = "Observation"

Alias: $2Doc-ChlamydiaTrachomatis-Vct-Pat = urn:uuid:d43ab324-dc02-4f8b-abcd-279808dcc315
Instance: 2Doc-ChlamydiaTrachomatis-Vct-Pat
InstanceOf: ChElmPatientVCT
Usage: #inline
* identifier.type = $v2-0203#MR
* identifier.system = "urn:oid:2.999.1.2.3.4"
* identifier.value = "kste12345"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #unknown
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #unknown
* insert Pat-VCT-B-Person

Alias: $2Doc-ChlamydiaTrachomatis-Vct-Obs = urn:uuid:1ed18b09-bd72-4825-86c4-adfb102a260c
Instance: 2Doc-ChlamydiaTrachomatis-Vct-Obs
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference($2Doc-ChlamydiaTrachomatis-Vct-Pat)
* subject.type = "Patient"
* effectiveDateTime = "2023-08-04T08:25:00+02:00"
* performer = Reference($Org-Lab)
* performer.type = "Organization"
* valueCodeableConcept = $sct#10828004 "Positive"
* interpretation = $v3-ObservationInterpretation#POS "Positive"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Vct-Spec)
* specimen.type = "Specimen"

Alias: $2Doc-ChlamydiaTrachomatis-Vct-Spec = urn:uuid:8e87aff2-708a-4964-a5d1-281e4d4c2786
Instance: 2Doc-ChlamydiaTrachomatis-Vct-Spec
InstanceOf: ChElmSpecimen
Usage: #inline
* type = $sct#119393003 "Specimen from urethra (specimen)"
* subject = Reference($2Doc-ChlamydiaTrachomatis-Vct-Pat)
* subject.type = "Patient"
* collection.collectedDateTime = "2023-07-29"

Alias: $2Doc-ChlamydiaTrachomatis-Vct-SR = urn:uuid:cfecb79a-7bb8-45a3-8b1e-9d02cad3e829
Instance: 2Doc-ChlamydiaTrachomatis-Vct-SR
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#6349-5 "Chlamydia trachomatis [Presence] in Specimen by Organism specific culture"
* subject = Reference($2Doc-ChlamydiaTrachomatis-Vct-Pat)
* subject.type = "Patient"
* requester = Reference($PR-Orderer-Practice)
* requester.type = "PractitionerRole"
* specimen = Reference($2Doc-ChlamydiaTrachomatis-Vct-Spec)
* specimen.type = "Specimen"