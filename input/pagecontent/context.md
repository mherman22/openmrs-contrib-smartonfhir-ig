Launch context is returned in the token response, as SMART App Launch requires. Apps read it there, not from the access token.

| Parameter | Where | Value |
|---|---|---|
| `patient` | Token response, and a claim in the access token | The patient's uuid. It is the FHIR id of the `Patient` resource FHIR2 serves. The module reads the claim from the access token but does not use it yet. |
| `encounter` | Token response and access token, when the launch named a visit | The OpenMRS **visit** uuid. FHIR2 serves visits as `Encounter` resources under the same id, so `Encounter/{encounter}` resolves. |
| `fhirUser` | ID token | `Practitioner/{uuid}`. For a user with active provider records it names the one with the lowest id; for a user without one it names the user's own uuid, which FHIR2 also serves as a `Practitioner`. It is left out only when the user's providers cannot be read. |

OpenMRS records clinical encounters inside visits. A launch that names "the encounter" in SMART's sense names the visit the clinician is working in, which is the unit an app usually needs.

Not supplied: `need_patient_banner`, `smart_style_url`, `intent`, `tenant` and `fhirContext`.

### Fresh context per launch

Context is kept in Keycloak's user session, and a launch only overwrites it when it sets context of its own.

- **EHR launch.** The reference realm tries the SMART authenticator before Keycloak's cookie authenticator, so every EHR launch writes fresh context. A deployment that puts the cookie first makes a second EHR launch in the same browser receive the previous launch's patient, and nothing in the module can detect that.
- **Standalone launch: a known defect.** A standalone launch carries no launch handle, so the SMART authenticator passes it on and Keycloak's cookie authenticator accepts the existing session. The login form and the patient picker are both skipped, and the app receives the patient, and the visit, of the previous launch in that browser. Measured on the reference stack: after an EHR launch from one patient's chart, a standalone launch in the same browser was handed that patient with no prompt. It lasts until the Keycloak session ends, so the only mitigation today is to end it through `end_session_endpoint`. The fix lies in the Keycloak extensions or the realm, not in the OpenMRS module.
