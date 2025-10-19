#!/usr/bin/env bash
set -euo pipefail

ORG_ALIAS="los_demo"

# Auth Dev Hub if not already (requires SSO or web login)
if ! sf org list --json | jq -e '.result.nonScratchOrgs | any(.isDevHub==true)' >/dev/null 2>&1; then
  echo "No Dev Hub detected. Please run: sf org login web -d -a devhub"
  exit 1
fi

# Create scratch org
sf org create scratch -d -a "$ORG_ALIAS" -f config/project-scratch-def.json -y 7

# Push source
sf project deploy start -o "$ORG_ALIAS" -d force-app --ignore-conflicts

# Assign perms
sf org assign permset -n LOSDemo -o "$ORG_ALIAS"

# Import sample data via apex
sf apex run -o "$ORG_ALIAS" -f scripts/apex/seedLOS.apex

# Open org
sf org open -o "$ORG_ALIAS"
