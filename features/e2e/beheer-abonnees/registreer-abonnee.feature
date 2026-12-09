# language: nl
Functionaliteit: Registreer een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik binnengemeentelijke taakapplicaties kunnen registreren als abonnee
zodat de taakapplicatie zelfstandig abonnementen kan beheren en gebeurtenissen op de eigen abonnementen kan opvragen

  Regel: Een afnemer kan een abonnee registreren

    Scenario: Een afnemer registreert een abonnee met een geldige abonneenaam
      Als de abonnee 'jz' door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een AbonneeGeregistreerd response

  Regel: Een 'AbonneeGeregistreerd' gebeurtenis wordt gepubliceerd wanneer een abonnee succesvol is geregistreerd

    Scenario: Een afnemer registreert een abonnee met een geldige abonneenaam
      Als de abonnee 'jz' door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is een 'AbonneeGeregistreerd' gebeurtenis gepubliceerd met abonneeNaam 'jz' voor afnemer 'Gemeente Amsterdam'

  Regel: De abonneenaam moet worden opgegeven bij het registreren van een abonnee

    Scenario: Er is geen abonneenaam opgegeven bij het registreren van een abonnee
      Als een abonnee zonder het opgeven van abonneenaam door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een problemdetails met status 400 en de melding dat de 'abonneenaam' verplicht is

    Scenario: De abonneenaam is opgegeven zonder waarde
      Als een abonnee met een abonneenaam zonder waarde door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een problemdetails met status 400 en de melding dat de 'abonneenaam' verplicht is

  Regel: Een geldige abonneenaam voldoet aan de volgende criteria:
  - bevat alleen kleine letters (a-z), cijfers (0-9) en koppeltekens (-)
  - bevat geen dubbele koppeltekens achter elkaar (--)
  - bevat minimaal 2 en maximaal 64 tekens
  - begint en eindigt niet met een koppelteken (-)

    Abstract Scenario: De opgegeven abonneenaam <abonneenaam omschrijving>
      Als de abonnee '<abonneenaam>' door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'abonneenaam' ongeldig is

      Voorbeelden:
        | abonneenaam omschrijving            | abonneenaam                                                       |
        | is te kort                          | a                                                                 |
        | is te lang (65 tekens)              | abcdefghijklmnopqrstuvwxyz-abcdefghijklmnopqrstuvwxyz-abcdefghijk |
        | bevat hoofdletters                  | JZ                                                                |
        | bevat een koppelteken aan het begin | -jz                                                               |
        | bevat een koppelteken aan het einde | jz-                                                               |
        | bevat dubbele koppeltekens          | j--z                                                              |
        | bevat een ongeldig teken            | j_z                                                               |
        | bestaat uit nul tekens              |                                                                   |
        | bevat ongeldige tekens              | <script>alert("hello world");</script>                            |

  Regel: De abonneenaam is uniek binnen de context van een afnemer

    Scenario: De abonneenaam is al geregistreerd door dezelfde afnemer
      Gegeven de abonnee 'jz' is door afnemer 'Gemeente Amsterdam' geregistreerd
      Als de abonnee 'jz' door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een problemdetails met status 409 en de melding dat er al een 'abonnee' bestaat met de opgegeven 'abonneenaam'

    Scenario: De abonneenaam is al geregistreerd door een andere afnemer
      Gegeven de abonnee 'jz' is door afnemer 'Gemeente Rotterdam' geregistreerd
      Als de abonnee 'jz' door afnemer 'Gemeente Amsterdam' wordt geregistreerd
      Dan is de response een AbonneeGeregistreerd response
