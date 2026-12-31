# language: nl
Functionaliteit: Voeg een groep toe aan een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik voor elke taak van een abonnee een groep kunnen toevoegen
zodat ik per taak kan beheren welke gebeurtenistypes de abonnee ontvangt, en de abonnee alleen de gebeurtenissen ontvangt die nodig zijn om de taak uit te voeren

  Regel: Een afnemer kan een groep toevoegen aan een geregistreerde abonnee

    Scenario: Een afnemer voegt een groep toe aan een geregistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response '201 Created'

  Regel: Een 'GroepToegevoegd' gebeurtenis wordt gepubliceerd wanneer een groep succesvol is toegevoegd

    @wip
    Scenario: Een afnemer voegt een groep toe aan een geregistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is een 'GroepToegevoegd' gebeurtenis gepubliceerd voor de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Opgeven van een groepnaam is verplicht

    Scenario: Een afnemer voegt een groep toe zonder een naam op te geven
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een groep toevoegt zonder een naam voor de groep op te geven
      Dan is de response een problemdetails met status 400 en de melding dat de 'groepnaam' verplicht is

    Scenario: De groepnaam is null
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een groep toevoegt met null als naam
      Dan is de response een problemdetails met status 400 en de melding dat de 'groepnaam' verplicht is

  Regel: Een geldige groepnaam voldoet aan de volgende criteria:
  - bevat alleen kleine letters (a-z), cijfers (0-9) en koppeltekens (-)
  - bevat geen dubbele koppeltekens achter elkaar (--)
  - bevat minimaal 2 en maximaal 64 tekens
  - begint en eindigt niet met een koppelteken (-)

    Abstract Scenario: De <titel>
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep '<groepnaam>' toevoegt
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'groepnaam' ongeldig is

      Voorbeelden:
        | titel                                         | groepnaam                                                         |
        | groepnaam is te kort                          | a                                                                 |
        | groepnaam is te lang (65 tekens)              | abcdefghijklmnopqrstuvwxyz-abcdefghijklmnopqrstuvwxyz-abcdefghijk |
        | groepnaam bevat hoofdletters                  | CLIENT                                                            |
        | groepnaam bevat een koppelteken aan het begin | -client                                                           |
        | groepnaam bevat een koppelteken aan het einde | client-                                                           |
        | groepnaam bevat dubbele koppeltekens          | cli--ent                                                          |
        | groepnaam bevat een ongeldig teken            | cli_ent                                                           |
        | groepnaam is leeg                             |                                                                   |
        | groepnaam bevat ongeldige tekens              | <script>alert("hello world");</script>                            |

  Regel: De groepnaam is uniek binnen de context van een abonnee

    Scenario: De abonnee heeft al een groep met de opgegeven groepnaam
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response een problemdetails met status 409 en de melding dat er al een 'groep' bestaat met de opgegeven 'groepnaam'

    Scenario: Een andere abonnee van de afnemer heeft al een groep met de opgegeven groepnaam
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response '201 Created'

    Scenario: Een abonnee met dezelfde abonneenaam van een andere afnemer heeft al een groep met de opgegeven groepnaam
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response '201 Created'

  Regel: Een groep kan alleen worden toegevoegd aan een geregistreerde abonnee

    Scenario: Een afnemer voegt een groep toe aan een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer voegt een groep toe aan een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een afnemer kan alleen een groep toevoegen aan een eigen abonnee

    Scenario: Een afnemer voegt een groep toe aan een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
      En heeft de abonnee 'jz' van afnemer 'Gemeente Rotterdam' geen groepen

  Regel: Gelijktijdige toevoegingen van dezelfde groep geven geen onverwachte fout

    @wip
    Scenario: Een afnemer voegt dezelfde groep twee keer tegelijk toe
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' twee keer tegelijk toevoegt
      Dan is de response op één van de requests '201 Created'
      En is de response op het andere request een problemdetails met status 409 en de melding dat er al een 'groep' bestaat met de opgegeven 'groepnaam'
