# language: nl
Functionaliteit: Gebeurtenis wanneer het A-nummer van een persoon wijzigt door verwijzen naar het A-nummer op een andere persoonslijst
  Als abonnee wil ik het weten wanneer het A-nummer van een persoon wijzigt,
  zodat ik het juiste A-nummer kan gebruiken voor mijn dienstverlening.

  Zie https://www.rvig.nl/hup/dubbelinschrijving en https://www.rvig.nl/hup/wijzigen-administratienummer
 
  De gebeurtenis 'volgend-a-nummer' is te herkennen aan het vullen van Volgend A-nummer (01.20.20) waarbij het A-nummer op de persoonslijst zelf (01.01.10) niet wijzigt en Volgend A-nummer (01.20.20) is ongelijk aan A-nummer (01.01.10).

  Regel: Als een gewijzigd naar een volgend A-nummer wordt opgenomen met een waarde ongelijk aan het A-nummer, dan heeft gebeurtenis 'volgend-a-nummer' plaatsgevonden

    Scenario: Dubbelinschrijving wordt opgelost waarbij Volgend A-nummer wordt gevuld op de overbodig geworden persoonslijst
      Gegeven 'Gemeente Amsterdam' heeft de persoonslijst voor 'Jan' met A-nummer 9000000001 en burgerservicenummer 000000012
      En 'RNI' heeft de persoonslijst voor 'Jan' met A-nummer 9000000002 en burgerservicenummer 000000024
      Als de dubbelschrijving van 'Jan' wordt opgelost 
      * op de overbodig geworden persoonslijst met A-nummer 9000000002 wordt 'volgend A-nummer' 9000000001 ingevuld
      Dan is een 'volgend-a-nummer' gebeurtenis gepubliceerd

  Regel: Bij gebeurtenistype 'volgend-a-nummer' wordt het A-nummer van de persoon meegeleverd en het volgend A-nummer

    Scenario: Dubbelinschrijving wordt opgelost waarbij Volgend A-nummer wordt gevuld op de overbodig geworden persoonslijst
      Gegeven 'Gemeente Amsterdam' heeft de persoonslijst voor 'Jan' met A-nummer 9000000001 en burgerservicenummer 000000012
      En 'RNI' heeft de persoonslijst voor 'Jan' met A-nummer 9000000002 en burgerservicenummer 000000024
      Als de dubbelschrijving van 'Jan' wordt opgelost 
      * op de overbodig geworden persoonslijst met A-nummer 9000000002 wordt 'volgend A-nummer' 9000000001 ingevuld
      Dan is een 'volgend-a-nummer' gebeurtenis gepubliceerd met de volgende data
      * A-nummer 9000000002
      * volgend A-nummer 9000000001
