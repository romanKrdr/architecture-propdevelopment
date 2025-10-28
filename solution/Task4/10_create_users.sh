#!/usr/bin/env bash
set -euo pipefail

# Неймспейсы.
kubectl create namespace sales --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace tenant --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace finance --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace data --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace smarthome --dry-run=client -o yaml | kubectl apply -f -

# ServiceAccounts как пользователи/группы
kubectl -n smarthome create serviceaccount sec --dry-run=client -o yaml | kubectl apply -f -    # ИБ
kubectl -n tenant create serviceaccount devops --dry-run=client -o yaml | kubectl apply -f -    # DevOps
kubectl -n finance create serviceaccount fin --dry-run=client -o yaml | kubectl apply -f -      # Бухгалтерия
kubectl -n data create serviceaccount bi --dry-run=client -o yaml | kubectl apply -f -          # BI

echo "Users (ServiceAccounts) created."
