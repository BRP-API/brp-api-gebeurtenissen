# Run in Docker

De container images voor BRP API Gebeurtenissen zijn gepubliceerd in de Github Container Registry (`ghcr.io`).
Een aantal images is private. Om die te kunnen pullen, moet je ingelogd zijn bij GHCR.

## Stappen om keten BRP API Gebeurtenissen in Docker te draaien

### Inloggen bij GHCR
Log eenmalig in bij GHCR, zie [Inloggen bij GHCR](https://github.com/BRP-API/brp-shared/blob/main/docs/ghcr-inloggen.md).

### Container images pullen en starten
```bash
sh scripts/containers-start.sh
```

### Testpersoon toevoegen
```bash
sh scripts/add-testdata.sh
```

###
Voer de HTTP requests in `../http/http-client.http` uit met het `dev` environment.

### Stop containers db, axon en keycloak
```bash
sh scripts/containers-stop.sh
```
