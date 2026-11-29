#!/bin/bash

component=$1
environment=$2

dnf install ansible -y
LOG_DIR="/var/log/roboshop"
REPO_URL="https://github.com/amaranathk/ansible-roles-tf.git"
REPO_DIR="/opt/roboshop"
ANSIBLE_DIR="ansible-roles-tf"

mkdir -p $REPO_DIR
mkdir -p $LOG_DIR
touch ansible.log

cd $REPO_DIR

if [ -d $ANSIBLE_DIR ]; then

    cd $ANSIBLE_DIR
    git pull
else
    git clone $REPO_URL
    cd $ANSIBLE_DIR
fi

ansible-playbook -i inventory.ini -e component=$component environment=$environment main.yaml
