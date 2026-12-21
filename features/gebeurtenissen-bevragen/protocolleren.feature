# language: nl
Functionaliteit: Protocolleren van verstrekte gebeurtenissen
  Als RvIG
  wil ik dat elke gebeurtenis die aan een afnemer wordt verstrekt, wordt vastgelegd
  zodat ik een burger die erom vraagt kan laten zien welke gegevens over die burger aan welke afnemers zijn verstrekt

  Het verstrekken van gebeurtenissen over een persoon wordt "geprotocolleerd": er wordt vastgelegd welke gegevens
  van welke persoon aan welke afnemer zijn verstrekt.

  Een afnemer kan meer abonnees hebben, bijvoorbeeld een applicatie per afdeling. Een abonnee hoort bij één afnemer.
  Een gebeurtenis is verstrekt aan een afnemer als de gebeurtenis in het antwoord zit op een bevraging van
  gebeurtenissen door een abonnee van de afnemer.

  Achtergrond:
    Gegeven de persoon 'Jan' is geregistreerd in de BRP
    En de persoon 'Piet' is geregistreerd in de BRP

  Regel: Alleen een gebeurtenis in een geslaagd antwoord op een bevraging is een verstrekking

    Scenario: Een abonnee abonneert zich op gebeurtenissen van een persoon
      Als een abonnee van afnemer 'Gemeente Amsterdam' zich abonneert op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      Dan zijn er geen verstrekkingen geprotocolleerd

    Scenario: Een gebeurtenis van een persoon wordt gepubliceerd
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      Als er een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' wordt gepubliceerd
      Dan zijn er geen verstrekkingen geprotocolleerd

    Scenario: Het antwoord op een bevraging bevat geen gebeurtenissen
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan zijn er geen verstrekkingen geprotocolleerd

    Scenario: Een bevraging wordt afgewezen
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt met een ongeldige cursor
      Dan zijn er geen verstrekkingen geprotocolleerd

  Regel: Elke gebeurtenis in het antwoord op een bevraging wordt geprotocolleerd als een verstrekking

    Scenario: Het antwoord bevat één gebeurtenis
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat het antwoord 1 gebeurtenis van 'Jan'
      En is 1 verstrekking aan afnemer 'Gemeente Amsterdam' geprotocolleerd

    Scenario: Het antwoord bevat meerdere gebeurtenissen van dezelfde persoon
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' en 'overleden' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat het antwoord 2 gebeurtenissen van 'Jan'
      En zijn 2 verstrekkingen aan afnemer 'Gemeente Amsterdam' geprotocolleerd

  Regel: Elke keer dat een gebeurtenis wordt verstrekt, is een nieuwe verstrekking, ook als dezelfde gebeurtenis eerder is verstrekt

    Scenario: Een abonnee vraagt dezelfde gebeurtenis opnieuw
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' en 'overleden' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee van afnemer 'Gemeente Amsterdam' heeft gebeurtenissen gevraagd na de 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan'
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt na de 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan'
      Dan bevat het antwoord de 'overleden' gebeurtenis voor 'Jan'
      En zijn 2 verstrekkingen van een 'overleden' gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' geprotocolleerd

    Scenario: Twee abonnees van dezelfde afnemer krijgen dezelfde gebeurtenis
      Gegeven de abonnee 'jz' van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee 'szw' van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee 'jz' van afnemer 'Gemeente Amsterdam' heeft gebeurtenissen gevraagd
      Als de abonnee 'szw' van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan zijn 2 verstrekkingen van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' geprotocolleerd

  Regel: Uit de protocollering is af te leiden aan welke afnemer de gegevens zijn verstrekt

    Scenario: Abonnees van twee afnemers krijgen dezelfde gebeurtenis
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En een abonnee van afnemer 'Gemeente Rotterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee van afnemer 'Gemeente Amsterdam' heeft gebeurtenissen gevraagd
      Als de abonnee van afnemer 'Gemeente Rotterdam' gebeurtenissen vraagt
      Dan is 1 verstrekking van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' geprotocolleerd
      En is 1 verstrekking van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Rotterdam' geprotocolleerd

  Regel: Uit de protocollering is af te leiden van welke persoon de gegevens zijn verstrekt

    Scenario: Het antwoord bevat gebeurtenissen van verschillende personen
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En de abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Piet'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Piet' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan is 1 verstrekking van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' geprotocolleerd
      En is 1 verstrekking van een gebeurtenis voor 'Piet' aan afnemer 'Gemeente Amsterdam' geprotocolleerd

  Regel: Uit de protocollering is af te leiden welke gegevens zijn verstrekt

    Scenario: Een 'verhuisd intergemeentelijk' gebeurtenis is verstrekt
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan zijn bij de protocollering van de verstrekking van een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' de volgende gegevens vastgelegd
        | gegeven                         |
        | gebeurtenistype                 |
        | burgerservicenummer             |
        | datum aanvang verblijfplaats    |

    Scenario: Een 'verhuisd naar buitenland' gebeurtenis is verstrekt
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd naar buitenland' gebeurtenissen van 'Jan'
      En er is een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan zijn bij de protocollering van de verstrekking van een 'verhuisd naar buitenland' gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' de volgende gegevens vastgelegd
        | gegeven                         |
        | gebeurtenistype                 |
        | burgerservicenummer             |
        | datum aanvang verblijfplaats    |

    Scenario: Een 'overleden' gebeurtenis is verstrekt
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'overleden' gebeurtenissen van 'Jan'
      En er is een 'overleden' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan zijn bij de protocollering van de verstrekking van een 'overleden' gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' de volgende gegevens vastgelegd
        | gegeven                         |
        | gebeurtenistype                 |
        | burgerservicenummer             |
        | datum overlijden                |

  Regel: Uit de protocollering is af te leiden bij welke bevraging de gegevens zijn verstrekt

    Scenario: De verstrekking is te herleiden tot de bevraging
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan is bij de protocollering van de verstrekking van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' het Request-ID van de bevraging vastgelegd

  Regel: Zonder protocollering geen verstrekking
    Lukt het vastleggen van de verstrekkingen niet, dan krijgt de abonnee een foutmelding en geen gebeurtenissen.
    Er gaat niets verloren: de abonnee kan dezelfde vraag later opnieuw stellen.

    Scenario: Het vastleggen van de verstrekkingen mislukt
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En het vastleggen van verstrekkingen lukt niet
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan krijgt de abonnee van afnemer 'Gemeente Amsterdam' een foutmelding en geen gebeurtenissen

    Scenario: Na een mislukte vastlegging krijgt de abonnee de gebeurtenis bij een volgende bevraging alsnog
      Gegeven een abonnee van afnemer 'Gemeente Amsterdam' is geabonneerd op 'verhuisd intergemeentelijk' gebeurtenissen van 'Jan'
      En er is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd
      En de abonnee van afnemer 'Gemeente Amsterdam' heeft gebeurtenissen gevraagd terwijl het vastleggen van verstrekkingen niet lukte
      Als de abonnee van afnemer 'Gemeente Amsterdam' gebeurtenissen vraagt
      Dan bevat het antwoord de 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan'
      En is 1 verstrekking van een gebeurtenis voor 'Jan' aan afnemer 'Gemeente Amsterdam' geprotocolleerd

  Regel: Door het protocolleren duurt een bevraging bij 95% van de bevragingen hooguit X ms langer
    De norm X stellen de stakeholders vast. Deze regel wordt getoetst met een performancetest,
    niet met een scenario: een tijdmeting in de functionele testomgeving is niet betrouwbaar.
