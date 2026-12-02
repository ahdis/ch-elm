Alias: $Pat-006 = urn:uuid:d189659b-512b-48b0-b04a-c0b1d1208a3a
Instance: Pat-006
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Ernst Karl Tanner"
Description: "Example for a CH ELM Patient - full name (and full address)"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "Tanner"
* name.given = "Ernst Karl"
* birthDate = "1966-08-22"
* address[home].use = #home
* address[home].line = "Tannenstrasse 10a"
* address[home].line.extension[streetName].valueString = "Tannenstrasse"
* address[home].line.extension[houseNumber].valueString = "10a"
* address[home].postalCode = "3000"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH


Instance: Pat-005
InstanceOf: ChElmPatientInitials
Usage: #example
Title: "Pat - ET"
Description: "Example for a CH ELM Patient - initials"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "T"
* name.given = "E"
* birthDate = "1966-08-22"
* address[home].use = #home
* address[home].postalCode = "3000"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-VCT
InstanceOf: ChElmPatientVCT
Usage: #example
Title: "Pat - VCT with localpid"
Description: "Example for a CH ELM Patient with VCT Code"
* gender = #male
* identifier.type = $v2-0203#MR
* identifier.system = "urn:oid:2.999.1.2.3.4"
* identifier.value = "kste12345"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #unknown
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #unknown
* birthDate = "1966-08-22"
* address[home].use = #home
* address[home].postalCode = "3000"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-VCT-Deprecated
InstanceOf: ChElmPatientVCT
Usage: #example
Title: "Pat - VCT with extension (deprecated)"
Description: "Example for a CH ELM Patient with VCT Code (Deprecated)"
* gender = #male
* name.extension[vctcode].valueString = "kste12345"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #masked
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #masked
* birthDate = "1966-08-22"
* address[home].use = #home
* address[home].postalCode = "3000"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-004
InstanceOf: ChElmPatientHIV
Usage: #example
Title: "Pat - HIV"
Description: "Example for a CH ELM Patient - special case HIV/AIDS"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.extension[hivcode].valueString = "E5"
* name.given.extension[dataabsentreason].valueCode = #masked
* name.family.extension[dataabsentreason].valueCode = #masked
* birthDate = "1966-08-22"
* address[home].use = #home
* address[home].postalCode = "3000"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH 



Instance: Pat-007
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Lilly Liechtenstein"
Description: "Example for a CH ELM Patient - IDN Liechtenstein"
* identifier[IDN].system = "urn:oid:2.16.438.10.20.10.10.1.2.1"
* identifier[IDN].value = "1234567890123"
* name.family = "Liechtenstein"
* name.given[0] = "Lilly"
* gender = #female
* birthDate = "2000-09-14"
* address[home].state = "FL"
* address[home].country = "LI"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#LI


Alias: $Pat-002 = urn:uuid:5d0a2124-112e-4be1-821a-f3b1b7c0af00
Instance: Pat-002
InstanceOf: Patient
Usage: #inline
* identifier.system = "urn:oid:2.16.756.5.32"
* identifier.value = "7561234567897"
* name.family = "F"
* name.given = "H"
* gender = #female
* birthDate = "1985-10-17"
* address.use = #home
* address.city = "Derendingen"
* address.state = "SO"
* address.postalCode = "4552"
* address.country = "CH"
* address.country.extension.url = "http://hl7.org/fhir/StructureDefinition/iso21090-codedString"
* address.country.extension.valueCoding = urn:iso:std:iso:3166#CH


