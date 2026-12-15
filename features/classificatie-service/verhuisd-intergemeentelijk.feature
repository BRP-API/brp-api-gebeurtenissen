# language: nl
Functionaliteit: Test 'verhuisd.intergemeentelijk' gebeurtenis

Bij een aangifte van een verhuizing naar een andere gemeente heeft een 'verhuisd.intergemeentelijk' gebeurtenis plaatsgevonden.
  De gebeurtenis 'verhuisd.intergemeentelijk' betekent dat de persoon is verhuisd van een Nederlandse gemeente naar een andere Nederlandse gemeente.

  Achtergrond:
    Gegeven het adres 'Burgemeester_Van_Der_Dussenplein_1_Hengelo'
    * in gemeente 'Hengelo'
    * met adresseerbaar object identificatie '0164010000047847'
    * met de functie 'woonadres'
    En de persoon 'Jan'
    * verblijft vanaf '14-4-2020' op het adres 'Burgemeester_Van_Der_Dussenplein_1_Hengelo'
    En het adres 'Stadserf_1_Roosendaal'
    * in gemeente 'Roosendaal'
    * met adresseerbaar object identificatie '1674010000008508'
    En het adres 'Beursstraat_44_Hengelo'
    * in gemeente 'Hengelo'
    * met adresseerbaar object identificatie '0164010000002401'
    En afnemer 'Hengelo' is geabonneerd op 'verhuisd.intergemeentelijk' gebeurtenissen van de persoon 'Jan'

  Regel: Wanneer aangifte van adreswijziging is gedaan in een andere Nederlandse gemeente dan waar persoon verblijft, heeft de gebeurtenis 'verhuisd.intergemeentelijk' plaatsgevonden

    @adreswijziging-01
    Scenario: Aangifte van adreswijziging naar een andere gemeente in Nederland
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Stadserf_1_Roosendaal'
      Dan is een 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd

    # Geen 'verhuisd intergemeentelijk' is ook het geval als 'verhuisd binnengemeentelijk' wordt gepubliceerd
    # Omdat 'verhuisd binnengemeentelijk' nog niet wordt ondersteund bij het publiceren is het beter om te specificeren dat er in dit geval helemaal geen gebeurtenis moet worden gepubliceerd
    # Dit zou de publiceren API moeten rejecten, bij zowel de mutatie- als de classificatie-service
    @adreswijziging-03
    Scenario: Aangifte van adreswijziging naar een ander adres in dezelfde gemeente
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Beursstraat_44_Hengelo'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Jan'

    # Dit is een scenario die niet hoort, maar bij aangifte van immigratie
    @te-refinen
    Scenario: Aangifte van verblijf en adres in Nederland (immigratie)
      Gegeven de persoon 'Piet'
      * verblijft vanaf '14-4-2020' op een adres in het buitenland
      * staat ingeschreven in het RNI
      Als de aangifte van verblijf en adres in Nederland van 'Piet' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Beursstraat_44_Hengelo'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Piet'

  Regel: Wanneer bij aangifte van adreswijziging de functie van het adres is gewijzigd van woonadres naar een briefadres in een andere Nederlandse gemeente, heeft een gebeurtenis 'verhuisd.intergemeentelijk' plaatsgevonden
  # Mijn conclusie is dat als het adres van een persoon wordt gewijzigd naar een adres in een andere gemeente ongeacht de functie van het adres, dan moet een 'verhuisd intergemeentelijk' gebeurtenis worden gepubliceerd

    @adreswijziging-02
    Scenario: De persoon heeft aangifte van adreswijziging gedaan van een woonadres naar een briefadres in een andere gemeente
      Gegeven de persoon 'Jan'
      * verblijft vanaf '14-4-2020' op het adres 'Burgemeester_Van_Der_Dussenplein_1_Hengelo'
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * schrijft zich in vanaf '1-9-2025' in op het briefadres 'Stadserf_1_Roosendaal'
      Dan is een 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd

    @adreswijziging-01
    Scenario: De persoon heeft aangifte van adreswijziging gedaan van een briefadres naar een woonadres in een andere gemeente
      Gegeven de persoon 'Cees'
      * staat vanaf '14-4-2020' op het briefadres 'Burgemeester_Van_Der_Dussenplein_1_Hengelo' ingeschreven
      Als de aangifte van adreswijziging van 'Cees' is verwerkt
      * verblijft vanaf '1-9-2025' op het woonadres 'Stadserf_1_Roosendaal'
      Dan is een 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd

  Regel: Wanneer het adres is gewijzigd door een infrastructurele wijziging, is er geen gebeurtenis 'verhuisd.intergemeentelijk'

    # Niet duidelijk is of er in dit geval helemaal geen gebeurtenis wordt gepubliceerd of een andere. Voor de eerste release zou ik zeggen: geen gebeurtenis
    @te-refinen
    Scenario: De persoon woont nog in hetzelfde adresseerbaar object dat in een andere gemeente is komen te liggen
      Gegeven het adres 'Burgemeester_Van_Der_Dussenplein_1_Enschede'
      * in gemeente 'Enschede'
      * met adresseerbaar object identificatie '0164010000047847'
      Als de intergemeentelijke infrastructurele wijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Burgemeester_Van_Der_Dussenplein_1_Enschede'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Jan'

  Regel: Wanneer bij aangifte van een adreswijziging geen (correct) BAG adresseerbaar object is geregistreerd, is er geen gebeurtenis 'verhuisd.intergemeentelijk'
    # Dit zijn naar mijn mening fout situaties in de bron. Bij het specificeren van de persoon geregistreerd gebeurtenis is gezegd dat wat er in de bron staat de waarheid is
    # en als de classificatie service hiervoor een gebeurtenis publiceert, dan moet de gebeurtenis worden opgeslagen in de event store. Waarom is hiervoor een uitzondering gemaakt?
    # En wat moet er gebeuren als er een ongeldig verhuisdatum (ongelijk aan 8 cijfers of 30 februari) in de gebeurtenis staat?

    # Niet duidelijk is of er in dit geval helemaal geen gebeurtenis wordt gepubliceerd of een andere.
    # Kan dit wel voorkomen? Want in de publiceren API is gespecificeerd dat bij het publiceren van een 'verhuisd intergemeentelijk' gebeurtenis altijd een geldig adresseerbaar object identificatie moet worden opgegeven
    @te-refinen
    Scenario: De persoon verhuist naar een adres met locatiebeschrijving
      Gegeven het adres 'Locatie_De_Brug_Apeldoorn'
      * in gemeente 'Apeldoorn'
      * met locatiebeschrijving 'De Brug'
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Locatie_De_Brug_Apeldoorn'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Jan'

    # Niet duidelijk is of er in dit geval helemaal geen gebeurtenis wordt gepubliceerd of een andere.
    # Kan dit wel voorkomen? Want in de publiceren API is gespecificeerd dat bij het publiceren van een 'verhuisd intergemeentelijk' gebeurtenis altijd een geldig adresseerbaar object identificatie moet worden opgegeven
    @te-refinen
    Scenario: De persoon verhuist naar een adres zonder adresseerbaar object identificatie
      Gegeven het adres 'Laan_van_Westenenk_701_Apeldoorn'
      * in gemeente 'Apeldoorn'
      * met straat 'Laan van Westenenk', huisnummer 701 en postcode '7334DP'
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Laan_van_Westenenk_701_Apeldoorn'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Jan'

    # Dit zou moeten worden geweigerd door de publiceren API, want in de publiceren API is gespecificeerd dat bij het publiceren van een 'verhuisd intergemeentelijk' gebeurtenis altijd een geldig adresseerbaar object identificatie moet worden opgegeven
    @te-refinen
    Scenario: De persoon verhuist naar een adres met een onjuist opgevoerde adresserbaar object identificatie met 15 cijfers
      Gegeven het adres 'Laan_van_Westenenk_701_Apeldoorn'
      * in gemeente 'Apeldoorn'
      * met straat 'Laan van Westenenk', huisnummer 701 en postcode '7334DP'
      * met adresseerbaar object identificatie '200010000130331'
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Laan_van_Westenenk_701_Apeldoorn'
      Dan is er geen 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd voor 'Jan'

  Regel: Bij gebeurtenis 'verhuisd.intergemeentelijk' wordt de datum aanvang adreshouding en de adresseerbaar object identificatie gepubliceerd
    zodat de gebeurtenis uniek kan worden geïdentificeerd
    en zo nodig overige gegevens van de nieuwe verblijfplaats kunnen worden opgezocht

    # functie adres kan worden opgezocht. Hiermee illustreert deze twee scenario's niet wat de regel zegt
    @adreswijziging-01 @adreswijziging-04
    Scenario: Aangifte van adreswijziging naar een andere gemeente in Nederland
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * verblijft vanaf '1-9-2025' op het adres 'Stadserf_1_Roosendaal'
      Dan is een 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd met de volgende data
      * het A-nummer van 'Jan'
      * de vanaf datum van de aangifte van adreswijziging van 'Jan'
      * de adresseerbaar object identificatie van het adres 'Stadserf_1_Roosendaal'
      * de functie van het adres is 'woonadres'

    @adreswijziging-02 @adreswijziging-04
    Scenario: De persoon heeft aangifte van adreswijziging gedaan van een woonadres naar een briefadres in een andere gemeente
      Gegeven de persoon 'Jan'
      * verblijft vanaf '14-4-2020' op het adres 'Burgemeester_Van_Der_Dussenplein_1_Hengelo'
      Als de aangifte van adreswijziging van 'Jan' is verwerkt
      * schrijft zich in vanaf '1-9-2025' in op het briefadres 'Stadserf_1_Roosendaal'
      Dan is een 'verhuisd.intergemeentelijk' gebeurtenis gepubliceerd met de volgende data
      * het A-nummer van 'Jan'
      * de vanaf datum van de aangifte van adreswijziging van 'Jan'
      * de adresseerbaar object identificatie van het adres 'Stadserf_1_Roosendaal'
      * de functie van het adres is 'briefadres'
