### Server

The [CapabilityStatement](CapabilityStatement-openmrs-smart-server.html) describes the FHIR2 endpoint as SMART clients see it: security service `SMART-on-FHIR`, CORS, and the four resource types the module's scopes name.

### Discovery

The module serves `{iss}/.well-known/smart-configuration`. It answers `503` until the module is configured with an issuer and an audience, rather than advertising endpoints nobody chose. A configured server answers with this shape (from the reference stack, host names local):

```json
{
  "issuer": "http://localhost:8181/realms/openmrs",
  "jwks_uri": "http://localhost:8181/realms/openmrs/protocol/openid-connect/certs",
  "authorization_endpoint": "http://localhost:8181/realms/openmrs/protocol/openid-connect/auth",
  "token_endpoint": "http://localhost:8181/realms/openmrs/protocol/openid-connect/token",
  "revocation_endpoint": "http://localhost:8181/realms/openmrs/protocol/openid-connect/revoke",
  "end_session_endpoint": "http://localhost:8181/realms/openmrs/protocol/openid-connect/logout",
  "token_endpoint_auth_methods_supported": ["client_secret_basic", "private_key_jwt"],
  "grant_types_supported": ["authorization_code", "refresh_token"],
  "response_types_supported": ["code"],
  "code_challenge_methods_supported": ["S256"],
  "scopes_supported": ["openid", "profile", "fhirUser", "launch", "launch/patient", "launch/encounter",
    "patient/Patient.rs", "patient/Observation.rs", "patient/Condition.rs", "patient/Encounter.rs", "offline_access"],
  "capabilities": ["launch-ehr", "launch-standalone", "client-public", "client-confidential-symmetric",
    "context-ehr-patient", "context-standalone-patient", "sso-openid-connect"]
}
```

`introspection_endpoint` and `registration_endpoint` appear only when a deployment configures them. Introspection needs a confidential client, so it is never derived.

### Capabilities

`capabilities` lists only what has been walked end to end in a browser. An app that trusts an advertised capability the server lacks fails in a way that looks like the app's fault.

| Capability | Advertised | Notes |
|---|---|---|
| `launch-ehr` | Yes | From *Launch an app* in the OpenMRS 3 chart. |
| `launch-standalone` | Yes | Keycloak's login, then the OpenMRS patient picker. |
| `client-public` | Yes | PKCE, no secret. |
| `client-confidential-symmetric` | Yes | A Keycloak client with a secret. |
| `context-ehr-patient` | Yes | |
| `context-standalone-patient` | Yes | |
| `sso-openid-connect` | Yes | `openid` and `fhirUser`. |
| `context-ehr-encounter` | No | An EHR launch naming a visit returns it as `encounter`, but no environment exercises it yet. |
| `context-standalone-encounter` | No | Refused with `501`: choosing a visit needs a screen OpenMRS 3 does not have. |
| `permission-v2`, `permission-patient`, `permission-user` | No | Scopes are not enforced. See [Scopes](scopes.html). |
| `permission-offline` | No | `offline_access` is granted and returns an offline refresh token, but the capability is not advertised yet. |
| `client-confidential-asymmetric` | No | Keycloak accepts `private_key_jwt` at its token endpoint, but this has not been tested with an app. |
| Backend services (`client_credentials`) | No | Not implemented. |
