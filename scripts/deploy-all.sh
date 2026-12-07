#!/usr/bin/env bash
# Déploie (ou détruit) les 4 environnements.
# Usage : ./scripts/deploy-all.sh apply|destroy
set -euo pipefail

ACTION="${1:-apply}"

for n in 1 2 3 4; do
  echo "=============== membre$n ($ACTION) ==============="
  pushd "envs/membre$n" >/dev/null
  terraform init -input=false
  terraform "$ACTION" -auto-approve -input=false
  popd >/dev/null
done
