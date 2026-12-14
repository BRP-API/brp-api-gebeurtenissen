#language: nl

@mutatie-api
Functionaliteit: invoervalidatie van een aangifte van overlijden

  Als consumer van BRP API gebeurtenissen
  Wil ik een foutmelding krijgen als ik een aangifte van overlijden doe met ontbrekende of ongeldige gegevens
  Zodat ik weet welk gegeven ik moet verbeteren

  Deze regels gelden alleen voor de mutatie-service (tag @mutatie-api).

  Regel: Bij een aangifte van overlijden moet het burgerservicenummer van de persoon en de datum overlijden worden opgegeven
    De plaats en de landcode zijn niet verplicht.

    Scenario: Er is geen burgerservicenummer opgegeven bij een aangifte van overlijden
      Als een aangifte van overlijden wordt gedaan zonder het opgeven van een burgerservicenummer
      Dan is de response een problemdetails met status 400 en de melding dat de 'burgerservicenummer' verplicht is

    Scenario: Er is geen datum overlijden opgegeven bij een aangifte van overlijden
      Als een aangifte van overlijden wordt gedaan zonder het opgeven van een datum overlijden
      Dan is de response een problemdetails met status 400 en de melding dat de 'datum overlijden' verplicht is

  Regel: Bij een aangifte van overlijden moet een geldig burgerservicenummer worden opgegeven
    Een geldig burgerservicenummer bestaat uit precies 9 cijfers en er is een persoon geregistreerd in de BRP met dit burgerservicenummer.

    Abstract Scenario: Het opgegeven burgerservicenummer bestaat uit <burgerservicenummer omschrijving>
      Als een aangifte van overlijden wordt gedaan met burgerservicenummer '<burgerservicenummer>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'burgerservicenummer' ongeldig is

      Voorbeelden:
        | burgerservicenummer omschrijving | burgerservicenummer |
        | minder dan 9 cijfers             | 12345678            |
        | meer dan 9 cijfers               | 1234567890          |
        | niet-numeriek                    | abcdefghi           |

    Scenario: Er is geen persoon geregistreerd in de BRP voor het opgegeven burgerservicenummer
      Als een aangifte van overlijden wordt gedaan met een burgerservicenummer waarvoor geen persoon is geregistreerd in de BRP
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'persoon' bestaat voor de opgegeven 'burgerservicenummer'

  Regel: Bij een aangifte van overlijden moet een geldige datum overlijden worden opgegeven
    Een geldige datum overlijden is een bestaande datum in het formaat 'jjjj-mm-dd', gelijk aan vandaag of in het verleden.

    Scenario: Een ongeldige datum is opgegeven als datum overlijden
      Als een aangifte van overlijden wordt gedaan met een datum overlijden in ongeldig formaat
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'datum overlijden' ongeldig is

    Scenario: De opgegeven datum overlijden ligt in de toekomst
      Als een aangifte van overlijden wordt gedaan met een datum overlijden die in de toekomst ligt
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'datum overlijden' in de toekomst ligt

  Regel: Bij een aangifte van overlijden in het buitenland moet een geldige landcode worden opgegeven
    Als een landcode is opgegeven, is het overlijden in het buitenland. Een geldige landcode bestaat uit precies 4 cijfers en staat in Tabel 34, Landentabel.

    Abstract Scenario: De opgegeven landcode bestaat uit <landcode omschrijving>
      Als een aangifte van overlijden wordt gedaan met landcode '<landcode>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'landcode' ongeldig is

      Voorbeelden:
        | landcode omschrijving | landcode |
        | minder dan 4 cijfers  | 500      |
        | meer dan 4 cijfers    | 50033    |
        | niet-numeriek         | abcd     |

    Scenario: De opgegeven landcode staat niet in de Landentabel
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als voor de persoon 'Jan' een aangifte van overlijden wordt gedaan met een landcode die niet in de Landentabel staat
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'land' bestaat voor de opgegeven 'landcode'

  Regel: Bij een aangifte van overlijden in Nederland moet een opgegeven plaats een gemeente zijn
    Als geen landcode is opgegeven, is het overlijden in Nederland. Een opgegeven plaats moet dan een gemeentecode zijn die in Tabel 33, Gemeentetabel staat.
    Bij een overlijden in het buitenland wordt de plaats niet gecontroleerd.

    Abstract Scenario: De opgegeven plaats is <plaats omschrijving>
      Als een aangifte van overlijden in Nederland wordt gedaan met plaats '<plaats>'
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'gemeente' bestaat voor de opgegeven 'plaats'

      Voorbeelden:
        | plaats omschrijving                                 | plaats   |
        | een gemeentecode die niet in de Gemeentetabel staat | 9999     |
        | een plaatsnaam                                      | Lausanne |
