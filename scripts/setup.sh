#!/bin/bash
set -eux

# -------------------------
# System Update
# -------------------------
sudo apt-get update -y
sudo apt-get upgrade -y

# -------------------------
# Install Required Packages
# -------------------------
sudo apt-get install -y curl wget apt-transport-https ca-certificates gnupg lsb-release conntrack docker.io unzip

# Enable & Start Docker
sudo systemctl enable docker
sudo systemctl start docker

# -------------------------
# Install kubectl
# -------------------------
KUBECTL_VERSION=$(curl -L -s https://dl.k8s.io/release/stable.txt)
curl -LO "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl"
curl -LO "https://dl.k8s.io/release/${KUBECTL_VERSION}/bin/linux/amd64/kubectl.sha256"
echo "$(cat kubectl.sha256)  kubectl" | sha256sum --check
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# -------------------------
# Install Minikube
# -------------------------
curl -LO https://github.com/kubernetes/minikube/releases/latest/download/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube && rm minikube-linux-amd64

# Allow ubuntu user to run docker
usermod -aG docker ubuntu

# Start minikube with docker driver
su - ubuntu -c "minikube start --driver=docker"

# -------------------------
# Install Helm
# -------------------------
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash

# -------------------------
# Deploy Prometheus & Grafana
# -------------------------
su - ubuntu -c "helm repo add prometheus-community https://prometheus-community.github.io/helm-charts"
su - ubuntu -c "helm repo add grafana https://grafana.github.io/helm-charts"
su - ubuntu -c "helm repo update"

# Create namespace
su - ubuntu -c "kubectl create namespace monitoring || true"

# Install Prometheus
su - ubuntu -c "helm install prometheus prometheus-community/prometheus --namespace monitoring"

# Install Grafana
su - ubuntu -c "helm install grafana grafana/grafana \
  --namespace monitoring \
  --set adminPassword=admin \
  --set service.type=NodePort"
