# CH ELM (R4)
FHIR® Implementation Guide for the Electronic Laboratory Report of the Swiss Federal Office of Public Health (FOPH).

* [Current Stable Version](https://fhir.ch/ig/ch-elm/index.html)
* [CI Build](https://build.fhir.org/ig/ahdis/ch-elm/branches/master/index.html)

## Building the IG

Requires Java 17 or newer, Jekyll and SUSHI (`npm install -g fsh-sushi`):

```bash
npm run update:publisher
npm run build:ig
```

Using Docker:

```bash
docker run --rm -v "$PWD":/home/publisher/ig -v "$HOME/.fhir":/home/publisher/.fhir hl7fhir/ig-publisher-base bash -c "_updatePublisher.sh -y && _genonce.sh"
```

The pages are written to `output/en/`, the QA report to `output/qa.html`.

## Terminology handling

The FOPH maintains the terminology on the ABN environment. `scripts/updateterminology.sh` downloads its ValueSets, ConceptMaps and CodeSystems into `input/resources`. It needs curl, jq and the ABN client certificate:

```bash
ELM_CERT=~/.certs/infreport-client.cer ELM_KEY=~/.certs/infreport-client.key scripts/updateterminology.sh
```

Files where only the version date changed are skipped, `--all` rewrites them anyway. `--date 2027-01-01` downloads the terminology as it will be on that date, for example when a code's validity ends before a release. The script header explains how to extract the certificate and key from a `.p12` file.

## Examples

The example document Bundles of the IG are FSH instances in [`input/fsh/examples/`](input/fsh/examples/). Patients, organizations, practitioners and practitioner roles used by several Bundles are in [`patient.fsh`](input/fsh/examples/patient.fsh), [`organization.fsh`](input/fsh/examples/organization.fsh) and [`practitioner.fsh`](input/fsh/examples/practitioner.fsh) in the same folder. They are named by their role, not by the person or organization, e.g. `Pat-Default`, `Org-Lab` or `PR-Orderer`, so their data can be replaced without touching the Bundles that use them. Where a shared instance also has its own example page, its `-Standalone` instance keeps the id of that page, e.g. `Pract-Orderer-Practice-Standalone` has the id `Pract-PeterHauser`.

### Test values

Examples use only test values. Reuse a patient, organization or practitioner from [`patient.fsh`](input/fsh/examples/patient.fsh), [`organization.fsh`](input/fsh/examples/organization.fsh) or [`practitioner.fsh`](input/fsh/examples/practitioner.fsh) where you can. A new one gets values that no other one has:

| Value | Pattern | Next free |
|---|---|---|
| AHV | `756` + a repeated digit + [check digit](https://fhir.ch/ig/ch-core/6.0.0/StructureDefinition-ch-core-ahvn13-identifier.html) | `7569999999991` |
| GLN | `7601999999` + running number + [check digit](https://fhir.ch/ig/ch-core/6.0.0/StructureDefinition-ch-core-gln-identifier.html) | `7601999999110`, `7601999999127` |
| UID | `CHE` + a repeated digit + [check digit](https://fhir.ch/ig/ch-core/6.0.0/StructureDefinition-ch-core-uidb-identifier.html) | `CHE888888889` |
| BER | `A` + a repeated digit + [check digit](https://fhir.ch/ig/ch-core/6.0.0/StructureDefinition-ch-core-ber-identifier.html) | `A55555555` |
| ZSR | letter + 6 digits, the letter is the [check digit](https://fhir.ch/ig/ch-core/6.0.0/StructureDefinition-ch-core-zsr-identifier.html) | `F999998` |
| Phone | `+41 78 999 xx xx` (block unallocated as of December 2026 in the [BAKOM number register](https://www.egov.swiss/de/nummernbloecke/e164-nummernblock-suchen-formular)) | `+41 78 999 00 03` |
| E-mail | domain ends in `.example` ([RFC 6761](https://www.rfc-editor.org/rfc/rfc6761)) | |
| Address | a public building of a larger town, see below | |

The GLN, UID and ZSR values in the table are checked as unassigned in the [Refdata partner database](https://www.refdata.ch/de/partner/abfrage/partner-refdatabase-gln), the [UID register](https://www.uid.admin.ch) and the [ZSR register](https://apps.sasis.ch/zsr/de/kurzversion). A new GLN, UID or ZSR outside them needs the same check. A wrong check digit shows up as an error in the IG build.

One AHV number does not follow the pattern: the default patient Antoine Dupont keeps the sequential `7561234567897`.

Addresses are real, so that they can be geocoded, and belong to a public building without dwellings, so that they do not point to a private person. Several persons and organizations can share one:

| Town | Address | Building |
|---|---|---|
| Basel | Centralbahnstrasse 10, 4051 Basel BS | main station |
| Bern | Bahnhofplatz 10, 3011 Bern BE | main station |
| Fribourg | Place de l'Hôtel-de-Ville 3, 1700 Fribourg FR | town hall |
| Genève | Place de Cornavin 7, 1201 Genève GE | main station |
| Zürich | Bahnhofplatz 15, 8001 Zürich ZH | main station |
| Pristina | Rruga George Bush 31, 10000 Pristina XK | university rectorate |

Take a patient and an orderer from the same town where the example tells a story, as in [`usecase.md`](input/pagecontent/usecase.md). For another town, look up the building in the [Federal Register of Buildings and Dwellings](https://www.housing-stat.ch/de/data/query/adrtoegid.html) and check that it has no dwellings.

### New example

1. Copy the FSH file of a similar example, e.g. [`input/fsh/examples/3Doc-CPE.fsh`](input/fsh/examples/3Doc-CPE.fsh), and adapt it. Resources that only belong to this Bundle get the id `<bundle id>-<type>`, e.g. `3Doc-CPE-Obs`, with the types `Comp` (Composition), `Obs` (Observation), `Spec` (Specimen), `SR` (ServiceRequest) and `DR` (DiagnosticReport). Each of them gets a new UUID (`uuidgen | tr A-Z a-z`) as alias above the instance, e.g. `Alias: $3Doc-CPE-Obs = urn:uuid:...`. The Bundle adds them with `insert Entry(3Doc-CPE-Obs)`, which uses the alias as fullUrl, and references use the alias too, e.g. `Reference($3Doc-CPE-Obs)`. A resource that is also a standalone example with its own page, like [`1Obs-NeisseriaGonorrhoeae`](input/fsh/examples/1-NeisseriaGonorrhoeae/1Obs-NeisseriaGonorrhoeae.fsh), has a second instance `<name>-Standalone` with the same `id` and relative references, the shared rules are in the RuleSet `<name>-Content`.
2. Give the Bundle instance a `Title` and `Description`. SUSHI uses them as name and description of the example in the IG. Add `* insert TestData` below them. Use the existing patients, organizations and practitioners, or a new one with values from [Test values](#test-values).
3. Add the example in [`input/pagecontent/document.md`](input/pagecontent/document.md) for the xml and json versions.
4. Run the IG Publisher and check that no errors have been created.
5. If the example causes new warnings that are intended, add them to [`input/ignoreWarnings.txt`](input/ignoreWarnings.txt). Copy them from `output/qa.txt` instead of `qa.html`.
6. Add/Update [Changelog](input/pagecontent/changelog.md).

## Releasing

Releases are published on [fhir.ch](https://fhir.ch) with the [Build IG and publish](https://github.com/hl7ch/hl7ch.github.io/actions/workflows/BuildIG_publish.yaml) workflow of [hl7ch/hl7ch.github.io](https://github.com/hl7ch/hl7ch.github.io#publish-an-ig). For CH ELM:

1. In `sushi-config.yaml` set `date` to the release date and `releaseLabel: release`, in `input/pagecontent/changelog.md` replace `xx` in the version heading with the same date, in `publication-request.json` set `version` and `path`.
2. Open a PR, check that the QA report of its branch build (`https://build.fhir.org/ig/ahdis/ch-elm/branches/<branch>/qa.html`) shows no new errors, and merge it to master.
3. Ask someone with write access to hl7ch/hl7ch.github.io to run the workflow with the repository `ahdis/ch-elm`, the IG name `ch-elm`, the branch `master` and the version. It tags the published commit in ahdis/ch-elm with the version, e.g. `1.16.0`.
4. Start the next version: increase `version`, set `releaseLabel: ci-build` and add a changelog heading `### x.y.z 20xx/xx/xx`.
