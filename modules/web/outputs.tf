output "alb_dns_name" {
  description = "Load balancer DNS name."
  value       = aws_lb.app.dns_name
}

output "alb_arn_suffix" {
  description = "Used by CloudWatch alarms."
  value       = aws_lb.app.arn_suffix
}

output "target_group_arn_suffix" {
  description = "Used by CloudWatch alarms."
  value       = aws_lb_target_group.app.arn_suffix
}

output "asg_name" {
  description = "Auto Scaling Group name."
  value       = aws_autoscaling_group.app.name
}
