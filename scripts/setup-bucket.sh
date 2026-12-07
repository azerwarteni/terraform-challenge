#!/usr/bin/env bash
# Crée le bucket S3 du remote backend (versioning activé) et met à jour les backend.tf.
# Usage : ./scripts/setup-bucket.sh [nom-du-bucket]
# Le nom doit être en minuscules et unique dans le monde.
set -euo pipefail

BUCKET="${1:-tfstate-g1cimc-2026}"
REGION="us-east-1"

echo ">> Vérification des credentials AWS"
aws sts get-caller-identity

echo ">> Création du bucket $BUCKET"
aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"

echo ">> Activation du versioning"
aws s3api put-bucket-versioning --bucket "$BUCKET" \
  --versioning-configuration Status=Enabled

echo ">> Mise à jour des backend.tf"
for f in envs/*/backend.tf; do
  sed -i "s|bucket *= *\".*\"|bucket       = \"$BUCKET\"|" "$f"
done

echo "OK. Bucket : $BUCKET"
