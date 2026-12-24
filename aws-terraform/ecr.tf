resource "aws_ecr_repository" "catalogue" {
  name                 = "cartlane-catalogue"
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name = "cartlane-catalogue"
  }
}
# Allow ECS Fargate to pull Docker images from ECR
resource "aws_ecr_repository_policy" "ecs_pull" {
  repository = aws_ecr_repository.catalogue.name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowECSTaskImagePull"
        Effect = "Allow"

        Principal = {
          AWS = aws_iam_role.ecs_execution.arn
        }

        Action = [
          "ecr:BatchGetImage",
          "ecr:GetDownloadUrlForLayer"
        ]
      }
    ]
  })
}
