{{/*
Default values for the github-mcp-proxy workload and bjw-s common configuration.
Users can override any of these keys in their own values.yaml or --set flags.
*/}}
{{- define "github-mcp-proxy.values.defaults" -}}
{{- $image := .Values.image | default dict -}}
{{- $imageRepo := default "ghcr.io/neuronbutter/github-mcp-proxy" $image.repository -}}
{{- $imageTag := default "0.1.0" $image.tag -}}
{{- $imagePullPolicy := default "IfNotPresent" $image.pullPolicy -}}
{{- $port := default 8000 .Values.port | int -}}
{{- $replicas := default 1 .Values.replicaCount | int -}}
controllers:
  main:
    type: deployment
    replicas: {{ $replicas }}
    strategy: Recreate
    containers:
      main:
        image:
          repository: {{ $imageRepo | quote }}
          tag: {{ $imageTag | quote }}
          pullPolicy: {{ $imagePullPolicy | quote }}
        env:
          {{- toYaml (.Values.env | default dict) | nindent 10 }}
        {{- if .Values.existingSecret }}
        envFrom:
          - secretRef:
              name: {{ .Values.existingSecret | quote }}
        {{- end }}
        securityContext:
          allowPrivilegeEscalation: false
          readOnlyRootFilesystem: true
          capabilities:
            drop:
              - ALL
        probes:
          liveness:
            enabled: true
            custom: true
            spec:
              tcpSocket:
                port: {{ $port }}
              initialDelaySeconds: 10
              periodSeconds: 30
          readiness:
            enabled: true
            custom: true
            spec:
              tcpSocket:
                port: {{ $port }}
              initialDelaySeconds: 5
              periodSeconds: 10
        {{- with .Values.resources }}
        resources:
          {{- toYaml . | nindent 10 }}
        {{- end }}

defaultPodOptions:
  securityContext:
    runAsNonRoot: true
    runAsUser: 1000
    runAsGroup: 1000
    fsGroup: 1000
    seccompProfile:
      type: RuntimeDefault

service:
  main:
    controller: main
    ports:
      http:
        port: {{ $port }}

persistence:
  tmp:
    enabled: true
    type: emptyDir
    globalMounts:
      - path: /tmp
{{- end -}}
