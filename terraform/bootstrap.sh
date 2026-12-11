#!/usr/bin/env bash

set -euo pipefail

sudo dnf update -y
sudo dnf install python3-pip python3-boto3 ansible-core git -y

ansible-galaxy collection install amazon.aws

# python3 -m pip install ansible boto3 botocore

cd /home/ec2-user/
git clone https://github.com/manoharmotam/random-project-for-cicd-testing.git
cd random-project-for-cicd-testing/ansible

ansible-inventory -i aws_ec2.yml --graph