### Summary

This guide describes how an OpenMRS server implements [SMART App Launch 2.2.0](https://hl7.org/fhir/smart-app-launch/STU2.2/). It is a conformance statement for one combination of components, not a new specification: the launch protocol, scopes and discovery document are HL7's, and the FHIR resources are those of the [OpenMRS FHIR2 module](https://fhir.openmrs.org). What this guide adds is which parts of SMART OpenMRS supports, how they map onto OpenMRS concepts, and which parts it does not support yet.

**Status: draft.** It describes the components as they stand on 10 December 2026, verified on a running reference application stack. Nothing here is released.

### The components

| Component | Role |
|---|---|
| [openmrs-module-smartonfhir](https://github.com/openmrs/openmrs-module-smartonfhir) | Serves the discovery document, keeps the registry of launchable apps, starts an EHR launch, and verifies bearer tokens on the FHIR2 API. |
| [openmrs-contrib-keycloak-smart-auth](https://github.com/openmrs/openmrs-contrib-keycloak-smart-auth) | Keycloak 26 extensions: the launch authenticators, the required audience check, and the mapper that returns launch context. |
| [openmrs-contrib-keycloak-auth](https://github.com/openmrs/openmrs-contrib-keycloak-auth) | Lets Keycloak sign people in with their OpenMRS accounts. |
| [openmrs-esm-smart-app-launch-app](https://github.com/mherman22/openmrs-esm-smart-app-launch-app) | The OpenMRS 3 frontend: *Launch an app* in the patient chart and the patient picker a standalone launch needs. |
| [openmrs-distro-smartonfhir](https://github.com/mherman22/openmrs-distro-smartonfhir) | A compose stack that assembles all of the above with a Keycloak realm and a demonstration app. |

The FHIR endpoint is the FHIR2 module's: `https://{host}/openmrs/ws/fhir2/R4`. An app's `iss` and `aud` are that URL.

### What an app needs to know

An app that follows SMART App Launch 2.2.0 needs nothing OpenMRS-specific beyond what this guide states:

- Read [the discovery document](conformance.html#discovery) at `{iss}/.well-known/smart-configuration`.
- Send `aud`, set to the FHIR endpoint, on the authorization request. Keycloak refuses the request without it.
- Use PKCE with `S256`. Keycloak refuses the request without it.
- Read `patient` and `encounter` from the token response, and `fhirUser` from the ID token. See [Launch context](context.html).
- Expect every request to run with the privileges of the OpenMRS user who launched the app. See [Known limitations](limitations.html).

### Relation to other guides

- **[SMART App Launch 2.2.0](https://hl7.org/fhir/smart-app-launch/STU2.2/)**: the specification this guide conforms to. It is a dependency of this guide.
- **[OpenMRS Core FHIR Implementation Guide](https://fhir.openmrs.org)**: the profiles of the resources FHIR2 serves. It documents the FHIR2 module, which works without SMART; this guide covers only what the smartonfhir module adds. It is linked rather than a package dependency because it is not published to the FHIR package registry.
