#language: nl

@mutatie-api @classificatie-api
Functionaliteit: overleden gebeurtenis

  Als BRP-API team en classificatie-service team
  Wil ik weten welke aangiftes van overlijden moeten leiden tot het publiceren van een overleden gebeurtenis

  Open vraag (te bespreken met het team): wat gebeurt er bij een aangifte van overlijden van een persoon die al
  is opgeschort, bijvoorbeeld omdat de persoon is geëmigreerd of al is overleden?

  Regel: Bij een aangifte van overlijden in Nederland wordt een 'overleden' gebeurtenis gepubliceerd

    @overlijden-01
    Scenario: Aangifte van overlijden in Nederland
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van overlijden van 'Jan' op 1-12-2026 in gemeente 'Hengelo' wordt gedaan
      Dan is de persoon 'Jan' vanaf 1-12-2026 met reden 'overlijden' opgeschort in de BRP
      En is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een aangifte van overlijden in het buitenland wordt ook een 'overleden' gebeurtenis gepubliceerd
    Het overlijden is in het buitenland als bij de aangifte een land is opgegeven.
    Deze regel moet nog worden besproken door het BRP-API team en het classificatie-service team.

    @overlijden-02
    Scenario: Aangifte van overlijden in het buitenland
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van overlijden van 'Jan' op 1-12-2026 in plaats 'Lausanne' in land 'Zwitserland' wordt gedaan
      Dan is de persoon 'Jan' vanaf 1-12-2026 met reden 'overlijden' opgeschort in de BRP
      En is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een 'overleden' gebeurtenis worden het A-nummer van de persoon en de datum overlijden meegeleverd

    @overlijden-03
    Scenario: De gebeurtenis bevat de datum overlijden
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van overlijden van 'Jan' op 1-12-2026 in gemeente 'Hengelo' wordt gedaan
      Dan is een 'overleden' gebeurtenis gepubliceerd met de volgende gegevens
      | a-nummer | datum overlijden |
      | Jan      | 1-12-2026        |
