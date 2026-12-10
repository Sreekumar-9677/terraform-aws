variable "name" {
  description = "Name prefix for all resources."
  type        = string
}

variable "project" {
  description = "Project name (used on the default web page)."
  type        = string
}

variable "tags" {
  description = "Tags applied to instances and volumes launched by the Auto Scaling Group."
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC to deploy into."
  type        = string
}

variable "public_subnet_ids" {
  description = "Subnets for the load balancer."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Subnets for the web servers."
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance size."
  type        = string
  default     = "t4g.nano"
}

variable "architecture" {
  description = "arm64 (t4g.*) or x86_64 (t3.*)."
  type        = string
  default     = "arm64"

  validation {
    condition     = contains(["arm64", "x86_64"], var.architecture)
    error_message = "architecture must be arm64 or x86_64."
  }
}

variable "asg_min" {
  description = "Minimum number of servers."
  type        = number
  default     = 2
}

variable "asg_max" {
  description = "Maximum number of servers."
  type        = number
  default     = 4
}

variable "asg_desired" {
  description = "Initial number of servers."
  type        = number
  default     = 2
}

variable "app_port" {
  description = "Port nginx listens on."
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Path used by the load balancer health check."
  type        = string
  default     = "/health"
}

variable "site_repo_url" {
  description = "Public Git repo with the website (index.html at root). Empty = test page."
  type        = string
  default     = ""
}

variable "site_version" {
  description = "Change this value to redeploy the site on all servers."
  type        = string
  default     = "v1"
}

variable "certificate_arn" {
  description = "ACM certificate ARN for HTTPS. Empty = HTTP only."
  type        = string
  default     = ""

  validation {
    condition     = var.certificate_arn == "" || can(regex("^arn:aws[a-z-]*:acm:", var.certificate_arn))
    error_message = "certificate_arn must be empty or a valid ACM certificate ARN."
  }
}

variable "alb_deletion_protection" {
  description = "Protect the load balancer from accidental deletion."
  type        = bool
  default     = true
}
