project     = "mysite"
environment = "stage"
region      = "ap-south-1"

alarm_email = "you@example.com"

# Network
vpc_cidr                = "10.20.0.0/16"
az_count                = 2
single_nat_gateway      = true
flow_log_retention_days = 90

# Web servers
instance_type = "t4g.nano"
architecture  = "arm64"
asg_min       = 2
asg_max       = 3
asg_desired   = 2

# Website: public Git repo with index.html at the root ("" = test page)
site_repo_url = ""
site_version  = "v1"

# HTTPS: ACM certificate ARN ("" = HTTP only, not for real production)
certificate_arn = ""

alb_deletion_protection = false
