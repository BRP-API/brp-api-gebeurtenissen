# ADR 009: Omgaan met fouten in de BRP bij het publiceren van gebeurtenissen

## Status

Geaccepteerd

## Context

In de BRP keten kunnen er om verschilende redenen fouten of inconsistenties ontstaan: vanuit de uitgave van een burgerservicenummer (Beheervoorziening BSN) en A-nummer (VraagVoorraadAnrs), vanuit de uitvoering door gemeenten en RNI, bij de verwerking in BRP-V, in de classificatie van gebeurtenissen en in de verwerking door de gebeurtenissen API en event store.

Aan de event store kunnen alleen gebeurtenissen worden toegevoegd, maar niet worden gewijzigd of verwijderd (append-only). Dus kunnen fouten in gebeurtenissen in de event store niet kunnen gewijzigd of verwijderd en blijven deze daar "voor altijd" in de event store staan.

Ook kunnen onjuiste of onterecht geleverde gebeurtenissen grote consequenties hebben voor afnemers en voor de burgers die zij bedienen.

Met het detecteren van fouten en het voorkomen van replicatie van fouten in de gebeurtenissenketen streven we dus naar twee zaken:
1. Bewaken van de consistentie en juistheid van de event store.
2. Zorgen dat afnemers juiste gebeurtenissen krijgen die ze op een juiste manier kunnen gebruiken in hun processen.

De RvIG is voor de BRP-V verplicht om gegevens over te nemen zoals ze die geleverd krijgt door de gemeenten. Gemeenten zijn eigenaar van de BRP gegevens en zijn verantwoordelijk voor de juistheid van de gegevens. RvIG mag dus in de BRP-V geen gegevens weigeren of uit eigen beweging aanpassen.
RvIG, en daarbinnen afdeling IDG Kwaliteit, doet wel kwaliteitscontroles op de data die binnenkomt. Dit wordt uitgevoerd met de Bestands Controle Module (BCM). Fouten die daarin gedetecteerd worden, worden gemeld aan de betreffende bijhoudingsgemeente. Het is vervolgens de gemeente die beslist of, wanneer en hoe een correctie wordt uitgevoerd.

Afnemers van BRP gegevens kunnen meldingen doen van gegevens die onjuist zijn of waarbij aan de juistheid wordt getwijfeld. Zij kunnen dit doen in de Terugmeldvoorziening. Een melding wordt gestuurd naar de gemeente. Deze zal naar aanleiding daarvan vaak een onderzoek starten. Naar aanleiding van het onderzoek kan de gemeente vervolgens de gegevens wijzigen of corrigeren.

Bij de afhandeling van geconstateerde fouten moeten we bepalen in hoeverre de "werkelijkheid" in de event store en verstrekte gebeurtenissen af mogen wijken van de "werkelijkheid" in de BRP-V (inclusief gegevens die door diensten daaruit verstrekt kunnen worden).

### Fouten die kunnen worden gedetecteerd

Er kunnen verschillende soorten fouten ontstaan in de keten, met verschillende consequenties over de keten heen tot en met verwerking van gebeurtenissen door afnemers in hun processen.
Een deel van deze fouten kunnen we detecteren, voor een deel is dat erg lastig.
Bijvoorbeeld van een gebeurtenis die binnenkomt in de gebeurtenissen API kan worden gecontroleerd of daar fouten bij zijn. Maar een gebeurtenis die ten onrechte niet gestuurd (geclassificeerd) is, wordt daarmee niet gevonden.
Ook fouten die door een ambtenaar burgerlijke stand worden gemaakt bij het invoeren van een wijziging (bijvoorbeeld een typfout) kunnen we niet herkennen.

In dit document wordt alleen gekeken naar fouten die we in de gebeurtenissen API kunnen detecteren bij binnenkomende gebeurtenissen.

Tijdens het verwerken van een te publiceren gebeurtenis kunnen de volgende fouten worden gedetecteerd:

