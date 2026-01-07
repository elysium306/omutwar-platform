terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

provider "aws" {
  alias  = "use1"
  region = "us-east-1"
}

provider "aws" {
  alias  = "euw1"
  region = "eu-west-1"
}

module "us_east" {
  source  = "../../modules/region-stack"
  providers = { aws = aws.use1 }
  region  = "us-east-1"
}

module "eu_west" {
  source  = "../../modules/region-stack"
  providers = { aws = aws.euw1 }
  region  = "eu-west-1"
}

output "us_east_bucket" {
  value = module.us_east.assets_bucket
}

output "eu_west_bucket" {
  value = module.eu_west.assets_bucket
}

output "us_east_alb" {
  value = module.us_east.alb_dns
}

output "eu_west_alb" {
  value = module.eu_west.alb_dns
}

output "us_east_ecs_cluster" {
  value = module.us_east.ecs_cluster
}

output "us_east_ecs_service" {
  value = module.us_east.ecs_service
}

output "eu_west_ecs_cluster" {
  value = module.eu_west.ecs_cluster
}

output "eu_west_ecs_service" {
  value = module.eu_west.ecs_service
}

module "global_dns" {
  source = "../../modules/route53"

  hosted_zone_id = var.zone_id
  record_name    = var.record_name
  targets = [
    { name = "us-east-1", dns = module.us_east.alb_dns, zone_id = module.us_east.alb_zone_id, region = "us-east-1" },
    { name = "eu-west-1", dns = module.eu_west.alb_dns, zone_id = module.eu_west.alb_zone_id, region = "eu-west-1" },
  ]
}

# Low-cost budget monitoring (single topic in us-east-1)
module "budget" {
  source = "../../modules/budget"
  providers = { aws = aws.use1 }

  budget_limit_amount = 20
  email_recipients     = var.budget_email_recipients
}

# Observability: create a small ALB 5xx alarm in each region and publish to the budget SNS topic
module "observability_us" {
  source = "../../modules/observability"
  providers = { aws = aws.use1 }

  alb_name      = module.us_east.alb_name
  sns_topic_arn = module.budget.sns_topic_arn
  threshold     = 5
}

module "observability_eu" {
  source = "../../modules/observability"
  providers = { aws = aws.euw1 }

  alb_name      = module.eu_west.alb_name
  sns_topic_arn = module.budget.sns_topic_arn
  threshold     = 5
}

# Lightweight ETL (serverless) - deploy in primary region only
module "etl" {
  source = "../../modules/etl"
  providers = { aws = aws.use1 }

  region = "us-east-1"
  # Ensure the lambda artifact is packaged and uploaded to S3 before apply.
  artifact_bucket = var.lambda_artifacts_bucket
  artifact_key    = "lambda/etl/etl_package.zip"
}

# Lightweight ML inference (serverless) - deploy in primary region as well
module "ml" {
  source = "../../modules/ml"
  providers = { aws = aws.use1 }

  region = "us-east-1"
  artifact_bucket = var.lambda_artifacts_bucket
  artifact_key    = "lambda/ml/ml_package.zip"
}
