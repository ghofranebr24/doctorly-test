#!/bin/bash
set -e

# Update system packages
echo "Updating system packages..."
apt-get update
apt-get upgrade -y

# Install required dependencies
echo "Installing dependencies..."
apt-get install -y software-properties-common git python3 python3-pip curl wget

# Installing Ansible
echo "Installing Ansible..."
apt-add-repository --yes --update ppa:ansible/ansible
apt-get install -y ansible

ansible --version

# create working directory
mkdir -p /opt/ansible
cd /opt/ansible

# clone the Ansible playbook repository if URL is there
%{ if playbook_repo_url != "" }
echo "Cloning Ansible playbook repository..."
git clone ${playbook_repo_url} /opt/ansible/repo
cd /opt/ansible/repo

# execute the Ansible playbook
echo "Executing Ansible playbook..."
ansible-playbook ${playbook_path} -i "localhost," --connection=local

%{ else }

# create a simple test playbook if no repo URL is there
echo "Creating test playbook..."
cat > /opt/ansible/test-playbook.yml <<'EOF'
---
- name: Test Ansible Installation
  hosts: localhost
  connection: local
  become: yes
  tasks:
    - name: Ensure Docker is installed
      apt:
        name:
          - docker.io
          - docker-compose
        state: present
        update_cache: yes

    - name: Ensure Docker service is running
      service:
        name: docker
        state: started
        enabled: yes

    - name: Add ubuntu user to docker group
      user:
        name: ubuntu
        groups: docker
        append: yes

    - name: Display success message
      debug:
        msg: "Ansible installation and configuration completed successfully!"
EOF

# Run the test playbook
ansible-playbook /opt/ansible/test-playbook.yml

%{ endif }
echo "Setup completed successfully!"
