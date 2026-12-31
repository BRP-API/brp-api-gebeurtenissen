# language: nl
Functionaliteit: Verwijder een groep van een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik een groep van een abonnee kunnen verwijderen, inclusief alle abonnementen op de groep
zodat er geen personen meer op de verwijderde groep kunnen worden geabonneerd
en zodat de abonnee geen gebeurtenissen meer krijgt van de personen die op de verwijderde groep waren geabonneerd

  Regel: Een afnemer kan een groep van een abonnee verwijderen

    Scenario: Een afnemer verwijdert een groep van een abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is de response '204 No Content'

  Regel: Een 'GroepVerwijderd' gebeurtenis wordt gepubliceerd wanneer een groep succesvol is verwijderd

    @wip
    Scenario: Een afnemer verwijdert een groep van een abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is een 'GroepVerwijderd' gebeurtenis gepubliceerd voor de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Alleen een groep die de abonnee heeft, kan worden verwijderd

    Scenario: Een afnemer verwijdert een groep die de abonnee niet heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'relatie' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer verwijdert een groep die alleen een andere abonnee van de afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'relatie' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'relatie' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer verwijdert een groep die al is verwijderd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

  Regel: Alleen een groep van een geregistreerde abonnee kan worden verwijderd

    Scenario: Een afnemer verwijdert een groep van een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer verwijdert een groep van een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een afnemer kan alleen een groep verwijderen van een eigen abonnee

    Scenario: Een afnemer verwijdert een groep die alleen een gelijknamige abonnee van een andere afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'relatie' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'relatie' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'
      En heeft de abonnee 'jz' van afnemer 'Gemeente Rotterdam' de groep 'relatie'

    Scenario: Een afnemer verwijdert een groep van een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
      En heeft de abonnee 'jz' van afnemer 'Gemeente Rotterdam' de groep 'client'

  Regel: Een verwijderde groep bestaat niet meer, en zijn abonnementen ook niet
  Dat de abonnee daarna geen gebeurtenissen meer krijgt van die personen, staat in gebeurtenissen-vragen.feature.

    Scenario: De abonnee heeft de verwijderde groep niet meer
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan heeft de abonnee 'jz' van afnemer 'Gemeente Amsterdam' geen groepen

    Scenario: De abonnee heeft de abonnementen op de verwijderde groep niet meer
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' verwijdert
      Dan heeft de abonnee 'jz' van afnemer 'Gemeente Amsterdam' geen abonnementen

  Regel: Op een verwijderde groep kunnen geen personen meer worden geabonneerd

    Scenario: Een afnemer abonneert een persoon op een verwijderde groep
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de persoon 'Jan' op de groep 'client' abonneert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

  Regel: Gelijktijdige verwijderingen van dezelfde groep geven geen onverwachte fout

    @wip
    Scenario: Een afnemer verwijdert dezelfde groep twee keer tegelijk
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' bij de abonnee 'jz' de groep 'client' twee keer tegelijk verwijdert
      Dan is de response op één van de requests '204 No Content'
      En is de response op het andere request een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'
