# Tork Helm Charts

![License](https://img.shields.io/badge/License-MIT-blue.svg)
[![Artifact Hub](https://img.shields.io/endpoint?url=https://artifacthub.io/badge/repository/tork)](https://artifacthub.io/packages/search?repo=tork)

Official Helm charts for [Tork AI Governance Platform](https://tork.network).

## Usage

### Add the Repository

```bash
helm repo add torknetwork https://torkjacobs.github.io/tork-helm
helm repo update
```

### Install Tork Governance

```bash
# Basic installation
helm install tork torknetwork/tork-governance

# With custom values
helm install tork torknetwork/tork-governance -f values.yaml

# In a specific namespace
helm install tork torknetwork/tork-governance -n tork-system --create-namespace
```

### Verify Installation

```bash
kubectl get pods -l app.kubernetes.io/name=tork-governance
kubectl port-forward svc/tork-tork-governance 3000:3000
curl http://localhost:3000/api/v1/health
```

## Available Charts

| Chart | Description | Version |
|-------|-------------|---------|
| [tork-governance](./charts/tork-governance) | AI Governance Platform | 1.0.0 |

## Quick Start

```bash
# Add repo
helm repo add torknetwork https://torkjacobs.github.io/tork-helm

# Install with PostgreSQL
helm install tork torknetwork/tork-governance \
  --set postgresql.auth.password=your-password \
  --create-namespace -n tork

# Port forward and test
kubectl port-forward svc/tork-tork-governance 3000:3000 -n tork
curl -X POST http://localhost:3000/api/v1/evaluate \
  -H "Content-Type: application/json" \
  -d '{"text": "My email is test@example.com"}'
```

## Configuration Examples

### Minimal Production Setup

```yaml
# values.yaml
replicaCount: 2

ingress:
  enabled: true
  className: nginx
  hosts:
    - host: tork.yourdomain.com
      paths:
        - path: /
          pathType: Prefix

postgresql:
  auth:
    password: "secure-password"

tork:
  features:
    piiDetection: true
    policyEngine: true
```

### With External Database

```yaml
postgresql:
  enabled: false

database:
  external: true
  host: "db.example.com"
  name: "tork"
  user: "tork"
  password: "password"
```

## Documentation

- [Chart Documentation](./charts/tork-governance/README.md)
- [Tork Platform Docs](https://tork.network/docs)
- [Kubernetes Installation Guide](https://tork.network/docs/installation)

## Contributing

1. Fork this repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## Support

- [GitHub Issues](https://github.com/torkjacobs/tork-helm/issues)
- [Tork Support](https://tork.network/support)
- [Documentation](https://tork.network/docs)

## License

MIT License - see [LICENSE](./LICENSE) for details.

---

Made with ❤️ by [Tork Network](https://tork.network)
