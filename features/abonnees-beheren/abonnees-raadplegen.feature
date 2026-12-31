# language: nl
Functionaliteit: Raadpleeg de abonnees
Als afnemer van BRP API Gebeurtenissen
wil ik kunnen zien welke binnengemeentelijke taakapplicaties ik als abonnee heb geregistreerd
zodat ik mijn abonnees kan beheren

  Regel: Een afnemer ontvangt de abonnees die hij heeft geregistreerd

    Scenario: Een afnemer raadpleegt zijn abonnees
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' zijn abonnees raadpleegt
      Dan bevat de response alleen de abonnees
        | naam |
        | jz   |
        | szw  |

    Scenario: Een afnemer zonder abonnees raadpleegt zijn abonnees
      Als de afnemer 'Gemeente Amsterdam' zijn abonnees raadpleegt
      Dan bevat de response geen abonnees

  Regel: Een afnemer kan alleen eigen abonnees raadplegen

    Scenario: Een andere afnemer heeft ook een abonnee geregistreerd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Rotterdam' heeft de abonnee 'ocw' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' zijn abonnees raadpleegt
      Dan bevat de response alleen de abonnees
        | naam |
        | jz   |

  Regel: Een afnemer ontvangt niet de abonnees die hij heeft gederegistreerd

    Scenario: Een afnemer heeft een abonnee gederegistreerd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'szw' gederegistreerd
      Als de afnemer 'Gemeente Amsterdam' zijn abonnees raadpleegt
      Dan bevat de response alleen de abonnees
        | naam |
        | jz   |

    Scenario: Een afnemer heeft een gederegistreerde abonnee opnieuw geregistreerd
      Gegeven de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' gederegistreerd
      En de afnemer 'Gemeente Amsterdam' heeft de abonnee 'jz' geregistreerd
      Als de afnemer 'Gemeente Amsterdam' zijn abonnees raadpleegt
      Dan bevat de response alleen de abonnees
        | naam |
        | jz   |
