RuleSet: Entry(name)
* entry[+].fullUrl = ${name}
* entry[=].resource = {name}

RuleSet: LabReportCompositionType
* type.coding[0].version = "http://snomed.info/sct/2011000195101"
* type.coding[=] = $sct#4241000179101 "Laborbericht"
* type.coding[+] = $loinc#11502-2 "Laboratory report"
