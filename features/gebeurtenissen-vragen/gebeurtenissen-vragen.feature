# language: nl
Functionaliteit: Vraag de gebeurtenissen van een abonnee
Als abonnee van BRP API Gebeurtenissen
wil ik de gebeurtenissen kunnen vragen van de personen waarop ik ben geabonneerd
zodat ik die gebeurtenissen asynchroon kan verwerken

  Regel: Een abonnee ontvangt alleen gebeurtenissen van een gebeurtenistype in de groep waarop de persoon is geabonneerd

    Scenario: De abonnee is geabonneerd op het gebeurtenistype van de persoon
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response de 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan'

    Scenario: De abonnee is geabonneerd op een ander gebeurtenistype
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: De abonnee is geabonneerd op een andere persoon
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de persoon 'Piet' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Piet' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Piet'

    Scenario: Alleen een groep van de abonnee waarop de persoon niet is geabonneerd, heeft het gebeurtenistype
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'relatie' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: Alleen een andere abonnee van de afnemer is geabonneerd op het gebeurtenistype van de persoon
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Een abonnee ontvangt geen gebeurtenissen als er geen gebeurtenis heeft plaatsgevonden waarop hij is geabonneerd

    Scenario: Er heeft nog geen gebeurtenis plaatsgevonden
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response geen gebeurtenissen

  Regel: Meerdere abonnees ontvangen dezelfde gebeurtenis

    Scenario: Een andere abonnee is ook geabonneerd op het gebeurtenistype van de persoon
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

    Scenario: Een andere abonnee heeft de gebeurtenis al ontvangen
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' heeft gebeurtenissen gevraagd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt alleen gebeurtenissen die hebben plaatsgevonden nadat de persoon op de groep is geabonneerd

    Scenario: De gebeurtenis vond plaats voordat de persoon op de groep werd geabonneerd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Een abonnee ontvangt geen gebeurtenissen die hebben plaatsgevonden nadat het abonnement op de persoon is opgezegd

    Scenario: Het abonnement is opgezegd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het abonnement van 'Jan' op de groep 'client' opgezegd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: De persoon is ook geabonneerd op een andere groep met het gebeurtenistype
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'relatie' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het abonnement van 'Jan' op de groep 'client' opgezegd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt de gebeurtenissen die hebben plaatsgevonden voordat het abonnement op de persoon werd opgezegd

    Scenario: Het abonnement is opgezegd nadat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het abonnement van 'Jan' op de groep 'client' opgezegd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt geen gebeurtenissen die hebben plaatsgevonden nadat de groep is verwijderd waarop de persoon was geabonneerd

    Scenario: De groep is verwijderd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: Een groep met dezelfde naam en hetzelfde gebeurtenistype is opnieuw toegevoegd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'overleden' toegevoegd
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Een abonnee ontvangt de gebeurtenissen die hebben plaatsgevonden voordat de groep werd verwijderd waarop de persoon was geabonneerd

    Scenario: De groep is verwijderd nadat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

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

    Scenario: Het gebeurtenistype is uit de groep verwijderd voordat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: De persoon is ook geabonneerd op een andere groep met het gebeurtenistype
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'relatie' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt de gebeurtenissen die hebben plaatsgevonden voordat het gebeurtenistype uit de groep werd verwijderd

    Scenario: Het gebeurtenistype is uit de groep verwijderd nadat de gebeurtenis plaatsvond
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' het gebeurtenistype 'verhuisd intergemeentelijk' uit de groep 'client' verwijderd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 1 gebeurtenis van 'Jan'

  Regel: Een abonnee ontvangt de datum van een gebeurtenis met de delen die ervan bekend zijn

    Abstract Scenario: Van de datum van de gebeurtenis is <bekend> bekend
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd met de datum '<datum in de BRP>'
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan heeft de 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' in de response de datum
        | type   | datum   | jaar   | maand   | langFormaat   | onbekend   |
        | <type> | <datum> | <jaar> | <maand> | <langFormaat> | <onbekend> |

      Voorbeelden:
        | bekend               | datum in de BRP | type           | datum      | jaar | maand | langFormaat | onbekend |
        | de hele datum        | 20260526        | Datum          | 2026-05-26 |      |       | 26 mei 2026 |          |
        | het jaar en de maand | 20260500        | JaarMaandDatum |            | 2026 | 05    | mei 2026    |          |
        | alleen het jaar      | 20260000        | JaarDatum      |            | 2026 |       | 2026        |          |
        | niets                | 00000000        | DatumOnbekend  |            |      |       | onbekend    | true     |

  Regel: Een abonnee ontvangt de gebeurtenissen in de volgorde waarin ze zijn gepubliceerd

    Scenario: Er zijn gebeurtenissen van twee personen gepubliceerd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de persoon 'Piet' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de persoon 'Piet' op de groep 'client' geabonneerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Piet' gepubliceerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response de gebeurtenissen in deze volgorde
        | gebeurtenis                | persoon |
        | verhuisd intergemeentelijk | Piet    |
        | verhuisd intergemeentelijk | Jan     |

  Regel: Een afnemer kan alleen de gebeurtenissen van een eigen abonnee vragen

    Scenario: Een afnemer vraagt de gebeurtenissen van een abonnee van een andere afnemer
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Rotterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Alleen een gelijknamige abonnee van een andere afnemer is geabonneerd op het gebeurtenistype van de persoon
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Rotterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

  Regel: Een afnemer kan alleen de gebeurtenissen van een geregistreerde abonnee vragen

    Scenario: De abonnee is niet geregistreerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: De abonnee is gederegistreerd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Een abonnee die opnieuw is geregistreerd, ontvangt geen gebeurtenissen van de abonnementen van voor het deregistreren

    Scenario: De gebeurtenis vond plaats nadat de abonnee opnieuw is geregistreerd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'

    Scenario: De gebeurtenis vond plaats voordat de abonnee werd gederegistreerd
      Gegeven de persoon 'Jan' is geregistreerd in de BRP
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is in de groep 'client' geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de abonnee 'jz' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat de response 0 gebeurtenissen van 'Jan'
