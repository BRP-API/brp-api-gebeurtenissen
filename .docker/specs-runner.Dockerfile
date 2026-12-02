# Image met de feature files van brp-api-gebeurtenissen, op basis van het brp-specs-runner image
# (cucumber-js en de step definitions, uit brp-shared-test-containers). Een developer hoeft dan geen
# features te kopiëren en geen Node te installeren.
#
# Welke features erin komen, staat in specs-runner.Dockerfile.dockerignore (naast dit bestand).
# Bouwen en draaien: scripts/specs-run.sh (zie --help), of .docker/specs-runner.yml.
#
# Build context: de root van de repository.

# Tag van het base image. Pin in CI een onveranderlijke tag (versie met tijdstempel of commit-SHA).
ARG SPECS_RUNNER_VERSION=latest
FROM ghcr.io/brp-api/brp-specs-runner:${SPECS_RUNNER_VERSION}

ARG VERSION=dev
LABEL org.opencontainers.image.title="brp-api-gebeurtenissen-specs-runner" \
      org.opencontainers.image.description="De features van brp-api-gebeurtenissen met cucumber-js en de step definitions van brp-specs-runner" \
      org.opencontainers.image.source="https://github.com/BRP-API/brp-api-gebeurtenissen" \
      org.opencontainers.image.version="${VERSION}"

# Security:
# - Het base image draait al als `node` (geen root); dit image verandert dat niet en installeert
#   niets extra.
# - De features en het script zijn van root en alleen leesbaar (of uitvoerbaar) voor `node`: wat in
#   het image zit, kan tijdens een run niet veranderen. De rapporten komen in /specs/test-reports,
#   een map van `node` uit het base image.
COPY features /specs/features
COPY --chmod=0555 .docker/specs-runner/run.sh /usr/local/bin/specs-run

# Vertaalt een scope (all, mutatie-api, ...) naar --tags en start cucumber-js. Zie run.sh.
ENTRYPOINT ["/usr/local/bin/specs-run"]
