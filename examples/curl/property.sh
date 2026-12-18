#!/usr/bin/env bash
# Immoweb Property API – cURL example
# Usage: PILOTERR_API_KEY=your-key ./property.sh
set -euo pipefail

curl -sS --fail-with-body -G "https://api.piloterr.com/v2/immoweb/property" \
  -H "x-api-key: ${PILOTERR_API_KEY}" \
  --data-urlencode query=https://www.immoweb.be/fr/annonce/appartement/a-vendre/uccle/1180/22074075
