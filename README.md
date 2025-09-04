STIG-Compliant Security Controls & Logging
To align with DoD STIGs and RMF requirements, we’ll embed controls across networking, compute, and logging layers.
🔐 Security Enhancements


Network Layer:
• 	Use  to enforce deny-by-default rules
• 	Explicitly block unused ports (e.g., SMB, RDP, ICMP) across VPCs
• 	Enable VPC Flow Logs with centralized CloudWatch or S3 destination
IAM & Access:
• 	Use least-privilege IAM roles for Terraform execution
• 	Enforce MFA for console access and CLI via IAM policy conditions
• 	Enable CloudTrail across all regions with log file validation
Encryption:
• 	Enable  for RDS, EBS, and S3 encryption
• 	Use  for VPN pre-shared keys and DB credentials


Logging & Monitoring:


resource "aws_cloudtrail" "main" {
  name                          = "global-trail"
  s3_bucket_name                = aws_s3_bucket.trail_logs.id
  include_global_service_events = true
  is_multi_region_trail         = true
  enable_log_file_validation    = true
  tags                          = var.tags
}

resource "aws_flow_log" "vpc_logs" {
  log_destination      = aws_cloudwatch_log_group.vpc_logs.arn
  traffic_type         = "ALL"
  vpc_id               = var.vpc_id
  log_destination_type = "cloud-watch-logs"
}
