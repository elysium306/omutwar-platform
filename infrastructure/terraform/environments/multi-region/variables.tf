variable "zone_id" {
  description = "Route53 hosted zone id for the global record"
  type        = string
}

variable "record_name" {
  description = "FQDN to create for the global API (e.g. api.example.com)"
  type        = string
  default     = "api.example.com"
}

variable "budget_email_recipients" {
  description = "Email recipients for budget alerts"
  type        = list(string)
  default     = ["ops@example.com"]
}

variable "lambda_artifacts_bucket" {
  description = "S3 bucket where CI uploads packaged lambda artifacts"
  type        = string
  default     = ""
}
