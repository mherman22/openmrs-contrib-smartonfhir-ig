### Supported for requesting

| Scope | Granted | Notes |
|---|---|---|
| `openid`, `profile`, `fhirUser` | Yes | ID token with `fhirUser`. |
| `launch` | Yes | EHR launch. |
| `launch/patient` | Yes | Standalone launch; Keycloak asks for a patient. |
| `launch/encounter` | EHR only | Standalone is answered `501`. |
| `patient/Patient.rs`, `patient/Observation.rs`, `patient/Condition.rs`, `patient/Encounter.rs` | Yes | SMART v2 syntax. Keycloak refuses wildcard forms such as `patient/*.rs`. |
| `offline_access` | Yes | The refresh token is an offline token. |

### Not enforced

**Scopes are granted and returned, and the FHIR2 API does not enforce them.** A request with a valid token runs as the OpenMRS user the token names, with all of that user's privileges. A token granted `patient/Observation.rs` for one patient can read another patient's records, or resource types it was never granted, wherever the user could.

SMART treats a granted scope as a ceiling, so the server advertises no `permission-*` capability: claiming one would promise a limit that is not kept. Enforcement belongs in FHIR2's resource providers, which offer no supported way for another module to add an interceptor. Until that exists, register only apps the deployment trusts with the privileges of the clinicians who will launch them.
