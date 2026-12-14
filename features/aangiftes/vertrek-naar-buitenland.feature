# language: nl
@mutatie-api @classificatie-api
Functionaliteit: verhuisd naar buitenland gebeurtenis

  Regel: Bij een aangifte van vertrek naar buitenland, wordt een 'verhuisd naar buitenland' gebeurtenis gepubliceerd

    @vertrek-naar-buitenland-01
    Scenario: Aangifte van vertrek naar buitenland
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van vertrek naar het buitenland van 'Jan' vanaf 1-9-2026 wordt gedaan met de volgende gegevens
      | regel 1               | regel 2  | regel 3 | land        |
      | Chemin de Calvaire 19 | Lausanne | Vaud    | Zwitserland |
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | regel 1               | regel 2  | regel 3 | land        |
      | Chemin de Calvaire 19 | Lausanne | Vaud    | Zwitserland |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'emigratie' opgeschort in de BRP
      En is een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een aangifte van vertrek naar buitenland maar het woonadres is nog niet definitief, wordt een 'verhuisd naar buitenland' gebeurtenis gepubliceerd

    @vertrek-naar-buitenland-02
    Scenario: Aangifte van vertrek naar buitenland en alleen het land is bekend
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van vertrek naar het buitenland van 'Jan' vanaf 1-9-2026 wordt gedaan met de volgende gegevens
      | land        |
      | Zwitserland |
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | land        |
      | Zwitserland |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'emigratie' opgeschort in de BRP
      En is een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' gepubliceerd

    @vertrek-naar-buitenland-03
    Scenario: Aangifte van vertrek naar buitenland en alleen het land en plaats zijn bekend
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van vertrek naar het buitenland van 'Jan' vanaf 1-9-2026 wordt gedaan met de volgende gegevens
      | regel 2  | land        |
      | Lausanne | Zwitserland |
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | regel 2  | land        |
      | Lausanne | Zwitserland |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'emigratie' opgeschort in de BRP
      En is een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een aangifte van vertrek naar een Caribisch deel van het Koninkrijk, wordt een 'verhuisd naar buitenland' gebeurtenis gepubliceerd

    @vertrek-naar-buitenland-04
    Scenario: Aangifte van vertrek naar een eiland dat onderdeel is van het Caribisch deel van het Koninkrijk
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van vertrek naar het buitenland van 'Jan' vanaf 1-9-2026 wordt gedaan met de volgende gegevens
      | regel 1        | regel 2    | land    |
      | Kaya Grandi 12 | Kralendijk | Bonaire |
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | regel 1        | regel 2    | land    |
      | Kaya Grandi 12 | Kralendijk | Bonaire |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'emigratie' opgeschort in de BRP
      En is een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een 'verhuisd naar buitenland' gebeurtenis worden het A-nummer van de persoon en de datum aanvang adres buitenland meegeleverd

    @vertrek-naar-buitenland-07
    Scenario: De gebeurtenis bevat de datum aanvang adres buitenland
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de aangifte van vertrek naar het buitenland van 'Jan' vanaf 1-9-2026 wordt gedaan met de volgende gegevens
      | regel 1               | regel 2  | regel 3 | land        |
      | Chemin de Calvaire 19 | Lausanne | Vaud    | Zwitserland |
      Dan is een 'verhuisd naar buitenland' gebeurtenis gepubliceerd met de volgende gegevens
      | a-nummer | datum aanvang adres buitenland |
      | Jan      | 1-9-2026                       |

  Regel: Bij het ambtshalve uitschrijven van een persoon, wordt GEEN gebeurtenis gepubliceerd
    Een persoon wordt ambtshalve uitgeschreven omdat de verblijfplaats van de persoon niet bekend is.
    In dit geval is de landcode van de actuele verblijfplaats gelijk aan de standaardwaarde 0000 (Onbekend).

    @skip-verify @vertrek-naar-buitenland-05
    Scenario: Ambtshalve uitschrijven
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de persoon 'Jan' vanaf 1-9-2026 ambtshalve wordt uitgeschreven
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | land     |
      | Onbekend |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'emigratie' opgeschort in de BRP
      En is er geen gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij het uitschrijven van een persoon na een Ministerieel Besluit, wordt GEEN gebeurtenis gepubliceerd
    Een Ministerieel Besluit is een melding van de Minister van Buitenlandse Zaken dat een persoon niet langer als ingezetene ingeschreven mag zijn.
    In dit geval is de persoon opgeschort met reden Ministerieel besluit (M).

    @skip-verify @vertrek-naar-buitenland-06
    Scenario: Uitschrijven na Ministerieel Besluit
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als de persoon 'Jan' vanaf 1-9-2026 na een Ministerieel Besluit wordt uitgeschreven
      Dan is een buitenlands adres met de volgende gegevens vanaf 1-9-2026 geregistreerd in de BRP als de actuele verblijfplaats van de persoon 'Jan'
      | land     |
      | Onbekend |
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is de persoon 'Jan' vanaf 1-9-2026 met reden 'ministerieel besluit' opgeschort in de BRP
      En is er geen gebeurtenis voor 'Jan' gepubliceerd
