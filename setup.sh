#!/bin/bash
# Run after: source env.sh
set -euo pipefail
cd "$(dirname "$0")"
if ! command -v terraform >/dev/null; then
  curl -sSLo /tmp/tf.zip https://releases.hashicorp.com/terraform/1.10.5/terraform_1.10.5_linux_amd64.zip
  mkdir -p ~/bin && unzip -o /tmp/tf.zip terraform -d ~/bin
fi
command -v ansible >/dev/null || pip3 install ansible-core
[ -f ~/.ssh/techfest ] || { mkdir -p ~/.ssh; ssh-keygen -t ed25519 -N "" -f ~/.ssh/techfest; }
B="techfest-tfstate-$(aws sts get-caller-identity --query Account --output text)"
aws s3api head-bucket --bucket "$B" 2>/dev/null || aws s3api create-bucket --bucket "$B" --region us-east-1
terraform -chdir=terraform init -reconfigure -backend-config="bucket=$B"
