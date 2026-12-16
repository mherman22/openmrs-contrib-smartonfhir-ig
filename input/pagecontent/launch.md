Both launches end with the same token response; they differ in how the user and the patient are established.

### EHR launch

The clinician is signed in to OpenMRS 3, opens a patient's chart and chooses **Launch an app** from the Actions menu. The list shows the apps registered on the server (see [Registering an app](registration.html)). No second login appears, because OpenMRS vouches for the clinician it has already authenticated.

| Step | Request | What happens |
|---|---|---|
| 1 | `GET /openmrs/ms/smartEhrLaunchServlet?appId={uuid}&patientId={uuid}` | The module looks the app up in its registry, never taking a URL from the request, stores the patient behind a single-use launch handle, and answers `302` to the app's launch URL. |
| 2 | `GET {launch URL}?iss={FHIR endpoint}&launch={handle}` | The app reads the discovery document. |
| 3 | `GET {authorization_endpoint}?...&launch={handle}&aud={FHIR endpoint}&code_challenge=...` | Keycloak validates `aud`, then asks OpenMRS to confirm the launch. |
| 4 | `GET /openmrs/smartonfhir/smartAccessConfirmation?token=...&launch={handle}` | The module resolves the handle and signs a token naming the signed-in clinician and the patient. |
| 5 | `GET {Keycloak}/login-actions/authenticate?...&app_token=...` | Keycloak verifies that token with the shared launch secret, signs the clinician in, and records the context. |
| 6 | `GET {redirect_uri}?code=...&state=...` | The app exchanges the code at the token endpoint. |

The module answers `404` for an unknown or retired app, `400` without an `appId` or without the patient or visit the app's context needs, `403` when the clinician may not read that patient or visit, and `401` without an OpenMRS session. The frontend opens the app in a dialog over the chart or in place of it (`launchMode`, `iframe` or `redirect`).

### Standalone launch

The user opens the app first. It sends them to Keycloak with `launch/patient` and no launch handle.

1. Keycloak shows its login form. The OpenMRS user store checks the username and password. If the browser already holds a Keycloak session, this step and the patient picker are skipped and the app receives the previous launch's context; see [Launch context](context.html#fresh-context-per-launch).
2. The launch needs a patient, so Keycloak sends the browser to `/openmrs/ms/smartPatientSelection`, which opens the OpenMRS 3 picker at `/openmrs/spa/smart/select-patient`.
3. The user searches and chooses a patient. `/openmrs/ms/smartLaunchOptionSelected` signs the choice and returns the browser to Keycloak's action-token URL.
4. Keycloak resumes the same login and redirects to the app with a code.

A standalone launch asking for `launch/encounter` is answered `501`.

The picker runs inside an OpenMRS session the module opens for it, and the next step ends that session. A user who abandons the picker by closing the tab leaves that OpenMRS session open in the browser until it times out.

### Ending a session

`end_session_endpoint` is advertised. Ending the OpenMRS session alone leaves Keycloak's session in place, and the next launch in that browser is granted silently as whoever launched last. A standalone launch also receives the previous launch's patient.
