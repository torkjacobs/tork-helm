{{/*
Expand the name of the chart.
*/}}
{{- define "tork-governance.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "tork-governance.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "tork-governance.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "tork-governance.labels" -}}
helm.sh/chart: {{ include "tork-governance.chart" . }}
{{ include "tork-governance.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "tork-governance.selectorLabels" -}}
app.kubernetes.io/name: {{ include "tork-governance.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "tork-governance.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "tork-governance.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Return the proper image name
*/}}
{{- define "tork-governance.image" -}}
{{- $tag := .Values.image.tag | default .Chart.AppVersion -}}
{{- printf "%s:%s" .Values.image.repository $tag }}
{{- end }}

{{/*
Return the database host
*/}}
{{- define "tork-governance.databaseHost" -}}
{{- if .Values.database.external }}
{{- .Values.database.host }}
{{- else if .Values.postgresql.enabled }}
{{- printf "%s-postgresql" (include "tork-governance.fullname" .) }}
{{- else }}
{{- .Values.database.host }}
{{- end }}
{{- end }}

{{/*
Return the database port
*/}}
{{- define "tork-governance.databasePort" -}}
{{- if .Values.database.external }}
{{- .Values.database.port }}
{{- else }}
{{- 5432 }}
{{- end }}
{{- end }}

{{/*
Return the database name
*/}}
{{- define "tork-governance.databaseName" -}}
{{- if .Values.database.external }}
{{- .Values.database.name }}
{{- else if .Values.postgresql.enabled }}
{{- .Values.postgresql.auth.database }}
{{- else }}
{{- .Values.database.name }}
{{- end }}
{{- end }}

{{/*
Return the database user
*/}}
{{- define "tork-governance.databaseUser" -}}
{{- if .Values.database.external }}
{{- .Values.database.user }}
{{- else if .Values.postgresql.enabled }}
{{- .Values.postgresql.auth.username }}
{{- else }}
{{- .Values.database.user }}
{{- end }}
{{- end }}

{{/*
Return the database secret name
*/}}
{{- define "tork-governance.databaseSecretName" -}}
{{- if .Values.database.existingSecret }}
{{- .Values.database.existingSecret }}
{{- else if .Values.postgresql.auth.existingSecret }}
{{- .Values.postgresql.auth.existingSecret }}
{{- else }}
{{- printf "%s-db" (include "tork-governance.fullname" .) }}
{{- end }}
{{- end }}

{{/*
Return the Redis host
*/}}
{{- define "tork-governance.redisHost" -}}
{{- if .Values.redis.external }}
{{- .Values.redis.host }}
{{- else if .Values.redis.enabled }}
{{- printf "%s-redis-master" (include "tork-governance.fullname" .) }}
{{- else }}
{{- .Values.redis.host }}
{{- end }}
{{- end }}

{{/*
Return the API key secret name
*/}}
{{- define "tork-governance.apiKeySecretName" -}}
{{- if .Values.tork.existingApiKeySecret }}
{{- .Values.tork.existingApiKeySecret }}
{{- else }}
{{- printf "%s-api-key" (include "tork-governance.fullname" .) }}
{{- end }}
{{- end }}
