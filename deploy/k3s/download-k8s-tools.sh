#!/usr/bin/env bash
set -euo pipefail

# Détection de l'architecture (amd64 ou arm64)
ARCH="$(uname -m)"
case "$ARCH" in
  x86_64)  GO_ARCH="amd64" ; GO_OS=linux ;;
  aarch64) GO_ARCH="arm64" ; GO_OS=darwin ;;
  *)
    echo "Architecture non prise en charge : $ARCH"
    exit 1
    ;;
esac

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

# Versions exactes
KIND_VERSION="v0.33.0"
MINIKUBE_VERSION="v1.39.0"
HELM_VERSION="v4.3.2"

echo "Téléchargement et installation de kind ${KIND_VERSION} (${GO_ARCH})..."
curl -fL "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${GO_ARCH}" -o "${TMP_DIR}/kind"
sudo install -m 0755 "${TMP_DIR}/kind" /usr/local/bin/kind

echo "Téléchargement et installation de minikube ${MINIKUBE_VERSION} (${GO_ARCH})..."
curl -fL "https://github.com/kubernetes/minikube/releases/download/${MINIKUBE_VERSION}/minikube-linux-${GO_ARCH}" -o "${TMP_DIR}/minikube"
sudo install -m 0755 "${TMP_DIR}/minikube" /usr/local/bin/minikube

# download helm
curl -fL https://get.helm.sh/helm-${HELM_VERSION}-${GO_OS}-${GO_ARCH}.tar.gz -o "${TMP_DIR}/helm-${HELM_VERSION}-${GO_OS}-${GO_ARCH}.tar.gz"
( cd ${TMP_DIR} && tar -zxvf helm-${HELM_VERSION}-${GO_OS}-${GO_ARCH}.tar.gz ${GO_OS}-${GO_ARCH}/helm 
   sudo install -m 0755 "${TMP_DIR}/${GO_OS}-${GO_ARCH}/helm" /usr/local/bin/helm
)

echo "Vérification des installations :"
kind version
minikube version
helm version

