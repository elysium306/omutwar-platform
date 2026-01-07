variable "alb_name" {
  description = "ALB name (e.g. app/my-alb/xxxxxxxx)"
  type        = string
}

variable "sns_topic_arn" {
  description = "SNS topic ARN to publish alarms to"
  type        = string
}

variable "threshold" {
  description = "Threshold for 5xx errors (sum over period)"
  type        = number
  default     = 5
}

variable "period" {
  description = "Alarm period in seconds"
  type        = number
  default     = 300
}

variable "evaluation_periods" {
  description = "Number of periods to evaluate"
  type        = number
  default     = 1
}
