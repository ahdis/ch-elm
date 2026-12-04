RuleSet: 1bSpec-Specimen-Content
* collection.collectedDateTime = "2023-07-10T14:10:00+02:00"

Alias: $1bSpec-Specimen = urn:uuid:0a49e141-4973-4bcd-bc82-cb8137bea372
Instance: 1bSpec-Specimen
InstanceOf: ChElmSpecimen
Usage: #inline
* insert 1bSpec-Specimen-Content
* subject = Reference($Pat-001)

Instance: 1bSpec-Specimen-Standalone
InstanceOf: ChElmSpecimen
Usage: #example
Title: "1bSpec - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Specimen: Laboratory"
* id = "1bSpec-Specimen"
* insert 1bSpec-Specimen-Content
* subject = Reference(Pat-001)

