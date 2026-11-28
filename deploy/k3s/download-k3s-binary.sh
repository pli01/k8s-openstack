#!/bin/bash
set -e

K3S_VERSION=v1.37.2+k3s1
ENCODED_K3S_VERSION=$(printf %s "${K3S_VERSION}" | jq -sRr @uri)
# binary

curl -LO https://github.com/k3s-io/k3s/releases/download/${ENCODED_K3S_VERSION}/k3s
chmod +x k3s 
sudo mv k3s /usr/local/bin/

# install script
curl -Lo k3s-install.sh https://get.k3s.io
chmod +x k3s-install.sh 
