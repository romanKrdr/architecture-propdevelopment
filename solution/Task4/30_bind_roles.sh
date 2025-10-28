#!/usr/bin/env bash
set -euo pipefail

# Bind Security to security-privileged (cluster-wide)
kubectl create clusterrolebinding sec-priv   --clusterrole=security-privileged   --serviceaccount=smarthome:sec   --dry-run=client -o yaml | kubectl apply -f -

# Bind DevOps to ns-operator in tenant
kubectl -n tenant create rolebinding devops-operator   --role=ns-operator   --serviceaccount=tenant:devops   --dry-run=client -o yaml | kubectl apply -f -

# Bind BI viewer to cluster-readonly (read-only)
kubectl create clusterrolebinding bi-read   --clusterrole=cluster-readonly   --serviceaccount=data:bi   --dry-run=client -o yaml | kubectl apply -f -

# Bind Finance readonly to finance ns
kubectl -n finance create rolebinding fin-read   --role=finance-readonly   --serviceaccount=finance:fin   --dry-run=client -o yaml | kubectl apply -f -

echo "Role bindings created."
