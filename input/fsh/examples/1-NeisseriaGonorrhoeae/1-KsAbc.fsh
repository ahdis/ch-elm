Alias: $1PR-KsAbc = urn:uuid:e0267553-8d97-4836-bdcd-23a6f5c17d68
Instance: 1PR-KsAbc
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #inline
* practitioner = Reference($1Pract-KsAbc)
* organization = Reference($1Org-KsAbc)

Instance: 1PR-KsAbc-Standalone
InstanceOf: ChElmPractitionerRoleOrderer
Usage: #example
Title: "1PR - Monika Giacometti @ Kantonsspital ABC"
Description: "Example for a CH ELM PractitionerRole: Orderer"
* id = "1PR-KsAbc"
* practitioner = Reference(1Pract-KsAbc)
* organization = Reference(1Org-KsAbc)

Alias: $1Pract-KsAbc = urn:uuid:8338f987-8880-4587-97a1-bf5c3730ee90
Instance: 1Pract-KsAbc
InstanceOf: ChElmPractitionerOrderer
Usage: #example
Title: "1Pract - Monika Giacometti"
Description: "Example for a CH ELM Practitioner: Orderer"
* identifier[GLN].system = "urn:oid:2.51.1.3"
* identifier[GLN].value = "7601000234438"
* identifier[ZSR].system = "urn:oid:2.16.756.5.30.1.123.100.2.1.1"
* identifier[ZSR].value = "Y604801"
* name.family = "Giacometti"
* name.given = "Monika"
* telecom[email].system = #email
* telecom[email].value = "m.giacometti@ks-abc.ch"
* telecom[phone].system = #phone
* telecom[phone].value = "+41 79 111 44 55"



Alias: $1Org-KsAbc = urn:uuid:90e51747-adc0-486f-9dc0-0fd0c61574d4
Instance: 1Org-KsAbc
InstanceOf: ChElmOrganizationOrderer
Usage: #example
Title: "1Org - Kantonsspital ABC"
Description: "Example for a CH ELM Organization: Orderer"
* extension[department].valueString = "Abteilung 2"
* name = "Kantonsspital ABC"
* identifier[BER].system = "urn:oid:2.16.756.5.45"
* identifier[BER].value = "A99684215"
* address.line = "Aortastrasse 22"
* address.line.extension[streetName].valueString = "Aortastrasse"
* address.line.extension[houseNumber].valueString = "22"
* address.line.extension[postOfficeBoxNumber].valueString = "18"
* address.postalCode = "3000"
* address.city = "Bern"
