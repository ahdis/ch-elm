Instance: 63Doc-Tb-Genotyping
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "63Doc - Tuberculosis Genotyping"
Description: "Example document for reporting genotyping analysis (resistance mutation)"
* insert TestData
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0ed5f82b-06e9-427b-8546-e841a33d49e8"
* type = #document
* timestamp = "2024-09-10T12:00:00+02:00"
* insert Entry(63Comp-Genotyping)
* insert Entry(63DR-Genotyping)
* insert Entry(Pat-003)
* insert Entry(63Obs-Genotyping)
* insert Entry(63Spec-Genotyping)
* insert Entry(63SR-Genotyping)
* insert Entry(1Org-Labor)
* insert Entry(PR-Orderer-Practice)
* insert Entry(Pract-Orderer-Practice)
* insert Entry(Org-Practice)

Alias: $63Comp-Genotyping = urn:uuid:ac6d58f0-dd92-4061-b900-bb48c279bdea
Instance: 63Comp-Genotyping
InstanceOf: ChElmComposition
Usage: #inline
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0ed5f82b-06e9-427b-8546-e841a33d49e8"
* status = #final
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-003)
* date = "2024-09-10T12:00:00+02:00"
* author = Reference($1Org-Labor)
* title = "Laborbericht vom 10.09.2024"
* section[lab-gt].title = "Genotyping"
* section[lab-gt].code = $sct#726528006 "Genotyping (qualifier value)"
* section[lab-gt].entry = Reference($63Obs-Genotyping)

Alias: $63DR-Genotyping = urn:uuid:53028f1f-f0d6-4acf-b063-d3241bd32f24
Instance: 63DR-Genotyping
InstanceOf: ChElmDiagnosticReport
Usage: #inline
* extension[DiagnosticReportCompositionR5].url = "http://hl7.org/fhir/5.0/StructureDefinition/extension-DiagnosticReport.composition"
* extension[DiagnosticReportCompositionR5].valueReference = Reference($63Comp-Genotyping)
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:0ed5f82b-06e9-427b-8546-e841a33d49e8"
* basedOn = Reference($63SR-Genotyping)
* status = #final
* code = $loinc#11502-2 "Laboratory report"
* subject = Reference($Pat-003)
* performer = Reference($1Org-Labor)
* specimen = Reference($63Spec-Genotyping)
* result = Reference($63Obs-Genotyping)

Alias: $63SR-Genotyping = urn:uuid:748d192e-2b36-4fba-8f8a-bf4ea6f7621b
Instance: 63SR-Genotyping
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* identifier.value = "26500923622"
* status = #completed
* intent = #order
* code = $loinc#94053-6 "Mycobacterium tuberculosis complex resistance panel by Molecular genetics method"
* subject = Reference($Pat-003)
* requester = Reference($PR-Orderer-Practice)
* specimen = Reference($63Spec-Genotyping)

Alias: $63Spec-Genotyping = urn:uuid:546105f2-e349-4a12-8a71-af11259dd34b
Instance: 63Spec-Genotyping
InstanceOf: ChElmSpecimen
Usage: #inline
* subject = Reference($Pat-003)
* collection.collectedDateTime = "2024-09-08"

Alias: $63Obs-Genotyping = urn:uuid:3a47ec81-c308-4acf-8df1-76043c6eacf2
Instance: 63Obs-Genotyping
InstanceOf: ChElmObservationResultsLaboratory
Usage: #inline
* status = #final
* category[laboratory] = $observation-category#laboratory "Laboratory"
* code = $loinc#94053-6 "Mycobacterium tuberculosis complex resistance panel by Molecular genetics method"
* subject = Reference($Pat-003)
* effectiveDateTime = "2024-09-10T14:20:00+02:00"
* performer = Reference($1Org-Labor)
* specimen = Reference($63Spec-Genotyping)

* component[0].code = $loinc#63072-3 "Mycobacterium tuberculosis inhA gene isoniazid low level resistance mutation [Presence] by Molecular method"
* component[0].dataAbsentReason = $data-absent-reason-cs#not-applicable
* component[=].interpretation =  $v3-ObservationInterpretation#POS "Positive"
