#!/bin/bash

# Nombre del clúster Kind que querés conectar
CLUSTER_NAME="workshop-cluster-dev"

# URL interna del proxy (donde Argo CD va a conectarse)
PROXY_SERVER_URL="https://workshop-cluster-dev-control-plane:6443"

# Archivo de salida
OUTPUT_FILE="kubeconfig-${CLUSTER_NAME}-proxy.yaml"

# Obtener el kubeconfig original
kind get kubeconfig --name "$CLUSTER_NAME" > "$OUTPUT_FILE"

# Reemplazar el campo server con la URL del proxy
yq eval "( .clusters[] | select(.name == \"kind-$CLUSTER_NAME\") ).cluster.server = \"$PROXY_SERVER_URL\"" -i "$OUTPUT_FILE"

echo "Kubeconfig modificado guardado en: $OUTPUT_FILE"
