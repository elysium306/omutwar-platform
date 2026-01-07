# Route53 Module

Creates latency-based Route53 alias records that point at regional ALBs. Provide the ALB DNS name and zone ID for each target.

Usage example:

```hcl
module "global_dns" {
  source         = "../../modules/route53"
  hosted_zone_id = var.zone_id
  record_name    = var.record_name
  targets = [
    {
      name    = "us-east-1"
      dns     = module.us_east.alb_dns
      zone_id = module.us_east.alb_zone_id
      region  = "us-east-1"
    },
    {
      name    = "eu-west-1"
      dns     = module.eu_west.alb_dns
      zone_id = module.eu_west.alb_zone_id
      region  = "eu-west-1"
    },
  ]
}
```

Notes:
