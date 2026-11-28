#!/bin/bash

./download-k8s-tools.sh
./download-k3s-binary.sh
# ./download-airgap-cilium.sh
./download-airgap-k3s.sh
./install-airgap-cilium.sh
./install-airgap-k3s.sh
./install-k3s-binary.sh
