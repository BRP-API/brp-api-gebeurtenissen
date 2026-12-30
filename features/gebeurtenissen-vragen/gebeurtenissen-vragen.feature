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
