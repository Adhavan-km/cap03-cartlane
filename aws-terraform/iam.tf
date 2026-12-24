# Trust policy for ECS tasks
data "aws_iam_policy_document" "ecs_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["ecs-tasks.amazonaws.com"]
    }
  }
}

# ECS Task Execution Role
resource "aws_iam_role" "ecs_execution" {
  name = "cartlane-ecs-execution-role"

  assume_role_policy = data.aws_iam_policy_document.ecs_assume_role.json
}

# Attach ECS execution policy
resource "aws_iam_role_policy_attachment" "ecs_execution" {
  role = aws_iam_role.ecs_execution.name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

# ECS Task Role
resource "aws_iam_role" "ecs_task" {
  name = "cartlane-ecs-task-role"

  assume_role_policy = data.aws_iam_policy_document.ecs_assume_role.json
}
