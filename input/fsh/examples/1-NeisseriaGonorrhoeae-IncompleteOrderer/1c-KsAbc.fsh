Alias: $1cPR-KsAbc = urn:uuid:9f91efed-4358-49f7-830a-23641a837b24
Instance: 1cPR-KsAbc
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($1cPract-KsAbc)

Instance: 1cPR-KsAbc-Standalone
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #example
Title: "1cPR - Giacometti (organization unknown)"
Description: "Example for a CH ELM PractitionerRole: Orderer where the organization is not known, only the practitioner"
* id = "1cPR-KsAbc"
* practitioner = Reference(1cPract-KsAbc)

Alias: $1cPract-KsAbc = urn:uuid:a44af2d1-de37-4f48-8d1e-3ae25bfb7abb
Instance: 1cPract-KsAbc
InstanceOf: ChElmPractitionerOrderer
Usage: #example
Title: "1Pract - Giacometti"
Description: "Example for a CH ELM Practitioner: Orderer where only the name, plz and city is known"
* insert Pract-Orderer-FamilyName
* name.given.extension[dataabsentreason].valueCode = #unknown
* address.postalCode = "3000"
* address.city = "Bern"
