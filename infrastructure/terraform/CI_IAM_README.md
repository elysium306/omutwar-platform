# CI IAM role & policy (GitHub Actions via OIDC)

This folder contains a minimal CI IAM policy template (`ci-iam-policy.json`) and an OIDC trust policy (`trust-policy.json`). Use these to create a dedicated role that GitHub Actions can assume via OIDC.

## Files

-   `ci-iam-policy.json` — policy template with placeholders you must replace.
-   `trust-policy.json` — example trust policy; set the `sub` claim to your repo (repo:ORG/REPO:ref:refs/heads/\*).
-   `scripts/create-ci-role.sh` — helper script that replaces placeholders and creates the role/policy via AWS CLI.

## Quick steps

1. Create (or identify) an S3 bucket and DynamoDB table for Terraform state. Keep their names handy.
2. Register GitHub as an OIDC provider in your AWS account (example below).
3. Use `scripts/create-ci-role.sh` to create the role and attach the policy, or manually replace placeholders in `ci-iam-policy.json` and run the AWS CLI commands.

## Register GitHub OIDC provider (example)

```bash
aws iam create-open-id-connect-provider \
  --url https://token.actions.githubusercontent.com \
  --client-id-list sts.amazonaws.com \
  --thumbprint-list 6908a0f2f8b5d3b8f1c0b7f6f3f6b0b6f7a1a1a1
```

## Create the CI role using the helper script

```bash
# Usage: (env or args) ACCOUNT_ID TF_STATE_BUCKET DDB_TABLE LAMBDA_ARTIFACTS_BUCKET
ACCOUNT_ID=123456789012 TF_STATE_BUCKET=my-tfstate-bucket DDB_TABLE=my-locks LAMBDA_ARTIFACTS_BUCKET=my-artifacts-bucket \
  ./scripts/create-ci-role.sh
```

## Manual role creation (AWS CLI)

```bash
aws iam create-role --role-name omutwar-ci-role --assume-role-policy-document file://trust-policy.json
aws iam put-role-policy --role-name omutwar-ci-role --policy-name CIWorkflowPolicy --policy-document file://ci-iam-policy.json
```

## Notes and best practices

-   Replace `REPLACE_WITH_*` placeholders in `ci-iam-policy.json` with the actual bucket/table/account values when possible.
-   Scope S3 and DynamoDB ARNs to the exact resources rather than `*` where practical.
-   Keep `iam:PassRole` narrowly scoped to the CI role that needs it.
-   Use GitHub repository secrets for `TF_STATE_BUCKET`, `TF_STATE_KEY`, `TF_DYNAMODB_TABLE`, and `LAMBDA_ARTIFACTS_BUCKET`. Avoid long-lived AWS keys by using OIDC.

### Placeholder examples and quick substitution

The policy and trust files include placeholders you must replace before attaching the policy or creating the role. Example values:

-   `REPLACE_WITH_ACCOUNT_ID` => `123456789012`
-   `REPLACE_WITH_TF_STATE_BUCKET` => `omutwar-tfstate-us-east-1`
-   `REPLACE_WITH_DYNAMODB_TABLE` => `omutwar-tf-locks`
-   `REPLACE_WITH_REGION` => `us-east-1`
-   `REPLACE_WITH_DOCS_BUCKET` => `omutwar-docs-prod`
-   `REPLACE_WITH_LAMBDA_ARTIFACTS_BUCKET` => `omutwar-lambda-artifacts`

Use the provided helper to substitute and create the role (recommended):

```bash
# set env or pass args: ACCOUNT_ID TF_STATE_BUCKET DDB_TABLE LAMBDA_ARTIFACTS_BUCKET
ACCOUNT_ID=123456789012 TF_STATE_BUCKET=omutwar-tfstate-us-east-1 DDB_TABLE=omutwar-tf-locks \
  LAMBDA_ARTIFACTS_BUCKET=omutwar-lambda-artifacts ./scripts/create-ci-role.sh
```

Or perform substitutions in-place (example using `sed` to create local copies):

