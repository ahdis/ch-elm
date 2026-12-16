RuleSet: 1Doc-NeisseriaGonorrhoeae-Content
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291adb2e19d"
* type = #document
* timestamp = "2023-07-14T16:00:00+02:00"

* entry[Composition].fullUrl = $1Comp-NeisseriaGonorrhoeae
* entry[Composition].resource = 1Comp-NeisseriaGonorrhoeae
* entry[DiagnosticReport].fullUrl = $1DR-NeisseriaGonorrhoeae
* entry[DiagnosticReport].resource = 1DR-NeisseriaGonorrhoeae
* entry[Patient].fullUrl = $Pat-001
* entry[Patient].resource = Pat-001
* entry[Observation].fullUrl = $1Obs-NeisseriaGonorrhoeae
* entry[Observation].resource = 1Obs-NeisseriaGonorrhoeae
* entry[Specimen][0].fullUrl = $1Spec-Specimen
* entry[Specimen][=].resource = 1Spec-Specimen
* entry[ServiceRequest][0].fullUrl = $1SR-Order
* entry[ServiceRequest][=].resource = 1SR-Order

* entry[PractitionerRole][0].fullUrl = $1PR-KsAbc
* entry[PractitionerRole][=].resource = 1PR-KsAbc

* entry[Practitioner][0].fullUrl = $1Pract-KsAbc
* entry[Practitioner][=].resource = 1Pract-KsAbc

* entry[Organization][0].fullUrl = $1Org-Labor
* entry[Organization][=].resource = 1Org-Labor
* entry[Organization][+].fullUrl = $1Org-KsAbc
* entry[Organization][=].resource = 1Org-KsAbc

Instance: 1Doc-NeisseriaGonorrhoeae
InstanceOf: ChElmDocumentStrict
Usage: #inline
* insert 1Doc-NeisseriaGonorrhoeae-Content

Instance: 1Doc-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "1Doc - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Document: Laboratory Report (where the 'Lab' is the same as the 'Author')"
* id = "1Doc-NeisseriaGonorrhoeae"
* insert TestData
* insert 1Doc-NeisseriaGonorrhoeae-Content

