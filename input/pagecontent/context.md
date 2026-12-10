Launch context is returned in the token response, as SMART App Launch requires. Apps read it there, not from the access token.

| Parameter | Where | Value |
|---|---|---|
| `patient` | Token response, and a claim in the access token | The patient's uuid. It is the FHIR id of the `Patient` resource FHIR2 serves. |
| `encounter` | Token response, when the launch named a visit | The OpenMRS **visit** uuid. FHIR2 serves visits as `Encounter` resources under the same id, so `Encounter/{encounter}` resolves. |
| `fhirUser` | ID token | `Practitioner/{uuid}` for a user with a provider record. A user without one gets no `fhirUser`. |

OpenMRS records clinical encounters inside visits. A launch that names "the encounter" in SMART's sense names the visit the clinician is working in, which is the unit an app usually needs.

Not supplied: `need_patient_banner`, `smart_style_url`, `intent`, `tenant` and `fhirContext`.

### Fresh context per launch

Context is written by the launch itself. A second launch in the same browser gets fresh context only if the realm's flow tries the SMART authenticator before Keycloak's cookie authenticator; with the cookie first, the second launch is satisfied by the existing session and receives the previous launch's patient. The reference realm orders the flow correctly; a deployment that reorders it reintroduces the problem, and nothing in the module can detect that.
