#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TRUST_POLICY="$ROOT_DIR/infrastructure/terraform/trust-policy.json"
CI_POLICY="$ROOT_DIR/infrastructure/terraform/ci-iam-policy.json"

if [ ! -f "$TRUST_POLICY" ] || [ ! -f "$CI_POLICY" ]; then
  echo "Missing required files. Ensure trust-policy.json and ci-iam-policy.json exist in infrastructure/terraform"
  exit 2
fi

ROLE_NAME="${ROLE_NAME:-omutwar-ci-role}"

# Allow passing ACCOUNT_ID, TF_STATE_BUCKET, DDB_TABLE, LAMBDA_ARTIFACTS_BUCKET via env or args
ACCOUNT_ID="${ACCOUNT_ID:-${1:-}}"
TF_STATE_BUCKET="${TF_STATE_BUCKET:-${2:-}}"
DDB_TABLE="${DDB_TABLE:-${3:-}}"
LAMBDA_ARTIFACTS_BUCKET="${LAMBDA_ARTIFACTS_BUCKET:-${4:-}}"

if [ -n "$ACCOUNT_ID" ]; then
  echo "Replacing placeholders in trust-policy and ci policy with ACCOUNT_ID=$ACCOUNT_ID"
  tmp_trust=$(mktemp)
  tmp_policy=$(mktemp)
  sed "s/REPLACE_WITH_ACCOUNT_ID/$ACCOUNT_ID/g" "$TRUST_POLICY" > "$tmp_trust"
  sed "s/REPLACE_WITH_ACCOUNT_ID/$ACCOUNT_ID/g; s/REPLACE_WITH_TF_STATE_BUCKET/${TF_STATE_BUCKET:-REPLACE_WITH_TF_STATE_BUCKET}/g; s/REPLACE_WITH_DYNAMODB_TABLE/${DDB_TABLE:-REPLACE_WITH_DYNAMODB_TABLE}/g; s/REPLACE_WITH_LAMBDA_ARTIFACTS_BUCKET/${LAMBDA_ARTIFACTS_BUCKET:-REPLACE_WITH_LAMBDA_ARTIFACTS_BUCKET}/g" "$CI_POLICY" > "$tmp_policy"
else
  tmp_trust="$TRUST_POLICY"
  tmp_policy="$CI_POLICY"
fi

echo "Creating IAM role $ROLE_NAME with trust policy $tmp_trust"
aws iam create-role --role-name "$ROLE_NAME" --assume-role-policy-document file://"$tmp_trust" || true

echo "Attaching inline policy $tmp_policy to $ROLE_NAME"
aws iam put-role-policy --role-name "$ROLE_NAME" --policy-name CIWorkflowPolicy --policy-document file://"$tmp_policy"

if [ -n "$ACCOUNT_ID" ] && [ -n "$TF_STATE_BUCKET" ] && [ -n "$DDB_TABLE" ]; then
  echo "Created role and replaced placeholders. You should verify the policy ARNs reference the correct resources."
fi

echo "Done. Role: $ROLE_NAME"
echo "If you use GitHub OIDC, ensure the OIDC provider is registered and the trust-policy 'sub' claim matches your repo."