Alias: $Pat-003 = urn:uuid:77978acf-7563-4875-9b7c-4efcebf6111e
Instance: Pat-003
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Antoine Dupont"
Description: "Example for a CH ELM Patient - full name"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family = "Dupont"
* name.given = "Antoine"
* birthDate = "1981-02-07"
* telecom.system = #phone
* telecom.value = "+41 76 222 55 22"
* address[home].use = #home
* address[home].line = "Rue de la république 10"
* address[home].line.extension[streetName].valueString = "Rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Alias: $Pat-008 = urn:uuid:5fa7028c-51be-4137-8606-c5e7f0da5b2c
Instance: Pat-008
InstanceOf: ChElmPatientInitials
Usage: #example
Title: "Pat - AD"
Description: "Example for a CH ELM Patient - initials (Antoine Dupont)"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family = "D"
* name.given = "A"
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-UnknownBirthDate
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Antoine Dupont (unknown birthdate)"
Description: "Example for a CH ELM Patient - unknown birthdate"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family = "Dupont"
* name.given = "Antoine"
* birthDate.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* birthDate.extension[dataabsentreason].valueCode = #unknown
* telecom.system = #phone
* telecom.value = "+41 76 222 55 22"
* address[home].use = #home
* address[home].line = "Rue de la république 10"
* address[home].line.extension[streetName].valueString = "Rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-PartialBirthDate
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Antoine Dupont (partial birthdate)"
Description: "Example for a CH ELM Patient - partial birthdate"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family = "Dupont"
* name.given = "Antoine"
* birthDate = "1981"
* telecom.system = #phone
* telecom.value = "+41 76 222 55 22"
* address[home].use = #home
* address[home].line = "Rue de la république 10"
* address[home].line.extension[streetName].valueString = "Rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Instance: Pat-UnknownName
InstanceOf: ChElmPatient
Usage: #example
Title: "Pat - Antoine Dupont (unknown name)"
Description: "Example for a CH ELM Patient - unknown name"
* gender = #male
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #unknown
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #unknown
* birthDate = "1981-02-07"
* telecom.system = #phone
* telecom.value = "+41 76 222 55 22"
* address[home].use = #home
* address[home].line = "Rue de la république 10"
* address[home].line.extension[streetName].valueString = "Rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].postalCode = "1227"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Alias: $Pat-HIV-H5 = urn:uuid:6e895489-3d83-42f1-98a4-b67ac2588aee
Instance: Pat-HIV-H5
InstanceOf: ChElmPatientHIV
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.extension[hivcode].valueString = "H5"
* name.family.extension[dataabsentreason].valueCode = #masked
* name.given.extension[dataabsentreason].valueCode = #masked
* gender = #female
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-AntoineDupont-Initials = urn:uuid:6364a7b1-39f1-4866-8872-4af10abeaba1
Instance: Pat-AntoineDupont-Initials
InstanceOf: ChElmPatientInitials
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "D"
* name.given = "A"
* gender = #male
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-AntoineDupont-Phone = urn:uuid:107c6fe4-77be-4ac3-b772-cfb1432ac1a5
Instance: Pat-AntoineDupont-Phone
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "Dupont"
* name.given = "Antoine"
* telecom.system = #phone
* telecom.value = "+41 76 222 55 22"
* gender = #male
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].line = "rue de la république 10"
* address[home].line.extension[streetName].valueString = "rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-AntoineDupont-EmergingPathogen = urn:uuid:22baf118-fffd-42d6-a688-2c1eed5bae4f
Instance: Pat-AntoineDupont-EmergingPathogen
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567866"
* name.family = "Dupont"
* name.given = "Antoine"
* telecom.system = #phone
* telecom.value = "41762225522"
* gender = #male
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].line = "Rue de la république 10"
* address[home].line.extension[streetName].valueString = "Rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-AntoineDupont = urn:uuid:2261e399-02ca-429e-a60e-a3f171e70aa8
Instance: Pat-AntoineDupont
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "Dupont"
* name.given = "Antoine"
* gender = #male
* birthDate = "1981-02-07"
* address[home].use = #home
* address[home].line = "rue de la république 10"
* address[home].line.extension[streetName].valueString = "rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-MonikaDelemat = urn:uuid:c07ce70e-d507-4a4a-a557-dc8425711aad
Instance: Pat-MonikaDelemat
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7562295883070"
* name.family = "Delemat"
* name.given = "Monika"
* gender = #female
* birthDate = "1960-08-22"
* address[home].use = #home
* address[home].line = "Bahnhofstrasse 27"
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].postalCode = "3000"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-MonikaDelemat-Initials = urn:uuid:36210d57-c2af-4081-8965-f099ab9ed729
Instance: Pat-MonikaDelemat-Initials
InstanceOf: ChElmPatientInitials
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7562295883070"
* name.family = "D"
* name.given = "M"
* gender = #female
* birthDate = "1960-08-22"
* address[home].use = #home
* address[home].city = "Bern"
* address[home].state = "BE"
* address[home].postalCode = "3000"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-HerberFrimousse = urn:uuid:bcdd7c8f-1f8e-4efa-90c3-e8dff02e6ad0
Instance: Pat-HerberFrimousse
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561733446723"
* name.family = "Frimousse"
* name.given = "Herber"
* gender = #female
* birthDate = "1985-10-17"
* address[home].use = #home
* address[home].line = "Bahnhofstrasse 27"
* address[home].city = "Derendingen"
* address[home].state = "SO"
* address[home].postalCode = "4552"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-FridaHildetter-Initials = urn:uuid:c087e573-4b0e-4d07-a51a-6cd1280fc1c5
Instance: Pat-FridaHildetter-Initials
InstanceOf: ChElmPatientInitials
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561733446723"
* name.family = "H"
* name.given = "F"
* gender = #female
* birthDate = "1985-10-17"
* address[home].use = #home
* address[home].city = "Derendingen"
* address[home].state = "SO"
* address[home].postalCode = "4552"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-FridaHildetter = urn:uuid:f8454a2f-f5bd-4c11-a1c7-26b6de481c31
Instance: Pat-FridaHildetter
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561733446723"
* name.family = "Hildetter"
* name.given = "Frida"
* gender = #female
* birthDate = "1985-10-17"
* address[home].use = #home
* address[home].line = "Bahnhofstrasse 27"
* address[home].city = "Derendingen"
* address[home].state = "SO"
* address[home].postalCode = "4552"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-DonnaMeier = urn:uuid:e61eaeee-4af9-4057-a524-02b3552b2761
Instance: Pat-DonnaMeier
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561733446723"
* name.family = "Meier"
* name.given = "Donna"
* gender = #female
* birthDate = "1985-10-17"
* address[home].use = #home
* address[home].line = "Bahnhofstrasse 27"
* address[home].city = "Derendingen"
* address[home].state = "SO"
* address[home].postalCode = "4552"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-UnknownNameBirthDate = urn:uuid:51c8d2d5-baff-40e1-85ae-0f582e5935d3
Instance: Pat-UnknownNameBirthDate
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #unknown
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #unknown
* gender = #female
* birthDate.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* birthDate.extension[dataabsentreason].valueCode = #unknown
* address[home].use = #home
* address[home].line = "rue de la république 10"
* address[home].line.extension[streetName].valueString = "rue de la république"
* address[home].line.extension[houseNumber].valueString = "10"
* address[home].city = "Carouge"
* address[home].state = "GE"
* address[home].postalCode = "1227"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-VCT-Deprecated-Derendingen = urn:uuid:4d6d1079-078a-4f89-935e-79361947af56
Instance: Pat-VCT-Deprecated-Derendingen
InstanceOf: ChElmPatientVCT
Usage: #inline
* name.extension[vctcode].valueString = "kste12345"
* name.family.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.family.extension[dataabsentreason].valueCode = #masked
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #masked
* gender = #female
* birthDate = "1985-10-17"
* address[home].use = #home
* address[home].city = "Derendingen"
* address[home].state = "SO"
* address[home].postalCode = "4552"
* address[home].country = "CH"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH

