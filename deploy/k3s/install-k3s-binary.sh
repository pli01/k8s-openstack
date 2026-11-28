
sudo mkdir -p /etc/rancher/k3s/
sudo mkdir -p /var/lib/rancher/k3s/agent/images/

sudo cp config.yaml /etc/rancher/k3s/
touch /var/lib/rancher/k3s/agent/images/.cache.json

INSTALL_K3S_SKIP_DOWNLOAD=true \
INSTALL_K3S_SKIP_START=true \
INSTALL_K3S_SKIP_ENABLE=true \
  ./k3s-install.sh 
