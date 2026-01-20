# Tork AI Governance Helm Chart

![Version: 1.0.0](https://img.shields.io/badge/Version-1.0.0-informational?style=flat-square)
![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)
![AppVersion: 1.0.0](https://img.shields.io/badge/AppVersion-1.0.0-informational?style=flat-square)

AI Governance Platform - Safety layer for AI agents with PII detection, policy enforcement, and compliance logging.

## Prerequisites

- Kubernetes 1.23+
- Helm 3.8+
- PV provisioner support in the underlying infrastructure (for PostgreSQL persistence)

## Installation

### Add the Helm Repository

```bash
helm repo add torknetwork https://torkjacobs.github.io/tork-helm
helm repo update
```

### Install the Chart

```bash
# Basic installation
helm install tork torknetwork/tork-governance

# With custom values
helm install tork torknetwork/tork-governance -f my-values.yaml

# In a specific namespace
helm install tork torknetwork/tork-governance -n tork-system --create-namespace
```

### Install from Local Chart

```bash
git clone https://github.com/torkjacobs/tork-helm.git
cd tork-helm/charts/tork-governance
helm install tork . -n tork-system --create-namespace
```

## Uninstallation

```bash
helm uninstall tork -n tork-system
```

## Configuration

### Quick Start Values

```yaml
# minimal-values.yaml
replicaCount: 1

tork:
  features:
    piiDetection: true
    policyEngine: true

postgresql:
  enabled: true
  auth:
    password: "your-secure-password"
```

### Production Values

```yaml
# production-values.yaml
replicaCount: 3

resources:
  limits:
    cpu: 1000m
    memory: 1Gi
  requests:
    cpu: 500m
    memory: 512Mi

autoscaling:
  enabled: true
  minReplicas: 3
  maxReplicas: 10
  targetCPUUtilizationPercentage: 70

ingress:
  enabled: true
  className: nginx
  annotations:
    cert-manager.io/cluster-issuer: letsencrypt-prod
  hosts:
    - host: tork.yourdomain.com
      paths:
        - path: /
          pathType: Prefix
  tls:
    - secretName: tork-tls
      hosts:
        - tork.yourdomain.com

postgresql:
  enabled: true
  auth:
    password: "your-secure-password"
  primary:
    persistence:
      size: 50Gi

tork:
  apiKey: "your-tork-api-key"
  features:
    piiDetection: true
    policyEngine: true
    circuitBreaker: true
    complianceReceipts: true
    hitlApprovals: true
    costControls: true
```

### Using External Database

```yaml
# external-db-values.yaml
postgresql:
  enabled: false

database:
  external: true
  host: "your-postgres-host.example.com"
  port: 5432
  name: "tork"
  user: "tork"
  password: "your-password"
  sslMode: "require"
```

### Using Existing Secrets

```yaml
# existing-secrets-values.yaml
database:
  existingSecret: "my-db-secret"
  existingSecretPasswordKey: "password"

tork:
  existingApiKeySecret: "my-api-key-secret"
  existingApiKeySecretKey: "api-key"
```

## Parameters

### Common Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `replicaCount` | Number of replicas | `1` |
| `image.repository` | Image repository | `torknetwork/governance` |
| `image.tag` | Image tag | `""` (uses appVersion) |
| `image.pullPolicy` | Image pull policy | `IfNotPresent` |
| `nameOverride` | Override chart name | `""` |
| `fullnameOverride` | Override full name | `""` |

### Service Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `service.type` | Service type | `ClusterIP` |
| `service.port` | Service port | `3000` |

### Ingress Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `ingress.enabled` | Enable ingress | `false` |
| `ingress.className` | Ingress class name | `""` |
| `ingress.annotations` | Ingress annotations | `{}` |
| `ingress.hosts` | Ingress hosts configuration | See values.yaml |
| `ingress.tls` | Ingress TLS configuration | `[]` |

### Resource Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `resources.limits.cpu` | CPU limit | `500m` |
| `resources.limits.memory` | Memory limit | `512Mi` |
| `resources.requests.cpu` | CPU request | `100m` |
| `resources.requests.memory` | Memory request | `128Mi` |

### Autoscaling Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `autoscaling.enabled` | Enable HPA | `false` |
| `autoscaling.minReplicas` | Minimum replicas | `1` |
| `autoscaling.maxReplicas` | Maximum replicas | `10` |
| `autoscaling.targetCPUUtilizationPercentage` | Target CPU % | `80` |

### Tork Configuration

| Parameter | Description | Default |
|-----------|-------------|---------|
| `tork.apiKey` | Tork API key for cloud features | `""` |
| `tork.logLevel` | Log level (debug, info, warn, error) | `info` |
| `tork.features.piiDetection` | Enable PII detection | `true` |
| `tork.features.policyEngine` | Enable policy engine | `true` |
| `tork.features.circuitBreaker` | Enable circuit breaker | `true` |
| `tork.features.complianceReceipts` | Enable compliance receipts | `true` |
| `tork.features.hitlApprovals` | Enable human-in-the-loop | `true` |
| `tork.features.costControls` | Enable cost controls | `true` |
| `tork.pii.defaultAction` | Default PII action (log, block, redact) | `redact` |

### Database Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `postgresql.enabled` | Deploy PostgreSQL subchart | `true` |
| `postgresql.auth.username` | Database username | `tork` |
| `postgresql.auth.password` | Database password | `""` |
| `postgresql.auth.database` | Database name | `tork` |
| `postgresql.primary.persistence.size` | PVC size | `8Gi` |
| `database.external` | Use external database | `false` |
| `database.host` | External database host | `""` |
| `database.sslMode` | SSL mode | `require` |

### Redis Parameters

| Parameter | Description | Default |
|-----------|-------------|---------|
| `redis.enabled` | Deploy Redis subchart | `false` |
| `redis.external` | Use external Redis | `false` |
| `redis.host` | External Redis host | `""` |
| `redis.port` | Redis port | `6379` |

## Upgrading

### To 1.x

```bash
helm upgrade tork torknetwork/tork-governance --version 1.x.x
```

### Rolling Back

```bash
helm rollback tork [REVISION]
```

## Examples

### Basic Installation with Port Forward

```bash
# Install
helm install tork torknetwork/tork-governance \
  --set postgresql.auth.password=mysecretpassword

# Port forward
kubectl port-forward svc/tork-tork-governance 3000:3000

# Test
curl http://localhost:3000/api/v1/health
```

### With Ingress and TLS

```bash
helm install tork torknetwork/tork-governance \
  --set ingress.enabled=true \
  --set ingress.className=nginx \
  --set ingress.hosts[0].host=tork.example.com \
  --set ingress.hosts[0].paths[0].path=/ \
  --set ingress.hosts[0].paths[0].pathType=Prefix \
  --set ingress.tls[0].secretName=tork-tls \
  --set ingress.tls[0].hosts[0]=tork.example.com \
  --set postgresql.auth.password=mysecretpassword
```

## Troubleshooting

### Check Pod Status

```bash
kubectl get pods -l app.kubernetes.io/name=tork-governance
kubectl describe pod <pod-name>
```

### View Logs

```bash
kubectl logs -f deployment/tork-tork-governance
```

### Database Connection Issues

```bash
# Check PostgreSQL pod
kubectl get pods -l app.kubernetes.io/name=postgresql

# Connect to database
kubectl exec -it <postgresql-pod> -- psql -U tork -d tork
```

## Links

- [Tork Documentation](https://tork.network/docs)
- [GitHub Repository](https://github.com/torkjacobs/tork-helm)
- [Issue Tracker](https://github.com/torkjacobs/tork-helm/issues)
- [Tork Platform](https://tork.network)

## License

MIT License - see [LICENSE](../../LICENSE) for details.
