#!/bin/bash
# Here we are running everything as a super-user
# growing the /home volume for terraform purpose
growpart /dev/nvme0n1 4
lvextend -L +30G /dev/mapper/RootVG-homeVol
xfs_growfs /home

sudo yum install -y yum-utils
sudo yum-config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo yum -y install terraform
# sudo lvreduce -r -L 6G /dev/mapper/RootVG-rootVol

# creating databases
cd /home/ec2-user
git clone https://github.com/srikanth-suthari/terraform-dev-infra.git
chown ec2-user:ec2-user -R terraform-dev-infra
cd terraform-dev-infra/40-databases

# so we need to check for the state file using super-user only (Because we are running all the commands in this user-data using root user)
terraform init
terraform apply -auto-approve

# This will change the user from root to ec2-user and change the directory to terraform-dev-infra then execute the terraform init and apply commands
# su - ec2-user -c "cd /home/ec2-user/terraform-dev-infra/40-databases && terraform init && terraform apply       -auto-approve"