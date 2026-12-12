#!/usr/bin/env bash

set -euo pipefail

#update repo's and install the ansible and it's dependencies
dnf update -y
dnf install python3-pip python3-boto3 ansible-core git -y

#install the amazon galaxy collection
mkdir -p /usr/share/ansible/collections
ansible-galaxy collection install amazon.aws -p /usr/share/ansible/collections


#copy and move into the git repository folder
cd /home/ec2-user/
git clone https://github.com/manoharmotam/random-project-for-cicd-testing.git
cd random-project-for-cicd-testing/ansible

sleep 5
#ensuring the jenkins inventory is detected and displayed
ansible-inventory -i aws_ec2.yml --graph

#creating the key file for controller to manage the jenkins infra
sudo -u ec2-user mkdir -p /home/ec2-user/.ssh
sudo -u ec2-user chmod 700 /home/ec2-user/.ssh
sudo -u ec2-user ssh-keygen -t ed25519 -f /home/ec2-user/.ssh/controller -C ansible-controller -N ""
sudo -u ec2-user ssh-add /home/ec2-user/.ssh/controller
