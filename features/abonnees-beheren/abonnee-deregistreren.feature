# language: nl
Functionaliteit: Deregistreer een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik een abonnee kunnen deregistreren, inclusief alle abonnementen van de abonnee
zodat een taakapplicatie die geen gebeurtenissen meer nodig heeft, ook geen abonnementen meer heeft

  Regel: Een afnemer kan een geregistreerde abonnee deregistreren

    Scenario: Een afnemer deregistreert een geregistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan is de response '204 No Content'

  Regel: Een 'AbonneeGederegistreerd' gebeurtenis wordt gepubliceerd wanneer een abonnee succesvol is gederegistreerd

    @wip
    Scenario: Een afnemer deregistreert een geregistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan is een 'AbonneeGederegistreerd' gebeurtenis gepubliceerd voor de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Een 'GroepVerwijderd' gebeurtenis wordt gepubliceerd voor elke groep van de abonnee wanneer de abonnee succesvol is gederegistreerd

    @wip
    Scenario: Een afnemer deregistreert een abonnee met twee groepen
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'relatie' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan is een 'GroepVerwijderd' gebeurtenis gepubliceerd voor de groep 'client' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      En is een 'GroepVerwijderd' gebeurtenis gepubliceerd voor de groep 'relatie' van de abonnee 'jz' van afnemer 'Gemeente Amsterdam'

  Regel: Alleen een geregistreerde abonnee kan worden gederegistreerd

    Scenario: Een afnemer deregistreert een abonnee die hij niet heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'dbz' deregistreert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer deregistreert een abonnee die al is gederegistreerd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een abonnee van een andere afnemer wordt niet gederegistreerd

    @wip
    Scenario: Een afnemer deregistreert een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
      En heeft de afnemer 'Gemeente Rotterdam' de abonnee 'jz'

    @wip
    Scenario: Een afnemer deregistreert een abonnee die een andere afnemer ook heeft geregistreerd
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan heeft de afnemer 'Gemeente Amsterdam' geen abonnee 'jz'
      En heeft de afnemer 'Gemeente Rotterdam' de abonnee 'jz'

  Regel: Een gederegistreerde abonnee bestaat niet meer, en zijn groepen en abonnementen ook niet

    @wip
    Scenario: De afnemer heeft de gederegistreerde abonnee niet meer
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' deregistreert
      Dan heeft de afnemer 'Gemeente Amsterdam' geen abonnee 'jz'

    @wip
    Scenario: Een opnieuw geregistreerde abonnee heeft niet de groepen van de gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'minderjarige' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan heeft de abonnee 'jz' van afnemer 'Gemeente Amsterdam' geen groepen

    @wip
    Scenario: Een opnieuw geregistreerde abonnee heeft niet de abonnementen van de gederegistreerde abonnee
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' registreert
      Dan heeft de abonnee 'jz' van afnemer 'Gemeente Amsterdam' geen abonnementen

  Regel: Gelijktijdige deregistraties van dezelfde abonnee geven geen onverwachte fout

    @wip
    Scenario: Een afnemer deregistreert dezelfde abonnee twee keer tegelijk
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de abonnee 'jz' twee keer tegelijk deregistreert
      Dan is de response op één van de requests '204 No Content'
      En is de response op het andere request een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
