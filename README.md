# SMART on FHIR for OpenMRS

An HL7 FHIR R4 implementation guide stating how an OpenMRS server running the smartonfhir module implements
[SMART App Launch 2.2.0](https://hl7.org/fhir/smart-app-launch/STU2.2/), and what it does not implement yet.
It defines no profiles: the launch, scopes and discovery are HL7's, and the resources are those of the
[OpenMRS FHIR2 module](https://fhir.openmrs.org).

* **Published guide (CI build):** https://mherman22.github.io/openmrs-contrib-smartonfhir-ig/
* **Status:** draft, describing the components as verified on 10 December 2026.

What it states was read from the code and checked on a running stack:

* [openmrs-module-smartonfhir](https://github.com/openmrs/openmrs-module-smartonfhir): discovery, the app registry, the launch servlets, bearer-token verification
* [openmrs-contrib-keycloak-smart-auth](https://github.com/openmrs/openmrs-contrib-keycloak-smart-auth): the Keycloak launch authenticators, the audience check, the context mapper
* [openmrs-contrib-keycloak-auth](https://github.com/openmrs/openmrs-contrib-keycloak-auth): OpenMRS users in Keycloak
* [openmrs-esm-smart-app-launch-app](https://github.com/mherman22/openmrs-esm-smart-app-launch-app) and [openmrs-distro-smartonfhir](https://github.com/mherman22/openmrs-distro-smartonfhir)

When one of them changes what it advertises or grants, update this guide in the same release. Gaps are listed on
[`input/pagecontent/limitations.md`](input/pagecontent/limitations.md).

## Repository layout

| Path | Contents |
|---|---|
| `sushi-config.yaml` | Guide metadata, pages and menu |
| `input/fsh/` | FHIR Shorthand: the server's CapabilityStatement |
| `input/pagecontent/` | Narrative pages (Markdown) |
| `input/ignoreWarnings.txt` | QA messages accepted, each with the reason |
| `.github/workflows/build.yml` | Builds every push and pull request, uploads the QA report, fails on QA errors, and publishes `main` to GitHub Pages |

## Building locally

Prerequisites: Node.js 18 or later, and Docker (or Java 17+, Ruby and Jekyll).

```sh
npm install -g fsh-sushi
curl -L https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar \
  -o input-cache/publisher.jar --create-dirs
docker run --rm -v "$PWD":/ig -w /ig hl7fhir/ig-publisher-base:latest \
  java -jar ./input-cache/publisher.jar publisher -ig . -trust-template fhir2.base.template
open output/index.html
```

To check only the FHIR Shorthand, run `sushi build .`. Add `-tx n/a` when the HL7 terminology server is
unreachable. Review `output/qa.html` after a full build.

## Conventions

* Every claim names behaviour that was observed, not intended. A capability is listed as supported only once a
  launch has walked it end to end.
* Never put credentials, tokens or real patient data in pages or examples.
