# Quickstart — aurekai-kubernetes

Kubernetes Job manifests for the Aurekai pipeline.

## Requirements

- Kubernetes cluster
- `kubectl` CLI
- Image: `ghcr.io/aurekai/aurekai:0.8.0-alpha.4`

## Apply

```bash
kubectl apply -f manifests/
```

## Run a Job

```bash
kubectl apply -f manifests/doctor-deep-job.yaml
kubectl logs -l aurekai.io/template=doctor-deep
```

## Validate

```bash
bash tests/validate-schemas.sh
bash tests/validate-scripts.sh
```
