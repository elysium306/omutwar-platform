output "sns_topic_arn" {
  description = "SNS topic ARN used for budget alerts"
  value       = aws_sns_topic.budget_alerts.arn
}

output "budget_name" {
  value = aws_budgets_budget.cost.name
}
