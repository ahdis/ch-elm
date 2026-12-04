RuleSet: 1Spec-Specimen-Content
* collection.collectedDateTime = "2023-07-01"

Alias: $1Spec-Specimen = urn:uuid:6f362c99-3692-47b1-bad2-0288fa47d64d
Instance: 1Spec-Specimen
InstanceOf: ChElmSpecimen
Usage: #inline
* insert 1Spec-Specimen-Content
* subject = Reference($Pat-001)

Instance: 1Spec-Specimen-Standalone
InstanceOf: ChElmSpecimen
Usage: #example
Title: "1Spec - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Specimen: Laboratory"
* id = "1Spec-Specimen"
* insert 1Spec-Specimen-Content
* subject = Reference(Pat-001)

