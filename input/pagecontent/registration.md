An app is launchable only if the server has registered it. A launch names an app by uuid and the module looks up where to send it, so the launch endpoint cannot be used to redirect anywhere else.

### In OpenMRS

Apps are rows in the module's table, managed over REST at `/openmrs/ws/rest/v1/smartapp`. A registration takes effect at once, with no restart.

```bash
curl -u admin:Admin123 -X POST https://{host}/openmrs/ws/rest/v1/smartapp \
  -H 'Content-Type: application/json' \
  -d '{"name":"Growth Chart",
       "description":"Plots weight and height against WHO reference curves",
       "launchUrl":"https://growth.example.org/launch",
       "clientId":"growth-chart",
       "launchContext":"patient"}'
```

| Field | Required | Meaning |
|---|---|---|
| `name` | Yes | Shown in the chart's app list. Unique, including among retired apps. |
| `launchUrl` | Yes | An `http` or `https` URL. |
| `launchContext` | No | `patient` (default) or `encounter`. |
| `clientId` | No | Which Keycloak client the app uses. Recorded for people; the launch does not use it. |
| `description` | No | |

A registration that could not be launched is refused with `400` and field errors. Retiring an app removes it from the list, and its launch then answers `404`.

| Privilege | Allows |
|---|---|
| Get SMART Apps | Seeing the list and launching. The chart action is hidden without it. |
| Manage SMART Apps | Registering and retiring apps. |

The module grants neither privilege to any role. On a distribution that runs the emrapi module, such as the reference application, emrapi adds both to *Privilege Level: Full* and *Privilege Level: High* at every start, so every role that inherits *High* can register apps and change where a launch is sent. Removing them from *High* is undone at the next start.

### In Keycloak

Each app also needs a client in the realm: public with PKCE, or confidential with a secret, its redirect URIs and web origins set, the SMART client scopes assigned, and the realm's SMART browser flow bound.
