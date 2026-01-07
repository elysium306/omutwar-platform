locals {
  targets_map = { for t in var.targets : t.name => t }
}

resource "aws_route53_record" "alias" {
  for_each = local.targets_map

  zone_id = var.hosted_zone_id
  name    = var.record_name
  type    = "A"
  set_identifier = each.key

  alias {
    name                   = each.value.dns
    zone_id                = each.value.zone_id
    evaluate_target_health = var.evaluate_target_health
  }

  # latency routing by region
  dynamic "latency_routing_policy" {
    for_each = var.routing_policy == "latency" ? [1] : []
    content {
      region = each.value.region
    }
  }

  lifecycle {
    create_before_destroy = true
  }
}
variable "zone_id" {
  type = string
}

variable "record_name" {
  type = string
}

variable "type" {
  type    = string
  default = "A"
}

/*
This module is a placeholder for Route53 geolocation or latency-based routing records.
Implement provider aliasing and alias/weighted/geo records as needed.
*/

resource "aws_route53_record" "placeholder" {
  zone_id = var.zone_id
  name    = var.record_name
  type    = var.type
  ttl     = 300
  records = ["127.0.0.1"]
}

output "record_fqdn" {
  value = aws_route53_record.placeholder.fqdn
}
