#!/bin/bash

echo ".........----------------#################._.-.-SETTING-UP-USER-.-._.#################----------------........."
useradd -m -s /bin/bash testuser
echo "testuser ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/testuser
chmod 440 /etc/sudoers.d/testuser
mkdir -p /home/testuser/.ssh
chmod 700 /home/testuser/.ssh
cp /home/ubuntu/.ssh/authorized_keys /home/testuser/.ssh/authorized_keys
chmod 600 /home/testuser/.ssh/authorized_keys
chown -R testuser:testuser /home/testuser/.ssh
systemctl restart sshd

sudo -i -u testuser bash << 'EOF'
export AWS_REGION="ap-northeast-1"
export AWS_ACCOUNT_ID="111122223333"
export ECR_REGISTRY="${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com"
export KARPENTER_VERSION="1.8.2"
export KARPENTER_NAMESPACE="karpenter"
export K8S_VERSION="1.34.0"
export WEB_CLUSTER_NAME="eks-web-test-stg-an1-01"
export WAS_CLUSTER_NAME="eks-was-test-stg-an1-01"
export WEB_CONTEXT="web-stg"
export WAS_CONTEXT="was-stg"
export WEB_KARPENTER_ROLE="EKSWEBClusterKarpenterRole"
export WAS_KARPENTER_ROLE="EKSWASClusterKarpenterRole"


echo ".........----------------#################._.-.-INSTALL-AWS-CLI.-._.#################----------------........."
sudo apt install unzip -y
curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
unzip awscliv2.zip
sudo ./aws/install -i /usr/local/aws-cli -b /usr/local/bin
rm -rf aws awscliv2.zip


echo ".........----------------#################._.-.-INSTALL-Docker.-._.#################----------------........."
sudo apt-get update -y
sudo apt-get install ca-certificates curl -y
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}") stable" | \
  sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
sudo apt-get update -y
sudo apt-get install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo usermod -aG docker testuser
newgrp docker
aws ecr create-repository --repository-name karpenter/controller --region ${AWS_REGION}
aws ecr get-login-password --region ${AWS_REGION} | \
  docker login --username AWS --password-stdin ${ECR_REGISTRY}
docker pull public.ecr.aws/karpenter/controller:${KARPENTER_VERSION}
docker tag \
  public.ecr.aws/karpenter/controller:${KARPENTER_VERSION} \
  ${ECR_REGISTRY}/karpenter/controller:${KARPENTER_VERSION}
docker push ${ECR_REGISTRY}/karpenter/controller:${KARPENTER_VERSION}


echo ".........----------------#################._.-.-INSTALL-KUBECTL.-._.#################----------------........."
cd /tmp
curl -LO https://dl.k8s.io/release/v${K8S_VERSION}/bin/linux/amd64/kubectl
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
chmod +x kubectl
mkdir -p ~/.local/bin
mv ./kubectl ~/.local/bin/kubectl


echo ".........----------------#################._.-.-INSTALL-HELM.-._.#################----------------........."
sudo apt-get install curl gpg apt-transport-https --yes
curl -fsSL https://packages.buildkite.com/helm-linux/helm-debian/gpgkey | gpg --dearmor | sudo tee /usr/share/keyrings/helm.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/helm.gpg] https://packages.buildkite.com/helm-linux/helm-debian/any/ any main" | sudo tee /etc/apt/sources.list.d/helm-stable-debian.list
sudo apt-get update
sudo apt-get install helm


echo ".........----------------#################._.-.-SETTING-UP-KUBECONFIG.-._.#################----------------........."
aws sts get-caller-identity
aws eks update-kubeconfig --region ${AWS_REGION} --name ${WEB_CLUSTER_NAME} --alias ${WEB_CONTEXT}
aws eks update-kubeconfig --region ${AWS_REGION} --name ${WAS_CLUSTER_NAME} --alias ${WAS_CONTEXT}


echo ".........----------------#################._.-.-INSTALL-KARPENTER.-._.#################----------------........."
helm upgrade --kube-context=${WEB_CONTEXT} --install karpenter oci://public.ecr.aws/karpenter/karpenter \
    --version "${KARPENTER_VERSION}" \
    --namespace "${KARPENTER_NAMESPACE}" \
    --create-namespace \
    --set "settings.clusterName=${WEB_CLUSTER_NAME}" \
    --set "settings.isolatedVPC=true" \
    --set "controller.image.repository=${ECR_REGISTRY}/karpenter/controller" \
    --set "controller.image.tag=${KARPENTER_VERSION}" \
    --set "controller.image.digest=" \
    --set "dnsPolicy=Default" \
    --set "controller.resources.requests.cpu=1" \
    --set "controller.resources.requests.memory=1Gi" \
    --set "controller.resources.limits.cpu=1" \
    --set "controller.resources.limits.memory=1Gi" \
    --set "serviceAccount.annotations.eks\.amazonaws\.com/role-arn=arn:aws:iam::${AWS_ACCOUNT_ID}:role/${WEB_KARPENTER_ROLE}" \
    --wait --debug --atomic --timeout=3m


