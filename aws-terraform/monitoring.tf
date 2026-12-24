# ==========================================
# CartLane - AWS CloudWatch Monitoring
# Region: us-east-2
# SNS Topic: adhavan-mk-sns
# ==========================================

locals {
  cartlane_sns_topic_arn = "arn:aws:sns:us-east-2:457553344094:adhavan-mk-sns"
}


# ==========================================
# 1. ECS CPU Utilization Alarm
# ==========================================

resource "aws_cloudwatch_metric_alarm" "ecs_cpu" {

  alarm_name        = "cartlane-high-cpu"
  alarm_description = "Alert when CartLane ECS CPU utilization exceeds 80 percent"

  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2

  metric_name = "CPUUtilization"
  namespace   = "AWS/ECS"

  period    = 300
  statistic = "Average"
  threshold = 80

  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.app.name
  }

  treat_missing_data = "notBreaching"

  alarm_actions = [
    local.cartlane_sns_topic_arn
  ]

  actions_enabled = true
}


# ==========================================
# 2. ECS Memory Utilization Alarm
# ==========================================

resource "aws_cloudwatch_metric_alarm" "ecs_memory" {

  alarm_name        = "cartlane-high-memory"
  alarm_description = "Alert when CartLane ECS memory utilization exceeds 80 percent"

  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2

  metric_name = "MemoryUtilization"
  namespace   = "AWS/ECS"

  period    = 300
  statistic = "Average"
  threshold = 80

  dimensions = {
    ClusterName = aws_ecs_cluster.main.name
    ServiceName = aws_ecs_service.app.name
  }

  treat_missing_data = "notBreaching"

  alarm_actions = [
    local.cartlane_sns_topic_arn
  ]

  actions_enabled = true
}


# ==========================================
# 3. ALB Unhealthy Targets Alarm
# ==========================================

resource "aws_cloudwatch_metric_alarm" "alb_unhealthy" {

  alarm_name        = "cartlane-unhealthy-targets"
  alarm_description = "Alert when CartLane ALB detects unhealthy targets"

  comparison_operator = "GreaterThanOrEqualToThreshold"
  evaluation_periods  = 1

  metric_name = "UnHealthyHostCount"
  namespace   = "AWS/ApplicationELB"

  period    = 60
  statistic = "Maximum"
  threshold = 1

  dimensions = {
    LoadBalancer = aws_lb.app.arn_suffix
    TargetGroup  = aws_lb_target_group.app.arn_suffix
  }

  treat_missing_data = "notBreaching"

  alarm_actions = [
    local.cartlane_sns_topic_arn
  ]

  actions_enabled = true
}

