#!/usr/bin/env bash
set -euo pipefail

ORG_ALIAS="los_demo"
DAYS=${DAYS:-7}

sf org create scratch -d -a "$ORG_ALIAS" -f config/project-scratch-def.json -y "$DAYS"
sf project deploy start -o "$ORG_ALIAS" -d force-app --ignore-conflicts
sf org assign permset -n LOSDemo -o "$ORG_ALIAS"
sf apex run -o "$ORG_ALIAS" -f scripts/apex/seedLOS.apex
