variable "fqdn" {
  type = string
}

variable "path" {
  type    = string
  default = "/health"
}

resource "aws_route53_health_check" "api_health" {
  fqdn              = var.fqdn
  type              = "HTTPS"
  resource_path     = var.path
  failure_threshold = 3
  request_interval  = 30
}

output "health_check_id" {
  value = aws_route53_health_check.api_health.id
}
