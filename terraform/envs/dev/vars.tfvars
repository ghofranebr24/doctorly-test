# Environment Configuration
environment  = "dev"
project_name = "doctorly-demo"

aws_region = "eu-central-1"

# EC2 Configuration
instance_type     = "t3.medium"
key_name          = "ghofrane-key-pair"
root_volume_size  = 30

# Network Configuration
vpc_id    = "vpc-xxxxxx"  # Replace with a correct VPC ID
subnet_id = "subnet-xxxxxx"  # Replace with a correct Subnet ID

# Security Configuration
allowed_ssh_cidr_blocks = ["0.0.0.0/0"]  # Testing purposes only; restrict in production

# Ansible Configuration
playbook_repo_url = "https://github.com/xxxxxx/xxxxxx.git"
playbook_path     = "ansible/playbook.yml"

# Monitoring Configuration
enable_detailed_monitoring   = true
enable_cloudwatch_logs       = true
enable_cloudwatch_dashboard  = true
log_retention_days           = 7
alert_email                  = "your-email@example.com"  # Replace with your email
