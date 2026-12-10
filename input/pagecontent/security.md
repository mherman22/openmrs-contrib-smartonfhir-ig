| Between | Mechanism |
|---|---|
| App and Keycloak | Authorization code with PKCE `S256`. `aud` is required and must name the FHIR endpoint; it is checked before anyone is asked to sign in. |
| OpenMRS and Keycloak during a launch | HMAC-signed tokens with a shared secret (`smart.launch.secret` in OpenMRS, the realm's authenticator config in Keycloak). |
| App and FHIR2 | Bearer JWT, verified by the module against Keycloak's published keys: signature, `iss`, `aud`, `exp` and `nbf` within the configured clock skew. A rejected token gets `401` with `WWW-Authenticate: Bearer error="invalid_token"`. |
| Keycloak and OpenMRS users | User federation: OpenMRS remains the only store of users and passwords. |

**The launch secret is the sensitive part.** Anything that can sign with it can sign any user in without a password, because that is what an EHR launch does. It has no default; a missing secret refuses every launch. Keep it in the environment, not in files under version control.

**The audience binds a token to one server.** A token minted for another FHIR server on the same realm is refused.

**CORS**: the FHIR2 endpoint answers browser apps, including on `401`, so an app can read why a request failed.
