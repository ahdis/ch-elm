Instance: 1bDoc-NeisseriaGonorrhoeae
InstanceOf: ChElmDocumentStrict
Usage: #example
Title: "1bDoc - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Document: Laboratory Report (where the 'Lab' is NOT the same as the 'Author' -> Broker Scenario)"
* insert TestData

* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:1901332d-6012-443f-9690-9291df32e177"
* type = #document
* timestamp = "2023-07-14T12:10:00+02:00"

* entry[Composition].fullUrl = $1bComp-NeisseriaGonorrhoeae
* entry[Composition].resource = 1bComp-NeisseriaGonorrhoeae
* entry[DiagnosticReport].fullUrl = $1bDR-NeisseriaGonorrhoeae
* entry[DiagnosticReport].resource = 1bDR-NeisseriaGonorrhoeae
* entry[Patient].fullUrl = $Pat-001
* entry[Patient].resource = Pat-001
* entry[Observation].fullUrl = $1bObs-NeisseriaGonorrhoeae
* entry[Observation].resource = 1bObs-NeisseriaGonorrhoeae
* entry[Specimen][0].fullUrl = $1bSpec-Specimen
* entry[Specimen][=].resource = 1bSpec-Specimen
* entry[ServiceRequest][0].fullUrl = $1bSR-Order
* entry[ServiceRequest][=].resource = 1bSR-Order

* entry[PractitionerRole][0].fullUrl = $1PR-KsAbc
* entry[PractitionerRole][=].resource = 1PR-KsAbc

* entry[Practitioner][0].fullUrl = $1Pract-KsAbc
* entry[Practitioner][=].resource = 1Pract-KsAbc

* entry[Organization][0].fullUrl = $1bOrg-Broker
* entry[Organization][=].resource = 1bOrg-Broker
* entry[Organization][+].fullUrl = $1bOrg-Labor
* entry[Organization][=].resource = 1bOrg-Labor
* entry[Organization][+].fullUrl = $1Org-KsAbc
* entry[Organization][=].resource = 1Org-KsAbc

