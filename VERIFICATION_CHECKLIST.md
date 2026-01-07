# Verification & Demo Checklist

Minimum checks to mark the portfolio as production-ready (low-cost path):

-   [ ] `/api/openapi.yaml` is served and Swagger UI loads locally and via S3.
-   [ ] Multi-region infra deployed: ALB DNS in `us-east-1` and `eu-west-1`.
-   [ ] Route53 latency records created and resolve to ALBs.
-   [ ] Cross-region validation workflow passes (latency < 0.5s or acceptable).
-   [ ] Failover test executed (ECS primary scaled to 0) and traffic shifts to secondary.
-   [ ] Budget alert created and email subscription confirmed.
-   [ ] CloudWatch alarm for ALB 5xx exists and notifies SNS on threshold.
-   [ ] ETL packaged, deployed; uploading a file to `raw/incoming/` results in processed object in `processed/`.
-   [ ] ML inference endpoint responds with a 200 on sample input.
-   [ ] Platform DynamoDB table exists for API keys (PAY_PER_REQUEST).
-   [ ] CI workflows (lint/validate/plan, tfsec) run on PRs.

Runbook notes:

-   Keep budgets low (default $20/month) and monitor SNS email confirmations.
-   Use GitHub OIDC for CI credentials; avoid long-lived IAM keys.
