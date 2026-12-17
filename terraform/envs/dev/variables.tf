variable "project" {
  description = "The name of the project"
  type        = string
  default     = "demo"
}

variable "region" {
  description = "The AWS region to deploy resources"
  type        = string
  default     = "us-east-2"
}

variable "image_tag" {
  description = "The tag of the Docker image to deploy (Git SHA)"
  type        = string
  default     = "latest"
}

variable "vpc_id" {
  description = "The ID of the VPC to deploy resources"
  type        = string
}

variable "public_subnet_ids" {
  description = "The IDs of the subnets to deploy resources"
  type        = list(string)
}