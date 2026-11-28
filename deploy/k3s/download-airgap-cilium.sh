#!/bin/sh
set -e
set -o noglob

CILIUM_VERSION=1.20.5
#
# 1. Télécharger l'archive du chart Cilium
echo "# download oci://quay.io/cilium/charts/cilium version ${CILIUM_VERSION}"
helm pull oci://quay.io/cilium/charts/cilium --version ${CILIUM_VERSION}

# 2. Exporter les images requises
echo "# export to cilium-images.txt from oci://quay.io/cilium/charts/cilium version ${CILIUM_VERSION}"
helm template cilium ./cilium-${CILIUM_VERSION}.tgz \
  --set operator.replicas=1 \
  --set kubeProxyReplacement=true | \
    grep 'image:' | awk '{print $2}' | tr -d '"' | \
    sort -u > cilium-images.txt

# 3. pull images
echo "# pull & save cilium-images.txt"
while read -r img; do docker pull "$img"; done < cilium-images.txt

# 4. save all images
docker save $(cat cilium-images.txt) -o cilium-images.tar
echo "# cilium artefacts ready:"
echo "#   cilium-${CILIUM_VERSION}.tgz"
echo "#   cilium-images.txt"
echo "#   cilium-image.tar"
