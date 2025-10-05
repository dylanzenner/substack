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

# UI Access

[prometheus](http://localhost:9090)