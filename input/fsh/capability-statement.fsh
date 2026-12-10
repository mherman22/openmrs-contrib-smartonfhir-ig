Instance: openmrs-smart-server
InstanceOf: CapabilityStatement
Usage: #definition
Title: "OpenMRS server with the smartonfhir module"
Description: "What an OpenMRS FHIR2 endpoint protected by the smartonfhir module supports for SMART App Launch 2.2.0 clients."
* url = "https://mherman22.github.io/openmrs-contrib-smartonfhir-ig/CapabilityStatement/openmrs-smart-server"
* name = "OpenMRSSmartServer"
* status = #draft
* experimental = true
* date = "2026-12-10"
* publisher = "OpenMRS SMART on FHIR contributors"
* kind = #requirements
* fhirVersion = #4.0.1
* format[0] = #json
* format[+] = #xml
* implementationGuide = "https://mherman22.github.io/openmrs-contrib-smartonfhir-ig/ImplementationGuide/openmrs.fhir.smart"
* rest[0].mode = #server
* rest[0].documentation = "The FHIR2 module's R4 endpoint, /openmrs/ws/fhir2/R4. Discovery is at /openmrs/ws/fhir2/R4/.well-known/smart-configuration. A bearer token issued by the deployment's Keycloak realm is accepted in place of an OpenMRS session; the request then runs as the OpenMRS user the token names, with that user's privileges. SMART scopes are granted but not enforced: see Known limitations."
* rest[0].security.cors = true
* rest[0].security.service = http://terminology.hl7.org/CodeSystem/restful-security-service#SMART-on-FHIR
* rest[0].security.description = "SMART App Launch 2.2.0: authorization code grant with PKCE S256, EHR and standalone launch, patient launch context, OpenID Connect with fhirUser. The audience parameter must name this FHIR endpoint."
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].documentation = "Requested with patient/Patient.rs. Read and search as the launching user."
* rest[0].resource[0].interaction[0].code = #read
* rest[0].resource[0].interaction[+].code = #search-type
* rest[0].resource[+].type = #Observation
* rest[0].resource[=].documentation = "Requested with patient/Observation.rs."
* rest[0].resource[=].interaction[0].code = #read
* rest[0].resource[=].interaction[+].code = #search-type
* rest[0].resource[+].type = #Condition
* rest[0].resource[=].documentation = "Requested with patient/Condition.rs."
* rest[0].resource[=].interaction[0].code = #read
* rest[0].resource[=].interaction[+].code = #search-type
* rest[0].resource[+].type = #Encounter
* rest[0].resource[=].documentation = "Requested with patient/Encounter.rs. FHIR2 serves both OpenMRS encounters and visits as Encounter; the encounter launch context is a visit."
* rest[0].resource[=].interaction[0].code = #read
* rest[0].resource[=].interaction[+].code = #search-type