helm upgrade --kube-context=${WAS_CONTEXT} --install karpenter oci://public.ecr.aws/karpenter/karpenter \
  --version "${KARPENTER_VERSION}" \
  --namespace "${KARPENTER_NAMESPACE}" \
  --create-namespace \
  --set "settings.clusterName=${WAS_CLUSTER_NAME}" \
  --set "settings.isolatedVPC=true" \
  --set "controller.image.repository=${ECR_REGISTRY}/karpenter/controller" \
  --set "controller.image.tag=${KARPENTER_VERSION}" \ 
  --set "controller.image.digest=" \
  --set "dnsPolicy=Default" \
  --set "controller.resources.requests.cpu=1" \
  --set "controller.resources.requests.memory=1Gi" \
  --set "controller.resources.limits.cpu=1" \
  --set "controller.resources.limits.memory=1Gi" \
  --set "serviceAccount.annotations.eks\.amazonaws\.com/role-arn=arn:aws:iam::${AWS_ACCOUNT_ID}:role/${WAS_KARPENTER_ROLE}" \
  --wait --debug --atomic --timeout=3m


  
cat <<INNEREOF | envsubst | kubectl apply --context=${WEB_CONTEXT} -f  -
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: system
spec:
  template:
    metadata:
      labels:
        node-type: system
    spec:
      nodeClassRef:
        group: karpenter.k8s.aws
        kind: EC2NodeClass
        name: system
      requirements:
        - key: kubernetes.io/arch
          operator: In
          values: ["amd64"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["on-demand"]
  disruption:
    consolidationPolicy: WhenEmptyOrUnderutilized
    consolidateAfter: 3m
---
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: system
spec:
  amiSelectorTerms:
    - alias: al2023@latest
  instanceProfile: "EKSNodeRoleProfile"
  subnetSelectorTerms:
    - tags:
       karpenter.sh/discovery: "${WEB_CLUSTER_NAME}"
  securityGroupSelectorTerms:
    - tags:
        aws:eks:cluster-name: "${WEB_CLUSTER_NAME}"
  blockDeviceMappings:
    - deviceName: /dev/xvda
      ebs:
        volumeSize: 120Gi
        volumeType: gp3
        encrypted: true
        deleteOnTermination: true
---
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: workload
spec:
  template:
    metadata:
      labels:
        node-type: workload
    spec:
      nodeClassRef:
        group: karpenter.k8s.aws
        kind: EC2NodeClass
        name: workload
      requirements:
        - key: kubernetes.io/arch
          operator: In
          values: ["amd64"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["on-demand"]
  disruption:
    consolidationPolicy: WhenEmptyOrUnderutilized
    consolidateAfter: 3m
---
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: workload
spec:
  amiSelectorTerms:
    - alias: al2023@latest
  instanceProfile: "EKSNodeRoleProfile"
  subnetSelectorTerms:
    - tags:
        karpenter.sh/discovery: "${WEB_CLUSTER_NAME}"
  securityGroupSelectorTerms:
    - tags:
        aws:eks:cluster-name: "${WEB_CLUSTER_NAME}"
  blockDeviceMappings:
    - deviceName: /dev/xvda
      ebs:
        volumeSize: 120Gi 
        volumeType: gp3
        encrypted: true
        deleteOnTermination: true
INNEREOF


cat <<INNEREOF | envsubst | kubectl apply --context=${WAS_CONTEXT} -f  -
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: system
spec:
  template:
    metadata:
      labels:
        node-type: system
    spec:
      nodeClassRef:
        group: karpenter.k8s.aws
        kind: EC2NodeClass
        name: system
      requirements:
        - key: kubernetes.io/arch
          operator: In
          values: ["amd64"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["on-demand"]
  disruption:
    consolidationPolicy: WhenEmptyOrUnderutilized
    consolidateAfter: 3m
---
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: system
spec:
  amiSelectorTerms:
    - alias: al2023@latest
  instanceProfile: "EKSNodeRoleProfile"
  subnetSelectorTerms:
    - tags:
        karpenter.sh/discovery: "${WAS_CLUSTER_NAME}"
  securityGroupSelectorTerms:
    - tags:
        aws:eks:cluster-name: "${WAS_CLUSTER_NAME}"
  blockDeviceMappings:
    - deviceName: /dev/xvda
      ebs:
        volumeSize: 120Gi
        volumeType: gp3
        encrypted: true
        deleteOnTermination: true
---
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: workload
spec:
  template:
    metadata:
      labels:
        node-type: workload
    spec:
      nodeClassRef:
        group: karpenter.k8s.aws
        kind: EC2NodeClass
        name: workload
      requirements:
        - key: kubernetes.io/arch
          operator: In
          values: ["amd64"]
        - key: karpenter.sh/capacity-type
          operator: In
          values: ["on-demand"]
  disruption:
    consolidationPolicy: WhenEmptyOrUnderutilized
    consolidateAfter: 3m
---
apiVersion: karpenter.k8s.aws/v1
kind: EC2NodeClass
metadata:
  name: workload
spec:
  amiSelectorTerms:
    - alias: al2023@latest
  instanceProfile: "EKSNodeRoleProfile"
  subnetSelectorTerms:
    - tags:
        karpenter.sh/discovery: "${WAS_CLUSTER_NAME}"
  securityGroupSelectorTerms:
    - tags:
        aws:eks:cluster-name: "${WAS_CLUSTER_NAME}"
  blockDeviceMappings:
    - deviceName: /dev/xvda
      ebs:
        volumeSize: 120Gi 
        volumeType: gp3
        encrypted: true
        deleteOnTermination: true
INNEREOF

EOF