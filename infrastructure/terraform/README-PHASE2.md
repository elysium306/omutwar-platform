# Phase 2 — Multi-region Deployment (scaffold)

This folder contains example Terraform modules and an example `environments/multi-region` configuration to deploy region-specific stacks in `us-east-1` and `eu-west-1`.

What is included:

-   `modules/region-stack` — example module that creates an S3 bucket per region (placeholder for region resources).
-   `modules/route53` — placeholder module for Route53 records (geolocation/latency).
-   `modules/healthcheck` — Route53 health check resource stub.
-   `environments/multi-region/main.tf` — example showing provider aliases and module instantiation in two regions.

Next steps to make this production-ready:

1. Replace placeholder resources with your real infra (API Gateway, Lambda, CloudFront, etc.).
2. Add state backend (recommended: S3 + DynamoDB for locking) per environment and per region.
3. Implement `modules/route53` to create latency-based or geolocation records that point to regional CloudFront distributions or ALBs.
4. Add automated cross-region integration tests (see `scripts/cross-region-validate.sh`).
5. Add CI/CD to plan/apply with appropriate role credentials per environment.

## Quickstart: run locally

1. Create an S3 bucket and DynamoDB table for Terraform state locking.
2. Run `terraform init` pointing to your backend (use the example backend template):

```bash
cd infrastructure/terraform/environments/multi-region
terraform init \
	-backend-config="bucket=YOUR_TFSTATE_BUCKET" \
	-backend-config="key=multi-region/terraform.tfstate" \
	-backend-config="region=YOUR_TF_REGION" \
	-backend-config="dynamodb_table=YOUR_DDB_TABLE"
```

3. Create a `terraform.tfvars` based on `terraform.tfvars.example` and run:

```bash
terraform plan -var-file=terraform.tfvars
```

## CI requirements

Set the following GitHub Secrets for the workflow to run:

-   `AWS_ACCESS_KEY_ID`
-   `AWS_SECRET_ACCESS_KEY`
-   `TF_REGION` (e.g., `us-east-1`)
-   `TF_STATE_BUCKET` (S3 bucket name)
-   `TF_STATE_KEY` (state key/path, e.g., `multi-region/terraform.tfstate`)
-   `TF_DYNAMODB_TABLE` (DynamoDB lock table name)
