#!/bin/bash
set -e
cd "$(dirname "$0")"
source env.sh
bash setup.sh
terraform -chdir=terraform apply -auto-approve
bash inventory.sh
(cd ansible && ansible-playbook playbook.yml && ansible web -m ping)
echo "WEBSITE: $(terraform -chdir=terraform output -raw website_url)"
