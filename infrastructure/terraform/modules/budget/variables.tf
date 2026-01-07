variable "budget_name" {
  description = "Name of the cost budget"
  type        = string
  default     = "omutwar-monthly-cost"
}

variable "budget_limit_amount" {
  description = "Monthly budget limit in USD"
  type        = number
  default     = 20
}

variable "email_recipients" {
  description = "List of email addresses to notify when budget thresholds are exceeded"
  type        = list(string)
  default     = []
}

variable "time_unit" {
  description = "Time unit for the budget (MONTHLY, QUARTERLY, ANNUALLY)"
  type        = string
  default     = "MONTHLY"
}
