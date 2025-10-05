## Local Dev

To run locally:
- Clone the repo and then run the following commands:
```bash
chmod +x bootstrap.sh
chmod +x cleanup.sh
./bootstrap.sh 
```

This will make the shell scripts executable and run the bootstrap script which spins up a local kubernetes cluster
running prometheus.

Cleanup is as simple as running:
```bash
./cleanup.sh
```

> If you want to run locally with kind, enter `dev` when the bootstrap script asks for the build env. If you are building for EKS enter `prod` as the env

# UI Access

[prometheus](http://localhost:9090)