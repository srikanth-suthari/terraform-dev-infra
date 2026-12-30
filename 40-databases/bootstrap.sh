# #/bin/bash
component=$1
environment=$2
dnf install ansible -y
#ansible-pull -U https://github.com/daws-86s/ansible-roboshop-roles-tf.git -e component=$component main.yaml
# git clone ansible-playbook
# cd ansible-playbook
# ansible-playbook -i inventory main.yaml

# All this will happen inside the target servers like mongodb, redis, rabbitmq and mysql
# this repo will be cloned inside each server
REPO_URL=https://github.com/srikanth-suthari/ansible-roles-tf.git
# the repo will will be cloned inside this directory
REPO_DIR=/opt/roboshop/ansible
# A specific directory to store
ANSIBLE_DIR=ansible-roles-tf

mkdir -p $REPO_DIR
mkdir -p /var/log/roboshop/
touch ansible.log

cd $REPO_DIR

# check if ansible repo is already cloned or not
# if the repo is cloned earlier then it will go into that dir and pull the recent changes
# if the repo is not cloned then it will clone the repo into /opt/roboshop/ansible and cd into it and run the commands

if [ -d $ANSIBLE_DIR ]; then

    cd $ANSIBLE_DIR
    git pull
else
    git clone $REPO_URL
    cd $ANSIBLE_DIR
fi

ansible-playbook -e component=$component -e env=$environment main.yaml