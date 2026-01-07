resource "aws_sns_topic" "budget_alerts" {
  name = "${var.budget_name}-alerts"
}

resource "aws_sns_topic_subscription" "emails" {
  count = length(var.email_recipients)
  topic_arn = aws_sns_topic.budget_alerts.arn
  protocol  = "email"
  endpoint  = var.email_recipients[count.index]
}

resource "aws_budgets_budget" "cost" {
  name              = var.budget_name
  budget_type       = "COST"
  limit_amount      = tostring(var.budget_limit_amount)
  limit_unit        = "USD"
  time_unit         = var.time_unit

  notification {
    comparison_operator = "GREATER_THAN"
    notification_type   = "FORECASTED"
    threshold           = 100
    threshold_type      = "PERCENTAGE"

    subscriber {
      subscription_type = "SNS"
      address           = aws_sns_topic.budget_alerts.arn
    }
  }
}
