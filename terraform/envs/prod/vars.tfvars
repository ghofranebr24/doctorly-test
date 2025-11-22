# Environment Configuration
environment  = "prod"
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
