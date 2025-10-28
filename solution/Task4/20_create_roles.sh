#!/usr/bin/env bash
set -euo pipefail

# ClusterRole: security-privileged
cat <<'YAML' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: security-privileged
rules:
- apiGroups: [""]
  resources: ["secrets","configmaps","pods","pods/log","events","nodes"]
  verbs: ["get","list","watch"]
- apiGroups: ["apps"]
  resources: ["deployments","replicasets","statefulsets"]
  verbs: ["get","list","watch"]
YAML

# ClusterRole: cluster-readonly
cat <<'YAML' | kubectl apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: ClusterRole
metadata:
  name: cluster-readonly
rules:
- apiGroups: ["","apps","batch","extensions","networking.k8s.io"]
  resources: ["*"]
  verbs: ["get","list","watch"]
YAML

# Role: ns-operator (namespaced)
for ns in sales tenant finance data smarthome; do
cat <<YAML | kubectl -n ${ns} apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: ns-operator
rules:
- apiGroups: ["","apps","batch"]
  resources: ["deployments","services","configmaps","secrets","jobs"]
  verbs: ["get","list","watch","create","update","patch","delete"]
- apiGroups: ["apps"]
  resources: ["deployments/rollback","deployments/status"]
  verbs: ["get","update"]
YAML
done

# Role: finance-readonly (finance ns)
cat <<'YAML' | kubectl -n finance apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: finance-readonly
rules:
- apiGroups: ["","apps"]
  resources: ["*"]
  verbs: ["get","list","watch"]
YAML

# Role: data-dwh-readonly (data ns)
cat <<'YAML' | kubectl -n data apply -f -
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: data-dwh-readonly
rules:
- apiGroups: ["","apps","batch"]
  resources: ["pods","jobs","configmaps","services"]
  verbs: ["get","list","watch"]
YAML

echo "Roles created."
