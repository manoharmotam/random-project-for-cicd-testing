#!/usr/bin/env bash

set -euo pipefail

dnf update -y
dnf install python3-pip -y

python3 -m pip install ansible boto3 botocore

cd /home/ec2-user/
git clone https://github.com/manoharmotam/random-project-for-cicd-testing.git
cd random-project-for-cicd-testing/ansible

ansible-inventory -i aws_ec2.yml --graph