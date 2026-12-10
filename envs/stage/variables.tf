variable "project" {
  description = "Project name."
  type        = string
}

variable "environment" {
  description = "Environment name."
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "environment must be one of: dev, stage, prod."
  }
}

variable "region" {
  description = "AWS region."
  type        = string
  default     = "ap-south-1"
}

variable "extra_tags" {
  description = "Additional tags for all resources."
  type        = map(string)
  default     = {}
}

# Network
variable "vpc_cidr" {
  type = string
}

variable "az_count" {
  type    = number
  default = 3
}

variable "single_nat_gateway" {
  type    = bool
  default = false
}

variable "flow_log_retention_days" {
  type    = number
  default = 365
}

# Web
variable "instance_type" {
  type    = string
  default = "t4g.nano"
}

variable "architecture" {
  type    = string
  default = "arm64"
}

variable "asg_min" {
  type    = number
  default = 2
}

variable "asg_max" {
  type    = number
  default = 4
}

variable "asg_desired" {
  type    = number
  default = 2
}

variable "app_port" {
  type    = number
  default = 80
}

variable "health_check_path" {
  type    = string
  default = "/health"
}

variable "site_repo_url" {
  type    = string
  default = ""
}

variable "site_version" {
  type    = string
  default = "v1"
}

variable "certificate_arn" {
  type    = string
  default = ""
}

variable "alb_deletion_protection" {
  type    = bool
  default = true
}

# Monitoring
variable "alarm_email" {
  type = string
}
