output "records" {
  description = "Map of created Route53 record set identifiers to their generated fqdn"
  value = { for k, r in aws_route53_record.alias : k => r.fqdn }
}
