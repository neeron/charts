# github-mcp-proxy

Self-hosted supergateway + mcp-slim (--unwrap-resources) proxy in front of GitHub's remote MCP server, converting EmbeddedResource (type: "resource") blocks into plain type: "text" blocks.

![Version: 0.1.0](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 4.5.0](https://img.shields.io/badge/AppVersion-4.5.0-informational?style=flat-square)

## Installation

### OCI Artifact (Preferred)

```bash
helm install github-mcp-proxy oci://ghcr.io/neeron/charts/github-mcp-proxy --version 0.1.0
```

### HTTP Repository

```bash
helm repo add neeron https://charts.neeron.me
helm repo update
helm install github-mcp-proxy neeron/github-mcp-proxy --version 0.1.0
```

## Source Code

* <https://github.com/neeron/charts/tree/main/charts/github-mcp-proxy>
* <https://github.com/supercorp-ai/supergateway>
* <https://github.com/SalyyS1/mcp-slim>
* <https://github.com/bjw-s-labs/helm-charts>

## Requirements

| Repository | Name | Version |
|------------|------|---------|
| https://bjw-s-labs.github.io/helm-charts | common | 5.3.0 |

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| env | object | `{"PORT":"8000","TZ":"Australia/Sydney","UPSTREAM_MCP_URL":"https://api.githubcopilot.com/mcp/"}` | Additional environment variables passed to the proxy container |
| existingSecret | string | `""` | Existing Secret name containing `GITHUB_PERSONAL_ACCESS_TOKEN` and `SUPERGATEWAY_API_KEY` |
| image | object | `{"pullPolicy":"IfNotPresent","repository":"ghcr.io/neeron/github-mcp-proxy","tag":"0.1.0"}` | Container image configuration (built and pushed to GHCR by `.github/workflows/build-github-mcp-proxy.yaml`) |
| image.pullPolicy | string | `"IfNotPresent"` | Container image pull policy |
| image.repository | string | `"ghcr.io/neeron/github-mcp-proxy"` | Container image repository |
| image.tag | string | `"0.1.0"` | Container image tag |
| port | int | `8000` | Port exposed by the outer supergateway Streamable HTTP listener |
| replicaCount | int | `1` | Number of desired pod replicas |
| resources | object | `{"limits":{"memory":"512Mi"},"requests":{"cpu":"25m","memory":"128Mi"}}` | Container resource requests and limits |
| route | object | `{}` | Optional Gateway API route overrides (passed straight to bjw-s common `route`) |
| service | object | `{}` | Optional Service overrides (passed straight to bjw-s common `service`) |
