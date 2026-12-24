variable "aws_region" {
  default = "us-east-2"
}

variable "project_name" {
  default = "cartlane-catalogue"
}

variable "container_port" {
  default = 8080
}

variable "image_uri" {
  type = string
}
