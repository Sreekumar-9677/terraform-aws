variable "name" {
  description = "Name prefix for all resources."
  type        = string
}

variable "alarm_email" {
  description = "Email that receives alarm notifications."
  type        = string
}

variable "alb_arn_suffix" {
  description = "ALB ARN suffix."
  type        = string
}

variable "target_group_arn_suffix" {
  description = "Target group ARN suffix."
  type        = string
}

variable "asg_name" {
  description = "Auto Scaling Group name."
  type        = string
}
