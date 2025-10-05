#!/bin/bash
read -rp "Enter build environment [dev/prod]: " buildEnv

if [ "$buildEnv" != "dev" ] && [ "$buildEnv" != "prod" ]; then
  echo "Did not enter a valid env name. Program will exit."
fi

if [ "$buildEnv" == "dev" ]; then
  kind delete cluster --name microservices
elif [ "$buildEnv" == "prd" ]; then
  eksctl delete cluster -f eks/cluster-config.yaml --wait --disable-nodegroup-eviction
fi