1. Gegevens in de BRP-V of de wijziging die ten grondslag lag aan de gebeurtenis voldoen niet aan wat in de Handleiding Uitvoeringsprocedures (HUP) en/of Logisch Ontwerp BRP is beschreven.
  - Bijvoorbeeld een burgerservicenummer is dubbel uitgegeven. Een van de gevolgen daarvan is dat afnemers in hun proces voor verwerking van de gebeurtenis geen aanvullende gegevens in de BRP-API kunnen raadplegen. De persoon kan immers niet uniek worden geïdentificeerd met het burgerservicenummer.
  - Bijvoorbeeld een wijziging wordt doorgegeven nadat de persoonslijst is afgevoerd. Er horen geen wijzigingen meer te worden geregistreerd en geen gebeurtenissen meer te worden gepubliceerd op een afgevoerde persoonslijst. Een van de gevolgen is dat afnemers in hun proces voor verwerking van de gebeurtenis geen aanvullende gegevens in de BRP-API kunnen raadplegen. De BRP-API levert geen gegevens van een afgevoerde persoonslijst.
2. Inconsistentie tussen de geclassificeerde gebeurtenis en de gegevens in de BRP-V. Bijvoorbeeld de te publiceren gebeurtenis is 'overleden', maar in de BRP is er voor de betreffende persoon geen overlijden geregistreerd. Een gevolg daarvan kan zijn dat een afnemer verkeerde beslissingen neemt op basis van de gebeurtenis of de gebeurtenis niet op een correctie manier kan verwerken in zijn proces.

De gedetecteerde "fouten" kunnen verschillende oorzaken hebben:

- **Vertraagde synchronisatie.** BRP API Gebeurtenissen raadpleegt een gesynchroniseerde, read-only kopie van de BRP-database waarin de wijzigingen worden doorgevoerd. Wordt een gebeurtenis gepubliceerd voordat de synchronisatie heeft plaatsgevonden, dan lijkt de gebeurtenis fout (bijvoorbeeld fout 2), terwijl dat na de synchronisatie niet meer zo is. Zo'n fout is dus tijdelijk. De gebeurtenis meteen doorsturen naar abonnees heeft weinig zin, omdat zij de gewijzigde gegevens nog niet kunnen opvragen met de andere BRP API's.
- **Meerdere achtereenvolgende wijzigingen en/of correcties.** Soms kunnen er voor één persoon(slijst) kort achter elkaar meerdere wijzigingen en/of correcties worden doorgevoerd, waarbij een volgende wijziging of correctie een vorige ongedaan maakt. Bijvoorbeeld overlijden van een persoon is geregistreerd en kort daarna wordt dit gecorrigeerd. Dan kan de correctie van het overlijden al zijn verwerkt in de BRP-V op het moment dat de gebeurtenis van overlijden binnenkomt. In dat geval is de gebeurtenis niet "fout", alleen kan de afnemer de gebeurtenis niet goed verwerken. Bijvoorbeeld de afnemer krijgt de gebeurtenis van het overlijden, maar krijgt bij raadplegen in de BRP-API geen overlijden (die is dan immers al gecorrigeerd).
- **Volgorde van gebeurtenissen.** Om verschillende technische redenen kunnen gebeurtenissen niet in de volgorde binnenkomen waarin we ze zouden verwachten. Bijvoorbeeld de gebeurtenis voor opnemen van een A-nummerverwijzing komt later binnen dan de gebeurtenis voor afvoeren van de persoonslijst. Bijvoorbeeld de gebeurtenis voor corrigeren van overlijden komt eerder binnen dan de gebeurtenis voor het overlijden. In deze gevallen is de gebeurtenis niet "fout", alleen niet in de juiste volgorde binnengekomen. De afnemer kan hierdoor alsnog de gebeurtenissen verkeerd interpreteren wat kan leiden tot fouten bij de afnemer. 
- **Classificatiefouten.** Een bug in de classificatieservice of een verkeerde interpretatie van de requirements kan leiden tot een gebeurtenis van het verkeerde type of een gebeurtenis zonder bijbehorende wijziging. Zulke fouten horen tijdens het testen te worden gevonden. Komt zo'n fout toch in productie terecht, dan is de impact groot: er moeten herstelwerkzaamheden plaatsvinden in zowel de classificatieservice als BRP API Gebeurtenissen. Gebeurtenissen die eenmaal in de event store zijn geplaatst kunnen daar niet meer uit worden verwijderd en niet meer worden gecorrigeerd.

### Buiten scope

