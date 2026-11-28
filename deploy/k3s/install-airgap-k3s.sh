#!/bin/bash
set -e
set -o noglob

# prepare airgap
sudo mkdir -p /var/lib/rancher/k3s/server/static/charts/
sudo mkdir -p /var/lib/rancher/k3s/agent/images/
sudo mkdir -p /var/lib/rancher/k3s/server/manifests/

sudo cp k3s-airgap-images-amd64.tar.gz /var/lib/rancher/k3s/agent/images/k3s-airgap-images-amd64.tar.zst


