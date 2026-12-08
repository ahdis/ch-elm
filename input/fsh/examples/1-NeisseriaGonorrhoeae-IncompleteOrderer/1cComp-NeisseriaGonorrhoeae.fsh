RuleSet: 1cComp-NeisseriaGonorrhoeae-Content
* language = #de-CH
* identifier.system = "urn:ietf:rfc:3986"
* identifier.value = "urn:uuid:fa3f51bb-22ac-4cba-9e25-482a3bccb00b"
* status = #final
* type[0].coding[0] = $sct#4241000179101 "Laborbericht"
* type[=].coding[=].version = "http://snomed.info/sct/2011000195101"
* type[=].coding[+] = $loinc#11502-2 "Laboratory report"
* date = "2023-07-14T16:00:00+02:00"
* title = "Laborbericht vom 14.07.2023"
* section[lab-no-subsections].title = "Analyseergebnisse der mikrobiologischen Untersuchung"
* section[lab-no-subsections].code = $loinc#18725-2 "Microbiology studies (set)"

Alias: $1cComp-NeisseriaGonorrhoeae = urn:uuid:31dba7df-9eef-4080-974b-0298988ba485
Instance: 1cComp-NeisseriaGonorrhoeae
InstanceOf: ChElmComposition
Usage: #inline
* insert 1cComp-NeisseriaGonorrhoeae-Content
* subject = Reference($Pat-001)
* author = Reference($1Org-Labor)
* section[lab-no-subsections].entry = Reference($1Obs-NeisseriaGonorrhoeae)

Instance: 1cComp-NeisseriaGonorrhoeae-Standalone
InstanceOf: ChElmComposition
Usage: #example
Title: "1cComp - Neisseria Gonorrhoeae"
Description: "Example for a CH ELM Composition: Laboratory Report"
* id = "1cComp-NeisseriaGonorrhoeae"
* insert 1cComp-NeisseriaGonorrhoeae-Content
* subject = Reference(Pat-001)
* author = Reference(1Org-Labor)
* section[lab-no-subsections].entry = Reference(1Obs-NeisseriaGonorrhoeae)
