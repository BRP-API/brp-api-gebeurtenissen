# language: nl
Functionaliteit: Verwijder een gebeurtenistype uit een groep van een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik gebeurtenistypes kunnen verwijderen uit een groep van een abonnee
zodat de abonnee geen gebeurtenissen meer krijgt van de types die niet meer nodig zijn voor de taak van de groep

  Regel: Een afnemer kan een gebeurtenistype verwijderen uit een groep van een geregistreerde abonnee

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response '204 No Content'

  Regel: Een 'GebeurtenistypeVerwijderd' gebeurtenis wordt gepubliceerd wanneer een gebeurtenistype succesvol is verwijderd uit een groep

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is een 'GebeurtenistypeVerwijderd' gebeurtenis gepubliceerd voor het gebeurtenistype 'verhuisd intergemeentelijk' in de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Alleen een gebeurtenistype dat aan de groep is toegevoegd, kan worden verwijderd

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype dat niet aan de groep is toegevoegd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'overleden' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat het 'gebeurtenistype' niet is toegevoegd aan de groep

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype dat al uit de groep is verwijderd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat het 'gebeurtenistype' niet is toegevoegd aan de groep

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype dat alleen aan een andere groep van de abonnee is toegevoegd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'relatie' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat het 'gebeurtenistype' niet is toegevoegd aan de groep

  Regel: Alleen een bekend gebeurtenistype kan worden verwijderd

    @wip
    Scenario: Een afnemer verwijdert een onbekend gebeurtenistype
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' een onbekend gebeurtenistype uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 400 en de melding dat de opgegeven 'gebeurtenistype' ongeldig is

  Regel: Een gebeurtenistype kan alleen worden verwijderd uit een groep die de abonnee heeft

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep die de abonnee niet heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep die alleen een andere abonnee van de afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een verwijderde groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

  Regel: Een gebeurtenistype kan alleen worden verwijderd uit een groep van een geregistreerde abonnee

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep van een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep van een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een afnemer kan alleen een gebeurtenistype verwijderen uit een groep van een eigen abonnee

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep van een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
      En heeft de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Rotterdam' het gebeurtenistype 'verhuisd intergemeentelijk'

    @wip
    Scenario: Een afnemer verwijdert een gebeurtenistype uit een groep die alleen een gelijknamige abonnee van een andere afnemer heeft
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'
      En heeft de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Rotterdam' het gebeurtenistype 'verhuisd intergemeentelijk'

  Regel: Gelijktijdig verwijderen van hetzelfde gebeurtenistype geeft geen onverwachte fout

    @wip
    Scenario: Een afnemer verwijdert hetzelfde gebeurtenistype twee keer tegelijk
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' twee keer tegelijk uit de groep 'client' verwijdert
      Dan is de response op één van de requests '204 No Content'
      En is de response op het andere request een problemdetails met status 404 en de melding dat het 'gebeurtenistype' niet is toegevoegd aan de groep