Menselijke fouten bij het registreren van wijzigingen vallen buiten deze ADR. Voorbeelden zijn het ten onrechte doorgeven van een wijziging, of het opnemen van onjuiste gegevens zoals een verkeerd adres of een typfout in de verhuisdatum. Zulke fouten zijn bij het publiceren niet te herkennen. Ook als een wijziging niet volledig volgens de HUP is doorgevoerd, hoeft de gebeurtenis die eruit volgt niet onjuist te zijn. Deze fouten worden in de BRP hersteld via de reguliere correctieprocedures. De correcties worden vervolgens als correctiegebeurtenissen gepubliceerd.

## Opties voor het omgaan met de fouten

### Optie 1: Accepteren zonder validatie/verificatie

Uitgangspunt van deze optie is dat de te publiceren gebeurtenissen correct zijn. De gemeente geeft de wijzigingen van een persoon door en de classificatieservice publiceert de classificatie van de wijzigingen als gebeurtenis. Foute classificaties door een bug moeten door de classificatieservice worden hersteld.

Voordelen:
- Er hoeft geen validatie van de gebeurtenissen te worden geïmplementeerd in BRP API Gebeurtenissen.
- Een abonnee kan in principe geen gebeurtenissen missen.

Nadelen:
- Fouten zijn lastig te herstellen. Gebeurtenissen in de event store kunnen niet worden gewist. Een event store werkt volgens exact hetzelfde principe als een boekhoudkundig grootboek. Een event store is append-only (alleen toevoegen) en immutable (onveranderlijk). Als er een fout wordt gemaakt, moet die fout met een nieuw event worden rechtgezet. De consequenties hiervan zijn:
  - Een fout kan alleen worden hersteld met een compenserende gebeurtenis. Daarvoor moeten aparte gebeurtenistypen en een apart publicatieproces worden ingericht (zie hieronder).
  - Abonnees hebben de foute gebeurtenis op het moment van herstel al ontvangen en mogelijk verwerkt. Ze moeten de compenserende gebeurtenis kunnen herkennen en hun eigen verwerking kunnen terugdraaien.
  - Projecties en read models die op de foute gebeurtenis zijn gebaseerd, moeten worden gecorrigeerd of opnieuw worden opgebouwd.
  - Gegevens die ten onrechte aan een persoon zijn gekoppeld blijven blijvend in de event store staan. Dit is een privacyrisico en staat mogelijk op gespannen voet met het beginsel van juistheid ([AVG artikel 5](https://www.privacy-regulation.eu/nl/5.htm), lid 1, onder d) en de rechten op rectificatie en gegevenswissing ([AVG artikel 16](https://www.privacy-regulation.eu/nl/16.htm) en [AVG artikel 17](https://www.privacy-regulation.eu/nl/17.htm)). Hoe deze zich verhouden tot de Wet BRP moet worden afgestemd met Informatiebeheer en de juristen van RvIG.
- Er worden foute of niet goed af te handelen gebeurtenissen geleverd aan abonnees. Dit kan consequenties hebben voor de personen over wie de foute gebeurtenissen zijn gepubliceerd, zoals het onterecht beëindigen of verlagen van een uitkering. 
- Er zullen gebeurtenistypen voor herstellen van onjuiste gebeurtenissen moeten worden geïmplementeerd. Die moeten op een andere manier worden gepubliceerd, omdat dit (waarschijnlijk) niet via de classificatieservice kan. Zie [Herstel van foute gebeurtenissen in de event store](#herstel-van-foute-gebeurtenissen-in-de-event-store). Er zal daarbij ook een beheerapplicatie moeten worden geïmplementeerd waarmee de herstelgebeurtenissen kunnen worden gepubliceerd.
- Het ecosysteem waarin de classificatieservice en BRP API Gebeurtenissen worden gehost, moet kunnen garanderen dat er geen fouten kunnen ontstaan door bijvoorbeeld een cyberaanval. Het mag dan niet mogelijk zijn dat een ander proces dan de classificatieservice gebruikmaakt van de publicatie-API.
- Alle afnemers, zowel intern als extern, zullen logica moeten implementeren om met de fouten om te kunnen gaan. In de Personen Bevragen API is bijvoorbeeld logica geïmplementeerd om bij elke bevraging 'raadpleeg persoon met burgerservicenummer' te controleren dat er exact één persoon wordt gevonden. Deze controle ontbreekt echter bij andere zoekvragen en in de Bewoning API (zie [Bijlage](#bijlage-ontbrekende-controles-op-een-meerdere-keren-uitgegeven-burgerservicenummer-in-bestaande-brp-apis)).

### Optie 2: Weigeren bij het publiceren

Een foute gebeurtenis wordt bij de publicatieaanvraag geweigerd met de reden van weigering.

Voordelen:
- Er komen weinig tot geen foute gebeurtenissen in de event store.
- Er worden weinig tot geen foute gebeurtenissen geleverd aan abonnees.
- Fouten die door een gemeente zijn gemaakt en die niet zijn gedetecteerd door het systeem dat de wijzigingen valideert, worden alsnog gemeld. Bijvoorbeeld het meerdere keren uitgeven van hetzelfde burgerservicenummer.

Nadelen:
- De classificatieservice moet een foutresponse afhandelen. Dit kan leiden tot een grotere complexiteit in de implementatie van de classificatieservice.
- Een gebeurtenis die alleen fout lijkt door een vertraagde synchronisatie, wordt onterecht geweigerd. De classificatieservice moet zo'n gebeurtenis later opnieuw aanbieden en moet daarvoor een tijdelijke fout kunnen onderscheiden van een blijvende fout.
- Wanneer de publicatie van een gebeurtenis wordt geweigerd, dan moet de classificatieservice alle gebeurtenissen voor de persoon van de foute gebeurtenis tegenhouden totdat de foute gebeurtenis is gecorrigeerd en gepubliceerd. Zo worden de gebeurtenissen voor de betreffende persoon in de juiste volgorde gepubliceerd.
- Hierdoor komen gebeurtenissen niet of veel later bij abonnees terecht. Nadat een fout in de BRP is teruggemeld, kan het maanden duren voordat deze is opgelost. Al die tijd horen abonnees niets over de gebeurtenissen van deze persoon, en wijkt hun beeld van de persoon af van wat er in de BRP staat. Dit kan grote consequenties hebben voor abonnees en voor burgers, bijvoorbeeld omdat ten onrechte een uitkering wordt doorbetaald.
- Er kan een verschil ontstaan tussen wat in de BRP-V staat en door BRP-V diensten, inclusief de BRP-API, aan gegevens en informatie geleverd wordt en wat in de event store staat en aan gebeurtenissen geleverd is.
- Er moet een proces - mogelijk inclusief automatisering daarvan - worden geïmplementeerd voor het oplossen van fouten. Sommige fouten moeten worden opgelost door betreffende gemeente, dus deze fouten moeten ook richting deze gemeenten worden gemeld, via een bestaande of een nieuw kanaal. Daarbij moet ook worden afgevangen dat fouten niet onnodig dubbel worden gemeld, bijvoorbeeld fouten die ook al door de BCM zijn gemeld.

  Kanttekening: bij livegang levert BRP API Gebeurtenissen maar drie gebeurtenistypen. Abonnees missen dus sowieso veel wijzigingen en moeten de Personen Bevragen API blijven gebruiken om de voor hen relevante gegevens op te vragen. Ook als alle gebeurtenistypen worden geleverd, blijft dat nodig, omdat niet alle gegevens die bij een gebeurtenis horen worden meegeleverd. Het effect van een vertraagde of ontbrekende gebeurtenis moet daarom worden afgewogen tegen het effect van een onjuiste gebeurtenis.

### Optie 3: Accepteren en binnen Gebeurtenissen ervoor zorgen dat er geen foute gebeurtenissen worden gepubliceerd in de event store

Een mogelijke oplossing hiervoor is om de gebeurtenissen die worden gepubliceerd door de classificatieservice tijdelijk op te slaan in queues. Pas als een gebeurtenis correct is bevonden, wordt deze gepubliceerd in de event store.

Voordelen:
- De voordelen van optie 2 gelden ook hier.
- De classificatieservice hoeft geen foutresponse af te handelen en hoeft geen gebeurtenissen tegen te houden. Het publiceren van gebeurtenissen blijft voor de classificatieservice ongewijzigd.
- Tijdelijke fouten door een vertraagde synchronisatie kunnen binnen Gebeurtenissen worden opgevangen door de validatie na enige tijd opnieuw uit te voeren. De gebeurtenis wordt dan pas in de event store gepubliceerd als de gewijzigde gegevens ook via de andere BRP API's op te vragen zijn.
- Het gebeurtenissenteam heeft zelf de controle over hoe met fouten in de BRP wordt omgegaan. Foute gebeurtenissen kunnen bijvoorbeeld in een Dead-Letter Queue worden gezet, zodat ze handmatig kunnen worden gevalideerd en gecorrigeerd.
- Dit is mogelijk ook een oplossing voor issue [#53: Methode toevoegen om te garanderen dat de event store nooit een bericht mist uit de classificatie service](https://github.com/BRP-API/brp-api-gebeurtenissen/issues/53).

Nadelen:
- Net als bij optie 2 komen gebeurtenissen niet of veel later bij abonnees terecht. Een foute gebeurtenis blijft in de queue staan totdat de fout is gecorrigeerd, en de latere gebeurtenissen voor dezelfde persoon moeten daarop wachten om de juiste volgorde te behouden. De kanttekening bij optie 2 geldt ook hier.
- De complexiteit verschuift van de classificatieservice naar BRP API Gebeurtenissen. Gebeurtenissen moet zelf de queues, de volgorde per persoon en de Dead-Letter Queue beheren.
- Naast de gebeurtenissen API moet een applicatie worden geïmplementeerd voor afhandelen van foute gebeurtenissen en functioneel beheer hiervoor worden ingericht.
- Er moet een proces komen waarmee meldingen kunnen worden gedaan over fouten die niet zijn ontstaan door bugs.

### Optie 4: Accepteren en loggen

Een foute gebeurtenis wordt bij de publicatieaanvraag geaccepteerd in de event store en vervolgens geleverd aan abonnees. De foute gebeurtenis wordt gelogd met de reden van weigering.

Voordelen:
- Een abonnee kan in principe geen gebeurtenissen missen.
- Fouten worden zichtbaar en kunnen worden opgelost.

Nadelen:
- Zelfde nadelen als bij Optie 1.

## Herstel van foute gebeurtenissen in de event store

Bij elke optie kunnen er foute gebeurtenissen in de event store terechtkomen. Een validatie vangt niet alle fouten af, en bugs in de classificatieservice of in BRP API Gebeurtenissen kunnen ervoor zorgen dat een gebeurtenis ten onrechte wordt gepubliceerd. Omdat de event store append-only is, kan zo'n fout alleen worden hersteld met een nieuwe gebeurtenis.

Hetzelfde geldt voor de abonnee. Wanneer een onjuiste gebeurtenis is geleverd aan een abonnee, dan heeft deze op basis hiervan mogelijk een onjuiste beslissing genomen. Wanneer we constateren dat een onjuiste gebeurtenis geleverd is aan een abonnee, moet de abonnee daarvan op de hoogte worden gebracht. De enige manier daarvoor in de context van de gebeurtenissen API is het sturen van een herstelgebeurtenis aan de abonnee.

Uitgangspunten:
- Een foute gebeurtenis die niet bij het publiceren is gedetecteerd, wordt gecorrigeerd met een interne correctiegebeurtenis in de event store. Zo blijven de gegevens in BRP API Gebeurtenissen consistent met de BRP.
- Het doel van deze ADR is om zoveel mogelijk fouten bij het publiceren te voorkomen. Een uitgebreide oplossing om achteraf te corrigeren is daarom geen doel op zich. Hoe minder foute gebeurtenissen er in de event store komen, hoe minder er achteraf hoeft te worden gecorrigeerd.
- Herstelgebeurtenissen zijn alleen van toepassing op verkeerd classificatiefouten. Overige foutoorzaken (vertraagde synchronisatie, inmiddels gewijzigde/gecorrigeerde gebeurtenissen en verkeerde volgorde) kunnen niet op deze manier hersteld worden.

## Beslissing

De gebeurtenisvalidaties worden geïmplementeerd, zodat de werking kan worden beproefd tijdens development en testen.
Wanneer een foute gebeurtenis wordt gedetecteerd, dan wordt dit gelogd. Het wel of niet afwijzen van foute gebeurtenissen wordt gestuurd door middel van een feature flag, zodat het afwijzen kan worden uitgezet in productie. 

Beslissing met betrekking tot welke fouten kunnen leiden tot de afwijzing van een gebeurtenis moet worden genomen door het team in samenspraak met het team van de classificatieservice, Informatiebeheer en Kwaliteit.

## Gerelateerde ADRs

- [ADR 004: Event-Driven Architecture voor de BRP API](./004-event-driven-architecture.md)
- [ADR 007: Gebruik (interne) persoonsidentificatie voor personen in gebeurtenissen](./007-persoonsidentificatie-in-gebeurtenissen.md)
