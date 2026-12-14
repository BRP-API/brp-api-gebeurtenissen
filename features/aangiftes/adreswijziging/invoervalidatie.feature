#language: nl

@mutatie-api
Functionaliteit: invoervalidatie van een aangifte van adreswijziging

  Als consumer van BRP API gebeurtenissen
  Wil ik een foutmelding krijgen als ik een aangifte van adreswijziging doe met ontbrekende of ongeldige gegevens
  Zodat ik weet welk gegeven ik moet verbeteren

  Deze regels gelden alleen voor de mutatie-service (tag @mutatie-api).

  Regel: Bij een aangifte van adreswijziging moet het burgerservicenummer van de persoon, de adresseerbaar object identificatie van het nieuwe adres en de verhuisdatum worden opgegeven

    Scenario: Er is geen burgerservicenummer opgegeven bij een aangifte van adreswijziging
      Als een aangifte van adreswijziging wordt gedaan zonder het opgeven van een burgerservicenummer
      Dan is de response een problemdetails met status 400 en de melding dat de 'burgerservicenummer' verplicht is

    Scenario: Er is geen adresseerbaar object identificatie opgegeven bij een aangifte van adreswijziging
      Als een aangifte van adreswijziging wordt gedaan zonder het opgeven van een adresseerbaar object identificatie
      Dan is de response een problemdetails met status 400 en de melding dat de 'adresseerbaar object identificatie' verplicht is

    Scenario: Er is geen verhuisdatum opgegeven bij een aangifte van adreswijziging
      Als een aangifte van adreswijziging wordt gedaan zonder het opgeven van een verhuisdatum
      Dan is de response een problemdetails met status 400 en de melding dat de 'verhuisdatum' verplicht is

  Regel: Bij een aangifte van adreswijziging moet een geldig burgerservicenummer worden opgegeven
    Een geldig burgerservicenummer bestaat uit precies 9 cijfers en er is een persoon geregistreerd in de BRP met dit burgerservicenummer.

    Abstract Scenario: Het opgegeven burgerservicenummer bestaat uit <burgerservicenummer omschrijving>
      Als een aangifte van adreswijziging wordt gedaan met burgerservicenummer '<burgerservicenummer>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'burgerservicenummer' ongeldig is

      Voorbeelden:
        | burgerservicenummer omschrijving | burgerservicenummer |
        | minder dan 9 cijfers             | 12345678            |
        | meer dan 9 cijfers               | 1234567890          |
        | niet-numeriek                    | abcdefghi           |

    Scenario: Er is geen persoon geregistreerd in de BRP voor het opgegeven burgerservicenummer
      Als een aangifte van adreswijziging wordt gedaan met een burgerservicenummer waarvoor geen persoon is geregistreerd in de BRP
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'persoon' bestaat voor de opgegeven 'burgerservicenummer'

  Regel: Bij een aangifte van adreswijziging moet een geldige adresseerbaar object identificatie worden opgegeven
    Een geldige adresseerbaar object identificatie bestaat uit precies 16 cijfers en er is een adres geregistreerd in de BRP voor deze identificatie.

    Abstract Scenario: De opgegeven adresseerbaar object identificatie bestaat uit <adresseerbaar object identificatie omschrijving>
      Als een aangifte van adreswijziging wordt gedaan met adresseerbaar object identificatie '<adresseerbaar object identificatie>'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'adresseerbaar object identificatie' ongeldig is

      Voorbeelden:
        | adresseerbaar object identificatie omschrijving | adresseerbaar object identificatie |
        | minder dan 16 cijfers                           | 123456789012345                    |
        | meer dan 16 cijfers                             | 12345678901234567                  |
        | niet-numeriek                                   | abcdefghijklmnop                   |

    Scenario: Er is geen adres geregistreerd in de BRP voor de opgegeven adresseerbaar object identificatie
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 op het woonadres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als voor de persoon 'Jan' een aangifte van adreswijziging wordt gedaan met adresseerbaar object identificatie '1234567890123456'
      Dan is de response een problemdetails met status 400 en de melding dat er geen 'adres' bestaat voor de opgegeven 'adresseerbaar object identificatie'

  Regel: Bij een aangifte van adreswijziging moet een geldige verhuisdatum worden opgegeven
    Een geldige verhuisdatum is een bestaande datum in het formaat 'jjjj-mm-dd'.

    Scenario: Een ongeldige datum is opgegeven als verhuisdatum
      Als een aangifte van adreswijziging wordt gedaan met een verhuisdatum in ongeldig formaat
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'verhuisdatum' ongeldig is

  Regel: Bij een aangifte van adreswijziging moet, als de functie van het nieuwe adres wordt opgegeven, een geldige functie adres worden opgegeven
    Een geldige functie adres is 'W' (woonadres) of 'B' (briefadres).

    Scenario: Een ongeldige functie adres is opgegeven
      Als een aangifte van adreswijziging wordt gedaan met functie adres 'X'
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'functie adres' ongeldig is
