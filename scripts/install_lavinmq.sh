#!/bin/bash -xe

apt-get update -qq > /dev/null

# Use lavinmq-prerelease repository for pre-release versions (rc, beta)
if [[ -n "${LAVINMQ_VERSION}" && "${LAVINMQ_VERSION}" =~ -(rc|beta) ]]; then
    REPO_NAME="lavinmq-prerelease"
else
    REPO_NAME="lavinmq"
fi

mkdir -p /var/lib/lavinmq
# Check if nvme1n1 SSD data disk is present
if lsblk | grep -q nvme1n1; then
  mkfs -t xfs /dev/nvme1n1
  mount /dev/nvme1n1 /var/lib/lavinmq
fi

curl -fsSL https://packagecloud.io/cloudamqp/${REPO_NAME}/gpgkey | gpg --dearmor | sudo tee /usr/share/keyrings/lavinmq.gpg > /dev/null
. /etc/os-release
echo "deb [signed-by=/usr/share/keyrings/lavinmq.gpg] https://packagecloud.io/cloudamqp/${REPO_NAME}/$ID $VERSION_CODENAME main" | sudo tee /etc/apt/sources.list.d/lavinmq.list > /dev/null
apt-get update -qq > /dev/null

if [ -n "${LAVINMQ_VERSION}" ]; then
  # Pre-releases are packaged as 2.12.0~rc.1 since 2.12 and as 2.11.0-rc.1 before.
  PACKAGE_VERSION=$(apt-cache madison lavinmq | awk '{print $3}' \
    | grep -Fx -e "${LAVINMQ_VERSION}-1" -e "${LAVINMQ_VERSION/-/\~}-1" | head -1)
  if [ -z "${PACKAGE_VERSION}" ]; then
    echo "ERROR: no lavinmq package for version ${LAVINMQ_VERSION} in ${REPO_NAME}"
    exit 1
  fi
  apt-get install "lavinmq=${PACKAGE_VERSION}" -y --allow-change-held-packages -qq --allow-downgrades > /dev/null
else
  apt-get install lavinmq -y --allow-change-held-packages -qq > /dev/null
fi

apt-get autoremove -y -qq > /dev/null
