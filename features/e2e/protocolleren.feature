# language: nl
Functionaliteit: Protocolleren van verstrekte gebeurtenissen
  Het verstrekken van gegevens van burgers worden "geprotocolleerd". 
  Met protocolleren wordt vastgelegd dat gegevens van een persoon verstrekt zijn aan een afnemer.
  De burger kan hiervan een rapport vragen.

  De gebeurtenissen API hoeft alleen de verstrekkingen vast te leggen. 
  Overige functies bij RvIG, zoals BRP-V en Protocollering Overzicht Module (POM) verwerken dit.

  Protocolleren gaat alleen over het verstrekken van gegevens, niet over het abonneren hierop.

  Er wordt geprotocolleerd dat een gebeurtenis van persoon is verstrekt aan een afnemer.
  Dit is het geval wanneer bij het vragen van gebeurtenissen door een abonnee daadwerkelijk gebeurtenissen zijn geleverd.

  We schrijven de protocollering in de tabel "protocollering_gebeurtenissen" in de gebeurtenissen projecties database.

  In de protocollering wordt het elementnummer voor het gebeurtenistype opgenomen plus het elementnummer voor elk meeverstrekt gegeven.
  De elementnummers worden opgenomen in kolom "request_gevraagde_rubrieken".

  Achtergrond:
    Gegeven de persoon 'Jan' is geregistreerd in de BRP
    En de persoon 'Piet' is geregistreerd in de BRP
    En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
    En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client'
    En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
    En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client'

  Regel: Als een afnemer een gebeurtenis verstrekt krijgt, dan wordt dit geprotocolleerd

    Scenario: Een gebeurtenis is verstrekt
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat een gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'

    Scenario: Een gebeurtenis is nog niet verstrekt
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Dan is geprotocolleerd dat geen gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'

  Regel: Als een abonnee meerdere gebeurtenissen voor verschillende personen verstrekt krijgt, dan wordt voor elke persoon waarvoor een gebeurtenis is verstrekt geprotocolleerd

    Scenario: Er zijn meerdere gebeurtenissen verstrekt voor verschillende personen
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Piet' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Piet'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat een gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'
      En is geprotocolleerd dat een gebeurtenissen van 'Piet' is verstrekt aan afnemer 'Gemeente Amsterdam'

  Regel: Als een abonnee in één request meerdere gebeurtenissen voor dezelfde persoon verstrekt krijgt, dan wordt elke geleverde gebeurtenis apart geprotocolleerd

    Scenario: Er zijn meerdere gebeurtenissen verstrekt van dezelfde persoon
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk en nl.brp.overleden'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      En er is een 'nl.brp.overleden' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat twee gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'

  Regel: Als meerdere afnemers dezelfde gebeurtenis verstrekt krijgen, dan wordt elke verstrekking geprotocolleerd

    Scenario: Er zijn meerdere gebeurtenissen verstrekt aan abonnees van verschillende afnemers
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Hengelo' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En de abonnee 'jz' van afnemer 'Gemeente Hengelo' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat een gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Hengelo'
      Dan is geprotocolleerd dat een gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Hengelo'

  Regel: Als meerdere abonnees van dezelfde afnemer dezelfde gebeurtenis verstrekt krijgen, dan wordt elke verstrekking geprotocolleerd

    Scenario: Er zijn meerdere gebeurtenissen verstrekt aan verschillende abonnees van dezelfde afnemer
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat twee gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'

  Regel: Als een abonnee een gebeurtenis opnieuw verstrekt krijgt, wordt dit opnieuw geprotocolleerd

    Scenario: Een abonnee vraagt gebeurtenissen opnieuw en krijgt de gebeurtenis daardoor twee keer
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is geprotocolleerd dat twee gebeurtenissen van 'Jan' is verstrekt aan afnemer 'Gemeente Amsterdam'

  Regel: In de protocollering van een gebeurtenis wordt het Request-ID van het vraagrequest opgenomen
    De request header 'Request-ID' in het GET request om de gebeurtenissen te vragen 
    wordt gevuld in kolom request_id van de protocollering.

    Scenario: Een gebeurtenis is verstrekt en de Request-ID wordt opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is request_id in de protocollering van 'Jan' gelijk aan de Request-ID van de vraag van de gebeurtenis

  Regel: In de protocollering van een gebeurtenis wordt de afnemersindicatie van de afnemer opgenomen
    De afnemerId uit de claims in het token dat gestuurd is bij het GET request om de gebeurtenissen te vragen
    wordt gevuld in kolom afnemer_code van de protocollering.

    N.B. in de BRP-V inrichting worden op verschillende plekken verschillende termen (afnemersindicatie, afnemerId en afnemer_code) gebruikt voor hetzelfde ding.
    Logisch ontwerp en autorisatie besluit: rubrieknummer 95.10 afnemersindicatie ==> JWT token claims.afnemerId ==> Database: kolom afnemer_code

    Scenario: Een gebeurtenis is verstrekt en de afnemerID wordt opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is afnemer_code in de protocollering van 'Jan' gelijk aan de afnemerId van afnemer 'Gemeente Amsterdam'

  Regel: In de protocollering van een gebeurtenis wordt de pl_id van de persoonslijst opgenomen
    De technische sleutel van de persoonslijst in de database 'pl_id' van de persoon waarvan de gebeurtenis is verstrekt
    wordt gevuld in kolom pl_id van de protocollering.

    Scenario: Een gebeurtenis is verstrekt en de pl_id wordt opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is pl_id in de protocollering van 'Jan' gelijk aan de waarde van de plId van 'Jan'

  Regel: In de protocollering van een gebeurtenis wordt verwerkt met waarde false opgenomen
    De vaste booleanwaarde false
    wordt gevuld in kolom verwerkt van de protocollering.

    Hiermee is zichtbaar dat de protocollering nog niet verwerkt is door de BRP-V. 
    Na overzetten van de protocollering naar BRP-V, wordt de waarde true. 
    Het overzetten naar de BRP-V, en daarmee het wijzigen naar waarde true, valt buiten de scope van de gebeurtenissen API (en dus van deze feature).

    Scenario: Een gebeurtenis is verstrekt en de protocollering krijgt initieel de aanduiding dat deze niet verwerkt is
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is verwerkt in de protocollering van 'Jan' gelijk aan false

  Regel: In de protocollering van gebeurtenistype "nl.brp.verhuisd.naar-buitenland" wordt rubrieken "GXVH01, 010120, PAVP01" opgenomen
    Dit wordt opgenomen in kolom "request_gevraagde_rubrieken" van de protocollering.

    Uitleg van de opgenomen rubrieken:
    - GXVH01: gebeurtenistype verhuisd.naar-buitenland
    - 010120: burgerservicenummer
    - PAVP01: verblijfplaats datumVan

    Scenario: Een verhuisd naar buitenland gebeurtenis is verstrekt en de verstrekte rubrieken worden opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.naar-buitenland'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.naar-buitenland' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is request_gevraagde_rubrieken in de protocollering van 'Jan' gelijk aan 'GXVH01, 010120, PAVP01'

  Regel: In de protocollering van gebeurtenistype "nl.brp.verhuisd.intergemeentelijk" wordt rubrieken "GXVH02, 010120, PAVP01" opgenomen
    Dit wordt opgenomen in kolommen "request_gevraagde_rubrieken" van de protocollering.

    Uitleg van de opgenomen rubrieken:
    - GXVH02: gebeurtenistype verhuisd.intergemeentelijk
    - 010120: burgerservicenummer
    - PAVP01: verblijfplaats datumVan

    Scenario: Een verhuisd intergemeentelijk gebeurtenis is verstrekt en de verstrekte rubrieken worden opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.verhuisd.intergemeentelijk'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is request_gevraagde_rubrieken in de protocollering van 'Jan' gelijk aan 'GXVH02, 010120, PAVP01'

  Regel: In de protocollering van gebeurtenistype "nl.brp.overleden" wordt rubrieken "GXOV01, 010120, 060810" opgenomen
    Dit wordt opgenomen in kolommen "request_gevraagde_rubrieken" van de protocollering.

    Uitleg van de opgenomen rubrieken:
    - GXOV01: gebeurtenistype overleden
    - 010120: burgerservicenummer
    - 060810: datum overlijden

    Scenario: Een overleden gebeurtenis is verstrekt en de verstrekte rubrieken worden opgenomen in de protocollering
      Gegeven groep 'client' bij abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenistypes 'nl.brp.overleden'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft een abonnement op de persoon 'Jan' voor de groep 'client'
      En er is een 'nl.brp.overleden' gebeurtenis gepubliceerd voor persoon 'Jan'
      Als gebeurtenissen worden gevraagd door abonnee 'jz' van afnemer 'Gemeente Amsterdam'
      Dan is request_gevraagde_rubrieken in de protocollering van 'Jan' gelijk aan 'GXOV01, 010120, PAVP01'
