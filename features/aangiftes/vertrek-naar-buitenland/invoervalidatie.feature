#language: nl

@mutatie-api
Functionaliteit: invoervalidatie van een aangifte van vertrek naar het buitenland

  Als consumer van BRP API gebeurtenissen
  Wil ik een foutmelding krijgen als ik een aangifte van vertrek naar het buitenland doe met ontbrekende of ongeldige gegevens
  Zodat ik weet welk gegeven ik moet verbeteren

  Deze regels gelden alleen voor de mutatie-service (tag @mutatie-api).

  Regel: Bij een aangifte van vertrek naar het buitenland moet het burgerservicenummer van de persoon, de landcode en de datum emigratie worden opgegeven
    De regels 1, 2 en 3 van het buitenlandse adres zijn niet verplicht.

    Scenario: Er is geen burgerservicenummer opgegeven bij een aangifte van vertrek naar het buitenland
      Als een aangifte van vertrek naar het buitenland wordt gedaan zonder het opgeven van een burgerservicenummer
      Dan is de response een problemdetails met status 400 en de melding dat de 'burgerservicenummer' verplicht is

    Scenario: Er is geen landcode opgegeven bij een aangifte van vertrek naar het buitenland
      Als een aangifte van vertrek naar het buitenland wordt gedaan zonder het opgeven van een landcode
      Dan is de response een problemdetails met status 400 en de melding dat de 'landcode' verplicht is

    Scenario: Er is geen datum emigratie opgegeven bij een aangifte van vertrek naar het buitenland
      Als een aangifte van vertrek naar het buitenland wordt gedaan zonder het opgeven van een datum emigratie
      Dan is de response een problemdetails met status 400 en de melding dat de 'datum emigratie' verplicht is

  Regel: Bij een aangifte van vertrek naar het buitenland moet een geldig burgerservicenummer worden opgegeven
    Een geldig burgerservicenummer bestaat uit precies 9 cijfers en er is een persoon geregistreerd in de BRP met dit burgerservicenummer.

    Abstract Scenario: Het opgegeven burgerservicenummer bestaat uit <burgerservicenummer omschrijving>
      Als een aangifte van vertrek naar het buitenland wordt gedaan met burgerservicenummer '<burgerservicenummer>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'burgerservicenummer' ongeldig is

      Voorbeelden:
        | burgerservicenummer omschrijving | burgerservicenummer |
        | minder dan 9 cijfers             | 12345678            |
        | meer dan 9 cijfers               | 1234567890          |
        | niet-numeriek                    | abcdefghi           |

    Scenario: Er is geen persoon geregistreerd in de BRP voor het opgegeven burgerservicenummer
      Als een aangifte van vertrek naar het buitenland wordt gedaan met een burgerservicenummer waarvoor geen persoon is geregistreerd in de BRP
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'persoon' bestaat voor de opgegeven 'burgerservicenummer'

  Regel: Bij een aangifte van vertrek naar het buitenland moet een geldige landcode worden opgegeven
    Een geldige landcode bestaat uit precies 4 cijfers en staat in Tabel 34, Landentabel.

    Abstract Scenario: De opgegeven landcode bestaat uit <landcode omschrijving>
      Als een aangifte van vertrek naar het buitenland wordt gedaan met landcode '<landcode>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'landcode' ongeldig is

      Voorbeelden:
        | landcode omschrijving | landcode |
        | minder dan 4 cijfers  | 500      |
        | meer dan 4 cijfers    | 50033    |
        | niet-numeriek         | abcd     |

    Scenario: De opgegeven landcode staat niet in de Landentabel
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als voor de persoon 'Jan' een aangifte van vertrek naar het buitenland wordt gedaan met een landcode die niet in de Landentabel staat
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'land' bestaat voor de opgegeven 'landcode'

  Regel: Bij een aangifte van vertrek naar het buitenland moet een geldige datum emigratie worden opgegeven
    Een geldige datum emigratie is een bestaande datum in het formaat 'jjjj-mm-dd'.

    Scenario: Een ongeldige datum is opgegeven als datum emigratie
      Als een aangifte van vertrek naar het buitenland wordt gedaan met een datum emigratie in ongeldig formaat
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'datum emigratie' ongeldig is

  Regel: Bij een aangifte van vertrek naar het buitenland mag een regel van het buitenlandse adres niet langer zijn dan het maximum
    Regel 1 is maximaal 40 tekens, regel 2 maximaal 50 tekens en regel 3 maximaal 35 tekens.

    Abstract Scenario: De opgegeven <regel> is langer dan <maximum> tekens
      Als een aangifte van vertrek naar het buitenland wordt gedaan met een <regel> van <aantal> tekens
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven '<regel>' ongeldig is

      Voorbeelden:
        | regel   | maximum | aantal |
        | regel 1 | 40      | 41     |
        | regel 2 | 50      | 51     |
        | regel 3 | 35      | 36     |