Alias: $Pat-B-UnknownGivenName = urn:uuid:f3292538-08ec-4851-9bc5-f1fa0f5d584c
Instance: Pat-B-UnknownGivenName
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "B"
* name.given.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* name.given.extension[dataabsentreason].valueCode = #unknown
* gender = #female
* birthDate = "2002-02-02"
* address[home].use = #home
* address[home].city = "Zürich"
* address[home].postalCode = "8000"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-QB-UnknownBirthDate = urn:uuid:f7f4a26e-ffd8-40bc-97e1-a4897c8117e5
Instance: Pat-QB-UnknownBirthDate
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "B"
* name.given = "Q"
* gender = #female
* birthDate.extension[dataabsentreason].url = "http://hl7.org/fhir/StructureDefinition/data-absent-reason"
* birthDate.extension[dataabsentreason].valueCode = #unknown
* address[home].use = #home
* address[home].city = "Zürich"
* address[home].postalCode = "8000"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"

Alias: $Pat-QB-PartialBirthDate = urn:uuid:56882cfb-aee1-4c0f-9519-ae7509df9926
Instance: Pat-QB-PartialBirthDate
InstanceOf: ChElmPatient
Usage: #inline
* identifier[AHVN13].system = "urn:oid:2.16.756.5.32"
* identifier[AHVN13].value = "7561234567897"
* name.family = "B"
* name.given = "Q"
* gender = #female
* birthDate = "2015-10"
* address[home].use = #home
* address[home].city = "Zürich"
* address[home].postalCode = "8000"
* address[home].country.extension[countrycode].valueCoding = urn:iso:std:iso:3166#CH
* address[home].country = "CH"