```bash
sed "s/REPLACE_WITH_ACCOUNT_ID/123456789012/g; s/REPLACE_WITH_TF_STATE_BUCKET/omutwar-tfstate-us-east-1/g; s/REPLACE_WITH_DYNAMODB_TABLE/omutwar-tf-locks/g" ci-iam-policy.json > ci-iam-policy.resolved.json
sed "s/REPLACE_WITH_ACCOUNT_ID/123456789012/g; s/REPLACE_WITH_OWNER/your-org/g; s/REPLACE_WITH_REPO=your-repo/g" trust-policy.json > trust-policy.resolved.json
aws iam create-role --role-name omutwar-ci-role --assume-role-policy-document file://trust-policy.resolved.json
aws iam put-role-policy --role-name omutwar-ci-role --policy-name CIWorkflowPolicy --policy-document file://ci-iam-policy.resolved.json
```

### Secrets required for CI workflows

-   `TF_STATE_BUCKET` — Terraform backend S3 bucket
-   `TF_STATE_KEY` — Terraform state key (e.g. `environments/multi-region/terraform.tfstate`)
-   `TF_DYNAMODB_TABLE` — DynamoDB lock table name
-   `TF_REGION` — AWS region for backend (e.g. `us-east-1`)
-   `LAMBDA_ARTIFACTS_BUCKET` — S3 bucket for lambda artifacts

Authentication options for GitHub Actions:

-   Recommended (OIDC): create the role with `trust-policy.json` and add its ARN to GitHub Secrets as `AWS_ROLE_TO_ASSUME`. The CI workflow will assume that role via OIDC.
-   Alternative (legacy): set `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` as repository secrets. Prefer OIDC when possible.

## CI IAM policy (GitHub Actions runner)

This repository includes a minimal IAM policy template for the CI runner used by Terraform and failover workflows.

File: `infrastructure/terraform/ci-iam-policy.json`

### Quick notes

-   Replace placeholders in the JSON before creating a role/user with this policy:

    -   `REPLACE_WITH_TF_STATE_BUCKET` — your Terraform S3 backend bucket name
    -   `REPLACE_WITH_DYNAMODB_TABLE` — your DynamoDB lock table name
    -   `REPLACE_WITH_REGION` and `REPLACE_WITH_ACCOUNT_ID` — for the DynamoDB ARN
    -   `REPLACE_WITH_DOCS_BUCKET` — (optional) S3 bucket used to host API docs

-   The policy grants the CI runner the following capabilities:

    -   Read/write access to the Terraform state S3 bucket and DynamoDB lock table (required for `terraform init/plan/apply`).
    -   `ecs:DescribeServices` and `ecs:UpdateService` so the failover workflow can scale services for testing.
    -   Route53 change/list/get permissions so the `modules/route53` workflow can create/update records if needed.
    -   Optional S3 permissions to deploy static docs (update `REPLACE_WITH_DOCS_BUCKET`).

### Least-privilege recommendations

-   Scope the S3 and DynamoDB ARNs to the specific resources instead of using `*`.
-   Create a dedicated IAM role for CI with this policy and allow your GitHub Actions workflow to assume it via OIDC.
-   Remove optional S3 docs permissions from the policy if you don't use CI to publish docs.

## Replace ACCOUNT_ID and repo placeholders before running

```bash
aws iam create-role --role-name omutwar-ci-role --assume-role-policy-document file://trust-policy.json
aws iam put-role-policy --role-name omutwar-ci-role --policy-name CIWorkflowPolicy --policy-document file://ci-iam-policy.json
```

## GitHub OIDC quick setup (recommended)

1. Create/register the GitHub OIDC provider in your AWS account (replace `REPLACE_WITH_ACCOUNT_ID`). Example:

```bash
aws iam create-open-id-connect-provider \
  --url https://token.actions.githubusercontent.com \
  --client-id-list sts.amazonaws.com \
  --thumbprint-list 6908a0f2f8b5d3b8f1c0b7f6f3f6b0b6f7a1a1a1
```
