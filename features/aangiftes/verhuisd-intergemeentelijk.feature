#language: nl

@mutatie-api @classificatie-api
Functionaliteit: verhuisd intergemeentelijk gebeurtenis

  Als BRP-API team en classificatie-service team
  Wil ik weten welke adreswijzigingen moeten leiden tot het publiceren van een verhuisd intergemeentelijk gebeurtenis

  Regel: Bij een aangifte van adreswijziging naar een adres in een andere gemeente dan waar de persoon nu verblijft, wordt een 'verhuisd intergemeentelijk' gebeurtenis gepubliceerd, ongeacht de functie (woonadres of briefadres) van het oude en het nieuwe adres

    @adreswijziging-01
    Scenario: Aangifte van adreswijziging naar een woonadres in een andere gemeente
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Stadserf 1' in gemeente 'Roosendaal' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van adreswijziging van 'Jan' vanaf 10-2-2026 naar het woonadres 'Stadserf 1' wordt gedaan
      Dan is het adres 'Stadserf 1' vanaf 10-2-2026 geregistreerd in de BRP als de actuele woonadres van de persoon 'Jan'
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd

    @adreswijziging-02
    Scenario: Aangifte van adreswijziging naar een briefadres in een andere gemeente
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Stadserf 1' in gemeente 'Roosendaal' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van adreswijziging van 'Jan' vanaf 10-2-2026 naar het briefadres 'Stadserf 1' wordt gedaan
      Dan is het adres 'Stadserf 1' vanaf 10-2-2026 geregistreerd in de BRP als de actuele briefadres van de persoon 'Jan'
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een 'verhuisd intergemeentelijk' gebeurtenis worden het A-nummer van de persoon, de datum aanvang adreshouding en het nieuwe adres (de adresseerbaar object identificatie) meegeleverd

    @adreswijziging-04
    Scenario: De gebeurtenis bevat de datum aanvang adreshouding en het nieuwe adres
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Stadserf 1' in gemeente 'Roosendaal' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van adreswijziging van 'Jan' vanaf 10-2-2026 naar het woonadres 'Stadserf 1' wordt gedaan
      Dan is een 'verhuisd intergemeentelijk' gebeurtenis gepubliceerd met de volgende gegevens
      | a-nummer | datum aanvang adreshouding | adres      |
      | Jan      | 10-2-2026                  | Stadserf 1 |

  Regel: Bij een aangifte van adreswijziging naar een adres in dezelfde gemeente als waar de persoon nu verblijft, wordt nog geen gebeurtenis gepubliceerd, ongeacht de functie (woonadres of briefadres) van het oude en het nieuwe adres
    Er is nog geen gebeurtenistype voor een verhuizing binnen dezelfde gemeente.

    @adreswijziging-03
    Scenario: Aangifte van adreswijziging naar een woonadres in dezelfde gemeente
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Beursstraat 44' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van adreswijziging van 'Jan' vanaf 10-2-2026 naar het woonadres 'Beursstraat 44' wordt gedaan
      Dan is het adres 'Beursstraat 44' vanaf 10-2-2026 geregistreerd in de BRP als de actuele woonadres van de persoon 'Jan'
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is er geen gebeurtenis voor 'Jan' gepubliceerd
