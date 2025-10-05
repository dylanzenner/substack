#!/bin/bash
read -rp "Enter build environment [dev/prod]: " buildEnv

if [ "$buildEnv" != "dev" ] && [ "$buildEnv" != "prod" ]; then
  echo "Did not enter a valid env name. Program will exit."
fi

if [ "$buildEnv" == "dev" ]; then
  kind create cluster --name microservices

  kubectl apply -k "overlays/$buildEnv/prometheus"
  kubectl wait --for=condition=Available deploy/prometheus -n prometheus --timeout=120s
  kubectl port-forward service/prometheus -n prometheus 9090:http

elif [ "$buildEnv" ]; then
  eksctl create cluster -f eks/cluster-config.yaml
fi
