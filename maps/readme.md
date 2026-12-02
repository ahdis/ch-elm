# Examples and maps

The example document Bundles of the IG are FSH instances in [`input/fsh/examples/`](../input/fsh/examples/). Patients, organizations, practitioners and practitioner roles used by several Bundles are in [`patient.fsh`](../input/fsh/examples/patient.fsh), [`organization.fsh`](../input/fsh/examples/organization.fsh) and [`practitioner.fsh`](../input/fsh/examples/practitioner.fsh) in the same folder.

## New example

1. Copy the FSH file of a similar example, e.g. [`input/fsh/examples/3Doc-CPE.fsh`](../input/fsh/examples/3Doc-CPE.fsh), and adapt it. Resources that only belong to this Bundle get the id `<bundle id>-<type>`, e.g. `3Doc-CPE-Obs`, with the types `Comp` (Composition), `Obs` (Observation), `Spec` (Specimen), `SR` (ServiceRequest) and `DR` (DiagnosticReport). Each of them gets a new UUID (`uuidgen | tr A-Z a-z`) as alias above the instance, e.g. `Alias: $3Doc-CPE-Obs = urn:uuid:...`. The Bundle adds them with `insert Entry(3Doc-CPE-Obs)`, which uses the alias as fullUrl, and references use the alias too, e.g. `Reference($3Doc-CPE-Obs)`. A resource that is also a standalone example with its own page, like [`1Obs-NeisseriaGonorrhoeae`](../input/fsh/examples/1-NeisseriaGonorrhoeae/1Obs-NeisseriaGonorrhoeae.fsh), has a second instance `<name>-Standalone` with the same `id` and relative references, the shared rules are in the RuleSet `<name>-Content`.
2. Give the Bundle instance a `Title` and `Description`. SUSHI uses them as name and description of the example in the IG.
3. Add the example in [`input/pagecontent/document.md`](../input/pagecontent/document.md) for the xml and json versions.
4. Run the IG Publisher and check that no errors have been created.
5. If the example causes new warnings that are intended, add them to [`input/ignoreWarnings.txt`](../input/ignoreWarnings.txt). Copy them from `output/qa.txt` instead of `qa.html`.
6. Add/Update [Changelog](../input/pagecontent/changelog.md).

## QrToBundle.map

[`QrToBundle.map`](QrToBundle.map) is a StructureMap that turns a flat list of fields into a CH ELM document Bundle. Its input is a QuestionnaireResponse with one item per field, the linkIds are the paths of the [logical model](../input/fsh/LogicalModel.fsh) (e.g. `LaboratoryReport.Patient.Surname`), see [`qr-example.json`](qr-example.json). The map runs on matchbox (`test.ahdis.ch`):

1. Upload the map with the first request in [`transform.http`](transform.http).
2. Transform a QuestionnaireResponse with the second request in [`transform.http`](transform.http) or with [`transform.sh`](transform.sh) `<file>`, which prints the Bundle as JSON.

Most examples were created this way from FOPH example data and stored as XML in [`input/resources`](../input/resources/), until they were converted to FSH.

## BundleToDocRef.map

[`BundleToDocRef.map`](BundleToDocRef.map) creates the `DocumentReference-Publish-*` examples from a Bundle. [`docref_fsh.sh`](docref_fsh.sh) `<bundle id>` runs it for a Bundle from `fsh-generated/resources` and writes the result to [`input/resources`](../input/resources/).
