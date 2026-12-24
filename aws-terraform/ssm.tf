resource "aws_ssm_parameter" "last_successful_image" {
  name        = "/cartlane/aws/last-successful-image"
  description = "Last successfully deployed CartLane image"
  type        = "String"
  value       = "adhavankm/cartlane-catalogue:1.0"

  lifecycle {
    ignore_changes = [value]
  }

  tags = {
    Name = "cartlane-last-successful-image"
  }
}
