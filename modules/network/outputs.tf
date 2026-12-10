output "vpc_id" {
  description = "VPC ID."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "VPC CIDR block."
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs."
  value       = [for s in aws_subnet.public : s.id]
}

output "private_subnet_ids" {
  description = "Private subnet IDs."
  value       = [for s in aws_subnet.private : s.id]
}

output "database_subnet_ids" {
  description = "Database subnet IDs."
  value       = [for s in aws_subnet.database : s.id]
}

output "nat_public_ips" {
  description = "NAT gateway public IPs (for allow-listing)."
  value       = [for e in aws_eip.nat : e.public_ip]
}
