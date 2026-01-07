resource "aws_cloudwatch_dashboard" "overview" {
  dashboard_name = "${replace(var.alb_name, "/", "-")}-overview"
  dashboard_body = jsonencode({
    widgets = [
      {
        type = "metric"
        x = 0
        y = 0
        width = 12
        height = 6
        properties = {
          metrics = [
            ["AWS/ApplicationELB", "RequestCount", "LoadBalancer", var.alb_name],
            ["AWS/ApplicationELB", "HTTPCode_Target_5XX_Count", "LoadBalancer", var.alb_name]
          ]
          view = "timeSeries"
          stacked = false
          region = var.sns_topic_arn != "" ? substr(var.sns_topic_arn, 13, 9) : "us-east-1"
          title = "ALB Traffic & 5xx"
        }
      }
    ]
  })
}
