#!/bin/bash

echo ".........----------------#################._.-.-Setting-UP-User-.-._.#################----------------........."
useradd -m -s /bin/bash testuser
echo "testuser ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/testuser
chmod 440 /etc/sudoers.d/testuser
mkdir -p /home/testuser/.ssh
chmod 700 /home/testuser/.ssh
cp /home/ubuntu/.ssh/authorized_keys /home/testuser/.ssh/authorized_keys
chmod 600 /home/testuser/.ssh/authorized_keys
chown -R testuser:testuser /home/testuser/.ssh
systemctl restart sshd

echo ".........----------------#################._.-.-INSTALL-AWS-CLI.-._.#################----------------........."
sudo apt install unzip -y
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
sudo unzip awscliv2.zip
sudo ./aws/install -i /usr/local/aws-cli -b /usr/local/bin

echo ".........----------------#################._.-.-INSTALL-CloudWatch-Agent.-._.#################----------------........."
wget https://amazoncloudwatch-agent.s3.amazonaws.com/ubuntu/amd64/latest/amazon-cloudwatch-agent.deb
sudo dpkg -i -E ./amazon-cloudwatch-agent.deb
