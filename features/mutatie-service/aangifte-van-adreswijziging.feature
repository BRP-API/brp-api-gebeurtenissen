#language: nl

@mutatie-api @skip-verify
Functionaliteit: Aangifte van adreswijziging binnen Nederland

  Als consumer van BRP API gebeurtenissen
  Wil ik een adreswijziging kunnen aangeven voor een persoon in de BRP

  Regel: Bij een aangifte van wijziging van het woonadres van een persoon naar een woonadres in een andere gemeente dan waar de persoon nu verblijft, wordt een 'verhuisd intergemeentelijk' gebeurtenis gepubliceerd
    Het volg_nr van alle verblijfplaatsen van de persoon wordt met 1 opgehoogd; de nieuwe verblijfplaats krijgt volg_nr 0.

    Scenario: Aangifte van adreswijziging naar een adres in een andere gemeente
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Stadserf 1' in gemeente 'Roosendaal' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 verblijft op het adres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als voor de persoon 'Jan' die vanaf 10-2-2026 verblijft op het adres 'Stadserf 1' een aangifte van adreswijziging wordt gedaan
      Dan is het adres 'Stadserf 1' vanaf 10-2-2026 geregistreerd in de BRP als de actuele woonadres van de persoon 'Jan'
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd

  Regel: Bij een aangifte van wijziging van het woonadres van een persoon naar een briefadres in een andere gemeente dan waar de persoon nu verblijft, wordt een 'verhuisd intergemeentelijk' gebeurtenis gepubliceerd
    Het volg_nr van alle verblijfplaatsen van de persoon wordt met 1 opgehoogd; de nieuwe verblijfplaats krijgt volg_nr 0.

    Scenario: Aangifte van adreswijziging naar een briefadres in een andere gemeente
      Gegeven het adres 'Burgemeester van der Dussenplein 1' in gemeente 'Hengelo' is geregistreerd in de BRP
      En het adres 'Stadserf 1' in gemeente 'Roosendaal' is geregistreerd in de BRP
      En de persoon 'Jan' die vanaf 1-9-2025 verblijft op het adres 'Burgemeester van der Dussenplein 1' is geregistreerd in de BRP
      Als voor de persoon 'Jan' het adres 'Stadserf 1' vanaf 10-2-2026 als briefadres is geregistreerd een aangifte van adreswijziging wordt gedaan
      Dan is het adres 'Stadserf 1' vanaf 10-2-2026 geregistreerd in de BRP als de actuele briefadres van de persoon 'Jan'
      En is het adres 'Burgemeester van der Dussenplein 1' vanaf 1-9-2025 geregistreerd in de BRP als de vorige woonadres van de persoon 'Jan'
      En is een 'verhuisd intergemeentelijk' gebeurtenis voor 'Jan' gepubliceerd