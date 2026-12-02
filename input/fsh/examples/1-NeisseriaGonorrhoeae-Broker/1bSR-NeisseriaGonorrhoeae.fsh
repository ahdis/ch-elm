RuleSet: 1bSR-Order-Content
* identifier.value = "22000938108"
* status = #completed
* intent = #order
* code = $loinc#697-3 "Neisseria gonorrhoeae [Presence] in Urethra by Organism specific culture"

Alias: $1bSR-Order = urn:uuid:0c993125-0b52-412e-983a-47d6d0781491
Instance: 1bSR-Order
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #inline
* insert 1bSR-Order-Content
* subject = Reference($Pat-001)
* specimen = Reference($1bSpec-Specimen)
* requester = Reference($1PR-KsAbc)

Instance: 1bSR-Order-Standalone
InstanceOf: ChElmServiceRequestLaboratoryOrder
Usage: #example
Title: "1bSR - Order"
Description: "Example for a CH ELM ServiceRequest: Laboratory Order"
* id = "1bSR-Order"
* insert 1bSR-Order-Content
* subject = Reference(Pat-001)
* specimen = Reference(1bSpec-Specimen)
* requester = Reference(1PR-KsAbc)