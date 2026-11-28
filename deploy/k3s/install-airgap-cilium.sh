#!/bin/sh
set -e
set -o noglob

CILIUM_VERSION=1.20.5

# prepare airgap
sudo mkdir -p /var/lib/rancher/k3s/server/static/charts/
sudo mkdir -p /var/lib/rancher/k3s/agent/images/
sudo mkdir -p /var/lib/rancher/k3s/server/manifests/

# Copier les images pour le préchargement dans containerd
sudo cp cilium-${CILIUM_VERSION}.tgz /var/lib/rancher/k3s/server/static/charts/
sudo cp cilium-images.tar /var/lib/rancher/k3s/agent/images/
sudo cp cilium-k3s-charts.yaml /var/lib/rancher/k3s/server/manifests/cilium.yaml
