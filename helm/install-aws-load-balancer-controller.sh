#!/usr/bin/env bash

set -euo pipefail

RELEASE_NAME="aws-load-balancer-controller"
NAMESPACE="kube-system"
CHART_VERSION="3.8.0"
VALUES_FILE="helm/aws-load-balancer-controller-values.yaml"
EXPECTED_CONTEXT_PATTERN='^arn:aws:eks:us-east-1:[0-9]{12}:cluster/project-bedrock-cluster$'

CURRENT_CONTEXT=$(kubectl config current-context)

if [[ ! "${CURRENT_CONTEXT}" =~ ${EXPECTED_CONTEXT_PATTERN} ]]; then
  echo "ERROR: Incorrect Kubernetes context."
  echo "Current context: ${CURRENT_CONTEXT}"
  echo "Expected context pattern: ${EXPECTED_CONTEXT_PATTERN}"
  echo "Installation cancelled for safety."
  exit 1
fi

echo "Installing AWS Load Balancer Controller..."

helm upgrade --install "${RELEASE_NAME}" \
  eks/aws-load-balancer-controller \
  --version "${CHART_VERSION}" \
  --namespace "${NAMESPACE}" \
  --values "${VALUES_FILE}" \
  --wait \
  --timeout 5m

echo "AWS Load Balancer Controller installation completed."
