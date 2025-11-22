variable "environment" {
  description = "Environment name (dev, prod)"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource naming"
  type        = string
  default     = "doctorly-demo"
}

variable "aws_region" {
  description = "AWS region where resources will be created"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}

variable "key_name" {
  description = "Name of the SSH key pair for EC2 access"
  type        = string
}

variable "root_volume_size" {
  description = "Size of the root volume in GB"
  type        = number
  default     = 30
}

# Network Variables
variable "vpc_id" {
  description = "VPC ID where EC2 instance will be launched"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID where EC2 instance will be launched"
  type        = string
}

variable "allowed_ssh_cidr_blocks" {
  description = "CIDR blocks allowed to SSH into the instance"
  type        = list(string)
  default     = ["0.0.0.0/0"] # Just for testing - Restrict for Production
}

# Ansible Configuration Variables
variable "playbook_repo_url" {
  description = "Git repository URL containing the Ansible playbook"
  type        = string
  default     = ""
}

variable "playbook_path" {
  description = "Path to the Ansible playbook within the repository"
  type        = string
  default     = "ansible/playbook.yml"
}
