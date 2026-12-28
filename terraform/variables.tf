variable "project_name" {
  description = "Name of the Week 5 cloud project"
  type        = string
  default     = "week5-secure-app"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}
