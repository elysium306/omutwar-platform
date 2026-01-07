resource "aws_cloudwatch_metric_alarm" "alb_5xx" {
  alarm_name          = "${replace(var.alb_name, "/", "-")}-5xx-alarm"
  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = var.evaluation_periods
  metric_name         = "HTTPCode_Target_5XX_Count"
  namespace           = "AWS/ApplicationELB"
  period              = var.period
  statistic           = "Sum"
  threshold           = var.threshold
  alarm_actions       = [var.sns_topic_arn]
  alarm_description   = "Alarm when ALB target 5xx count exceeds threshold"
  dimensions = {
    LoadBalancer = var.alb_name
  }
  treat_missing_data = "notBreaching"
}
