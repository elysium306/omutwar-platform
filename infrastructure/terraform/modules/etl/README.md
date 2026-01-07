# ETL Module



Lightweight serverless ETL skeleton: S3 (raw + processed) + Lambda to process objects uploaded to `raw/incoming/` and write results to `processed/`.

Before `terraform apply`:

-   Package the lambda using `scripts/package-etl-lambda.sh` (outputs `services/etl/etl_package.zip` by default) and ensure the zip is uploaded to the artifacts S3 bucket used by CI.

Usage example (preferred — use S3 artifacts):

```hcl
module "etl" {
  source = "../../modules/etl"
  region = "us-east-1"
  artifact_bucket = var.lambda_artifacts_bucket
  artifact_key    = "lambda/etl/etl_package.zip"
}
