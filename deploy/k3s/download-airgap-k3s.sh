#!/bin/bash
set -e

K3S_VERSION=v1.37.2+k3s1
ENCODED_K3S_VERSION=$(printf %s "${K3S_VERSION}" | jq -sRr @uri)

# k3s airgap images
echo "# download k3s airgap image: https://github.com/k3s-io/k3s/releases/download/${ENCODED_K3S_VERSION}/k3s-airgap-images-amd64.tar.gz"
curl -LO https://github.com/k3s-io/k3s/releases/download/${ENCODED_K3S_VERSION}/k3s-airgap-images-amd64.tar.gz
