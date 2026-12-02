# Features valideren met het specs-runner image

Soort: how-to. Voor: developers en testers van deze repository die de features willen draaien zonder Node,
met alleen Docker.

Het image `ghcr.io/brp-api/brp-api-gebeurtenissen-specs-runner` bevat de features van deze repository,
cucumber-js en de step definitions van
[brp-specs-runner](https://github.com/BRP-API/brp-shared-test-containers/tree/main/specs-runner). De
features zitten in het image en worden niet gemount.

## Wat je nodig hebt

- Docker met Docker Compose v2. Op Windows draai je de commando's in Git Bash of WSL.
- Een `docker login ghcr.io`: het base image komt van ghcr.io.

Alle commando's draai je vanuit de root van deze repository.

## Het image bouwen

Het image is nog niet gepubliceerd; je bouwt het zelf. Bouw het opnieuw na elke wijziging in `features/`:

```sh
scripts/specs-run.sh --build mutatie-api
```

`--build` bouwt het image en draait daarna de opgegeven features. Je kunt het combineren met elk commando
hieronder.

## Tegen de services draaien

1. Start de services (mutatie-service, Keycloak, de database):

   ```sh
   bash scripts/containers-start.sh
   ```

2. Draai de features:

   | Wat | Commando |
   |---|---|
   | Alle features in het image | `scripts/specs-run.sh` |
   | Eén scope | `scripts/specs-run.sh mutatie-api` (ook `publiceren-api`, `abonneren-api`) |
   | Eén feature | `scripts/specs-run.sh features/mutatie-service/registreren-van-adres.feature` |
   | Eén scenario | `scripts/specs-run.sh features/mutatie-service/registreren-van-adres.feature:12` |

3. Stop de services:

   ```sh
   bash scripts/containers-stop.sh
   ```

## Tegen de mutatie-service-mock draaien

1. Start de mock, in `brp-shared-test-containers`:

   ```sh
   (cd ../brp-shared-test-containers && docker compose -f .docker/mutatie-service-mock.yml up -d --wait)
   ```

2. Draai de features met `--mock` vooraan:

   ```sh
   scripts/specs-run.sh --mock mutatie-api
   ```

3. Stop de mock:

   ```sh
   (cd ../brp-shared-test-containers && docker compose -f .docker/mutatie-service-mock.yml down)
   ```

## Een scenario debuggen

Zet `-p debug` erachter om elke stap te zien, met het request en de response:

```sh
scripts/specs-run.sh -p debug features/mutatie-service/registreren-van-adres.feature:12
```

Na elke run staan de rapporten in `test-reports/cucumber-js/`. Open `test-result.html` in je browser.

## Een feature aan het image toevoegen

1. Tag de feature met een scope op `Functionaliteit` (of op `Scenario`): `@mutatie-api`, `@publiceren-api`
   of `@abonneren-api`.
2. Neem de feature op in
   [`.docker/specs-runner.Dockerfile.dockerignore`](../../.docker/specs-runner.Dockerfile.dockerignore) met
   een `!`-regel, als hij nog niet onder een bestaande regel valt.
3. Bouw het image opnieuw en draai de feature:

   ```sh
   scripts/specs-run.sh --build features/<map>/<naam>.feature
   ```

Faalt de feature met `undefined` stappen, dan heeft brp-specs-runner er nog geen step definitions voor. Zet
die scenario's op `@to-do`, of neem de feature (nog) niet op.

## Zie ook

- `scripts/specs-run.sh --help`: alle opties van het script.
- `scripts/specs-run.sh -- --help`: de scopes en profielen van het image. Bij een scope draaien scenario's
  met `@to-do`, `@skip-verify` of `@skip` niet; een feature-pad draait precies wat je opgeeft.
- [`.docker/specs-runner.yml`](../../.docker/specs-runner.yml): de omgevingsvariabelen, bijv.
  `MUTATIE_BASE_URL` voor een service in je IDE.
