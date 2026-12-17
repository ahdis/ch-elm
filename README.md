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
scripts/build-docker.sh
```

It downloads the publisher to `~/.fhir/tools/publisher` only when a newer release exists, so the build uses the same version as the CI build. Offline, it uses the one it has.

The pages are written to `output/en/`, the QA report to `output/qa.html`. The script builds with `-rapido` (also `npm run build:ig -- -rapido`), so the publisher reuses the results of the previous build for unchanged files.

Terminology server responses are cached in `input-cache/txcache`, which is not in git. Copy it from an existing checkout to speed up the first build in a new clone or worktree.

## Terminology handling

The FOPH maintains the terminology on the ABN environment. `scripts/updateterminology.sh` downloads its ValueSets, ConceptMaps and CodeSystems into `input/resources`. It needs curl, jq and the ABN client certificate:

```bash
ELM_CERT=~/.certs/infreport-client.cer ELM_KEY=~/.certs/infreport-client.key scripts/updateterminology.sh
```

Files where only the version date changed are skipped, `--all` rewrites them anyway. `--date 2027-01-01` downloads the terminology as it will be on that date, for example when a code's validity ends before a release. The script header explains how to extract the certificate and key from a `.p12` file.

## Examples

The example document Bundles of the IG are FSH instances in [`input/fsh/examples/`](input/fsh/examples/). Patients, organizations, practitioners and practitioner roles used by several Bundles are in [`patient.fsh`](input/fsh/examples/patient.fsh), [`organization.fsh`](input/fsh/examples/organization.fsh) and [`practitioner.fsh`](input/fsh/examples/practitioner.fsh) in the same folder. They are named by their role, not by the person or organization, e.g. `Pat-Default`, `Org-Lab` or `PR-Orderer`, so their data can be replaced without touching the Bundles that use them. Where a shared instance also has its own example page, its `-Standalone` instance keeps the id of that page, e.g. `Pract-Orderer-Practice-Standalone` has the id `Pract-PeterHauser`.

### New example

1. Copy the FSH file of a similar example, e.g. [`input/fsh/examples/3Doc-CPE.fsh`](input/fsh/examples/3Doc-CPE.fsh), and adapt it. Resources that only belong to this Bundle get the id `<bundle id>-<type>`, e.g. `3Doc-CPE-Obs`, with the types `Comp` (Composition), `Obs` (Observation), `Spec` (Specimen), `SR` (ServiceRequest) and `DR` (DiagnosticReport). Each of them gets a new UUID (`uuidgen | tr A-Z a-z`) as alias above the instance, e.g. `Alias: $3Doc-CPE-Obs = urn:uuid:...`. The Bundle adds them with `insert Entry(3Doc-CPE-Obs)`, which uses the alias as fullUrl, and references use the alias too, e.g. `Reference($3Doc-CPE-Obs)`. A resource that is also a standalone example with its own page, like [`1Obs-NeisseriaGonorrhoeae`](input/fsh/examples/1-NeisseriaGonorrhoeae/1Obs-NeisseriaGonorrhoeae.fsh), has a second instance `<name>-Standalone` with the same `id` and relative references, the shared rules are in the RuleSet `<name>-Content`.
2. Give the Bundle instance a `Title` and `Description`. SUSHI uses them as name and description of the example in the IG.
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
