# Getting Started

### Inloggen bij GitHub Container Registry (ghcr.io)

Een deel van de container images is private. Log daarom eerst eenmalig in bij GHCR, zie [Inloggen bij GHCR](https://github.com/BRP-API/brp-shared/blob/main/docs/ghcr-inloggen.md).

### Starten containers

Voer de volgende statement uit:
```
sh scripts/containers-start.sh
```

### Open Axon Server Dashboard

Navigeer in browser naar url `http://localhost:8024`

Open de **EVENT STORE Search** scherm en selecteer de **Live Updates** checkbox

### Publiceren van gebeurtenissen met behulp van de Gebeurtenissen Publiceren service

Gebruik hiervoor de **/personen/gebeurtenissen** endpoint.

voorbeeld van een `verhuisd.intergemeentelijk gebeurtenis publiceren` request

```
POST http://localhost:8080/personen/gebeurtenissen
Content-Type: application/json

{
  "type": "nl.brp.verhuisd.intergemeentelijk",
  "data": {
    "c01": {
      "e0110": "1234567890"
    },
    "c08": {
      "e1030": "20230101",
      "e1180": "0000123456789012"
    }
  }
}
```

voorbeeld van een `verhuisd.intergemeentelijk gebeurtenis met metadata publiceren` request

```
POST http://localhost:8080/personen/gebeurtenissen
Content-Type: application/json

{
  "type": "nl.brp.verhuisd.intergemeentelijk",
  "metadata": [
    { "naam": "test1", "waarde": "waarde1" },
    { "naam": "test2", "waarde": "waarde2" }
  ],
  "data": {
    "c01": {
       "e0110": "1234567891"
    },
    "c08": {
      "e1030": "00000000",
      "e1180": "0000123456789012"
    }
  }
}
```

### Bevragen van oudste ongelezen gebeurtenissen met behulp van Gebeurtenissen Bevragen service

Stuur hiervoor een GET request naar de **/personen/gebeurtenissen** endpoint

voorbeeld request

```
GET http://localhost:8082/personen/gebeurtenissen
```

voorbeeld response

```
{
  "type": "nl.brp.verhuisd.intergemeentelijk",
  "id": "f16c227e-fd85-41fd-9d0f-a90b9874e51e",
  "source": "brp",
  "specversion": "1.0.2",
  "data": {
    "burgerservicenummer": "1234567890",
    "verblijfplaats": {
      "adresseerbaarObjectIdentificatie": "0000123456789012",
      "datumVan": {
        "type": "JaarDatum",
        "langFormaat": "2024",
        "jaar": 2024
      }
    }
  }
}
```

### Stoppen containers

Voer de volgende statement uit:
```
sh scripts/containers-stop.sh
```