output "website_url" {
  description = "Open this in your browser."
  value       = "${var.certificate_arn == "" ? "http" : "https"}://${module.web.alb_dns_name}"
}

output "alb_dns_name" {
  description = "Point your domain (CNAME/Alias) here."
  value       = module.web.alb_dns_name
}

output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "database_subnet_ids" {
  value = module.network.database_subnet_ids
}

output "nat_public_ips" {
  value = module.network.nat_public_ips
}

output "asg_name" {
  value = module.web.asg_name
}
