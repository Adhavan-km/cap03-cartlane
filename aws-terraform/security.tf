
# ALB Security Group
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}
resource "aws_security_group" "alb" {
  name        = "cartlane-alb-sg"
  description = "Allow HTTPS traffic from approved IP"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "HTTP from allowed IP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["${trimspace(data.http.my_ip.response_body)}/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cartlane-alb-sg"
  }
}

# ECS Security Group
resource "aws_security_group" "ecs" {
  name        = "cartlane-ecs-sg"
  description = "Allow application traffic only from ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    description     = "Application traffic from ALB"
    from_port       = 8080
    to_port         = 8080
    protocol        = "tcp"
    security_groups = [aws_security_group.alb.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "cartlane-ecs-sg"
  }
}
