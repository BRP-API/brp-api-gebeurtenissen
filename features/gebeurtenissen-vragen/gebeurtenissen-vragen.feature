# language: nl
Functionaliteit: Vraag de gebeurtenissen van een abonnee
Als abonnee van BRP API Gebeurtenissen
wil ik de gebeurtenissen kunnen vragen van de personen waarop ik ben geabonneerd
zodat ik die gebeurtenissen asynchroon kan verwerken

  Regel: Een abonnee ontvangt geen gebeurtenissen die hebben plaatsgevonden nadat de groep is verwijderd waarop de persoon was geabonneerd

    Scenario: De groep is verwijderd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Van een gebeurtenistype dat aan de groep is toegevoegd nadat de persoon op de groep is geabonneerd, ontvangt een abonnee alleen de gebeurtenissen die hebben plaatsgevonden na het toevoegen

    Scenario: Het gebeurtenistype is aan de groep toegevoegd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toegevoegd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

    Scenario: De gebeurtenis vond plaats voordat het gebeurtenistype aan de groep werd toegevoegd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' aan de groep 'client' toegevoegd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Een abonnee ontvangt geen gebeurtenissen die hebben plaatsgevonden nadat het gebeurtenistype is verwijderd uit de groep waarop de persoon is geabonneerd

    @wip
    Scenario: Het gebeurtenistype is uit de groep verwijderd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    @wip
    Scenario: De persoon is ook geabonneerd op een andere groep met het gebeurtenistype
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'relatie' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt de gebeurtenissen die hebben plaatsgevonden voordat het gebeurtenistype uit de groep werd verwijderd

    @wip
    Scenario: Het gebeurtenistype is uit de groep verwijderd nadat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'
