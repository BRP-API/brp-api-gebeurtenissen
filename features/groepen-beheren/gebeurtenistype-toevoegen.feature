# language: nl
Functionaliteit: Voeg een gebeurtenistype toe aan een groep van een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik gebeurtenistypes kunnen toevoegen aan een groep van een abonnee
zodat de abonnee gebeurtenissen van die types krijgt van de personen die op de groep zijn geabonneerd

  Regel: Een afnemer kan een gebeurtenistype toevoegen aan een groep van een geregistreerde abonnee

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response '201 Created'

  Regel: Een 'GebeurtenistypeToegevoegd' gebeurtenis wordt gepubliceerd wanneer een gebeurtenistype succesvol is toegevoegd aan een groep

    @wip
    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is een 'GebeurtenistypeToegevoegd' gebeurtenis gepubliceerd voor het gebeurtenistype 'verhuisd intergemeentelijk' in de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Opgeven van een gebeurtenistype is verplicht

    Scenario: Een afnemer voegt een gebeurtenistype toe zonder het gebeurtenistype op te geven
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een gebeurtenistype aan de groep 'client' toevoegt zonder het gebeurtenistype op te geven
      Dan is de response een problemdetails met status 400 en de melding dat de 'gebeurtenistype' verplicht is

    Scenario: Het gebeurtenistype is null
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een gebeurtenistype aan de groep 'client' toevoegt met null als gebeurtenistype
      Dan is de response een problemdetails met status 400 en de melding dat de 'gebeurtenistype' verplicht is

  Regel: Alleen een bekend gebeurtenistype kan worden toegevoegd aan een groep

    Scenario: Een afnemer voegt een onbekend gebeurtenistype toe
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een onbekend gebeurtenistype aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'gebeurtenistype' ongeldig is

    Abstract Scenario: Een afnemer voegt het gebeurtenistype '<gebeurtenistype>' toe
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype '<gebeurtenistype>' aan de groep 'client' toevoegt
      Dan is de response '201 Created'

      Voorbeelden:
        | gebeurtenistype            |
        | verhuisd intergemeentelijk |
        | verhuisd naar buitenland   |
        | overleden                  |

  Regel: Een gebeurtenistype is uniek binnen de context van een groep

    Scenario: De groep heeft het gebeurtenistype al
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 409 en de melding dat het 'gebeurtenistype' al is toegevoegd aan de groep

    Scenario: Een andere groep van de abonnee heeft het gebeurtenistype al
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'relatie' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response '201 Created'

    Scenario: Een groep met dezelfde groepnaam van een andere abonnee van de afnemer heeft het gebeurtenistype al
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response '201 Created'

    Scenario: Een gelijknamige groep van een gelijknamige abonnee van een andere afnemer heeft het gebeurtenistype al
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response '201 Created'

  Regel: Een gebeurtenistype kan alleen worden toegevoegd aan een groep die de abonnee heeft

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep die de abonnee niet heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep die alleen een andere abonnee van de afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een verwijderde groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

  Regel: Een gebeurtenistype kan alleen worden toegevoegd aan een groep van een geregistreerde abonnee

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep van een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep van een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een afnemer kan alleen een gebeurtenistype toevoegen aan een groep van een eigen abonnee

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep van een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
      En heeft de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Rotterdam' geen gebeurtenistypes

    Scenario: Een afnemer voegt een gebeurtenistype toe aan een groep die alleen een gelijknamige abonnee van een andere afnemer heeft
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toevoegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'
      En heeft de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Rotterdam' geen gebeurtenistypes

  Regel: Gelijktijdige toevoegingen van hetzelfde gebeurtenistype geven geen onverwachte fout

    @wip
    Scenario: Een afnemer voegt hetzelfde gebeurtenistype twee keer tegelijk toe
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' twee keer tegelijk aan de groep 'client' toevoegt
      Dan is de response op één van de requests '201 Created'
      En is de response op het andere request een problemdetails met status 409 en de melding dat het 'gebeurtenistype' al is toegevoegd aan de groep
