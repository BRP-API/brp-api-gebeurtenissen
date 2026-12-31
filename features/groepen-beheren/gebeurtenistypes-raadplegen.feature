# language: nl
Functionaliteit: Raadpleeg de gebeurtenistypes in een groep van een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik kunnen zien welke gebeurtenistypes er in een groep van een abonnee zitten
zodat ik de groepen van mijn abonnees kan beheren

  Regel: Een afnemer ontvangt de gebeurtenistypes in de opgegeven groep

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met de gebeurtenistypes 'verhuisd intergemeentelijk' en 'verhuisd naar buitenland' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'relatie' met het gebeurtenistype 'overleden' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan bevat de response alleen de gebeurtenistypes
        | gebeurtenistype            |
        | verhuisd intergemeentelijk |
        | verhuisd naar buitenland   |

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep zonder gebeurtenistypes
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan bevat de response geen gebeurtenistypes

  Regel: Een afnemer ontvangt de gebeurtenistypes in de groep van de opgegeven abonnee

    Scenario: Een andere abonnee van de afnemer heeft een groep met dezelfde groepnaam
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' met het gebeurtenistype 'overleden' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan bevat de response alleen de gebeurtenistypes
        | gebeurtenistype            |
        | verhuisd intergemeentelijk |

  Regel: Een afnemer kan alleen de gebeurtenistypes raadplegen in een groep van een eigen abonnee

    Scenario: Een andere afnemer heeft een gelijknamige abonnee met een gelijknamige groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'overleden' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan bevat de response alleen de gebeurtenistypes
        | gebeurtenistype            |
        | verhuisd intergemeentelijk |

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep die alleen een gelijknamige abonnee van een andere afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep van een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Alleen van een groep die de abonnee heeft, kunnen de gebeurtenistypes worden geraadpleegd

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep die de abonnee niet heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep die alleen een andere abonnee van de afnemer heeft
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een verwijderde groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' met het gebeurtenistype 'verhuisd intergemeentelijk' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' verwijderd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'groep' bestaat voor de opgegeven 'groepnaam'

  Regel: Alleen van een groep van een geregistreerde abonnee kunnen de gebeurtenistypes worden geraadpleegd

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep van een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer raadpleegt de gebeurtenistypes in een groep van een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' de gebeurtenistypes van de groep 'client' van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
