# language: nl
Functionaliteit: Raadpleeg de groepen van een abonnee
Als afnemer van BRP API Gebeurtenissen
wil ik kunnen zien welke groepen een abonnee heeft
zodat ik de groepen van mijn abonnees kan beheren

  Regel: Een afnemer ontvangt de groepen van de opgegeven abonnee

    Scenario: Een afnemer raadpleegt de groepen van een abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groepen 'minderjarige' en 'ouder' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'szw' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan bevat de response alleen de groepen
        | naam         |
        | minderjarige |
        | ouder        |

    Scenario: Een afnemer raadpleegt de groepen van een abonnee zonder groepen
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan bevat de response geen groepen

  Regel: Een afnemer kan alleen de groepen raadplegen van een eigen abonnee

    Scenario: Een andere afnemer heeft een abonnee met dezelfde abonneenaam en met een groep
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'minderjarige' toegevoegd
      En de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan bevat de response alleen de groepen
        | naam         |
        | minderjarige |

    Scenario: Een afnemer raadpleegt de groepen van een abonnee van een andere afnemer
      Gegeven de afnemer 'Gemeente Rotterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

  Regel: Alleen van een geregistreerde abonnee kunnen de groepen worden geraadpleegd

    Scenario: Een afnemer raadpleegt de groepen van een abonnee die hij niet heeft
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'

    Scenario: Een afnemer raadpleegt de groepen van een gederegistreerde abonnee
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft bij de abonnee 'jz' de groep 'client' toegevoegd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' de groepen van de abonnee 'jz' raadpleegt
      Dan is de response een problemdetails met status 404 en de melding dat er geen 'abonnee' bestaat voor de opgegeven 'abonneenaam'
