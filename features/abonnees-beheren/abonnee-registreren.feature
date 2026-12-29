# language: nl
Functionaliteit: Registreer een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik binnengemeentelijke taakapplicaties kunnen registreren als abonnee
zodat de taakapplicatie zelfstandig abonnementen kan beheren en gebeurtenissen op de eigen abonnementen kan opvragen

  Regel: Een afnemer kan een abonnee registreren

    Scenario: Een afnemer registreert een abonnee met een geldige abonneenaam
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan is de response '201 Created'

  Regel: Een 'AbonneeGeregistreerd' gebeurtenis wordt gepubliceerd wanneer een abonnee succesvol is geregistreerd

    @wip
    Scenario: Een afnemer registreert een abonnee met een geldige abonneenaam
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan is een 'AbonneeGeregistreerd' gebeurtenis gepubliceerd met abonneeNaam 'jz' voor afnemer 'Gemeente Amsterdam'

  Regel: Opgeven van een abonneeNaam is verplicht

    Scenario: Afnemer probeert een abonnee te registreren zonder een naam op te geven
      Als de afnemer 'Gemeente Amsterdam' een abonnee registreert zonder een naam voor de abonnee op te geven
      Dan is de response een problemdetails met status 400 en de melding dat de 'abonneenaam' verplicht is

  Regel: Een geldige abonneenaam voldoet aan de volgende criteria:
  - bevat alleen kleine letters (a-z), cijfers (0-9) en koppeltekens (-)
  - bevat geen dubbele koppeltekens achter elkaar (--)
  - bevat minimaal 2 en maximaal 64 tekens
  - begint en eindigt niet met een koppelteken (-)

    Abstract Scenario: De <titel>
      Als de afnemer 'Gemeente Amsterdam' de abonnee '<abonneeNaam>' registreert
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'abonneenaam' ongeldig is

      Voorbeelden:
        | titel                                           | abonneeNaam                                                       |
        | abonneenaam is te kort                          | a                                                                 |
        | abonneenaam is te lang (65 tekens)              | abcdefghijklmnopqrstuvwxyz-abcdefghijklmnopqrstuvwxyz-abcdefghijk |
        | abonneenaam bevat hoofdletters                  | JZ                                                                |
        | abonneenaam bevat een koppelteken aan het begin | -jz                                                               |
        | abonneenaam bevat een koppelteken aan het einde | jz-                                                               |
        | abonneenaam bevat dubbele koppeltekens          | j--z                                                              |
        | abonneenaam bevat een ongeldig teken            | j_z                                                               |
        | abonneenaam is leeg                             |                                                                   |
        | abonneenaam bevat ongeldige tekens              | <script>alert("hello world");</script>                            |

    Scenario: De abonneenaam is null
      Als de afnemer 'Gemeente Amsterdam' een abonnee registreert met null als naam
      Dan is de response een problemdetails met status 400 en de melding dat de 'abonneenaam' verplicht is

    Scenario: De groepnaam is niet opgegeven
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een groep toevoegt zonder een naam voor de groep op te geven
      Dan is de response een problemdetails met status 400 en de melding dat de 'groepnaam' verplicht is

  Regel: De abonneenaam is uniek binnen de context van een afnemer

    Scenario: De abonneeNaam bestaat al bij de afnemer
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan is de response een problemdetails met status 409 en de melding dat er al een 'abonnee' bestaat met de opgegeven 'abonneenaam'

    @wip
    Scenario: De opgegeven abonneenaam is al geregistreerd als abonnee door een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan is een 'AbonneeGeregistreerd' gebeurtenis gepubliceerd met abonneeNaam 'jz' voor afnemer 'Gemeente Amsterdam'
