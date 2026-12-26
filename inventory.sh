#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
{ echo "[web]"; terraform -chdir=terraform output -json server_ips | python3 -c 'import json,sys; print("\n".join(json.load(sys.stdin)))'; } > ansible/inventory.ini
cat ansible/inventory.ini
