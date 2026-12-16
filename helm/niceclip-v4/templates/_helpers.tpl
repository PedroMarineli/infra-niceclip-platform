{{/*
Expand the name of the chart.
*/}}
{{- define "niceclip.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "niceclip.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "niceclip.labels" -}}
helm.sh/chart: {{ include "niceclip.chart" . }}
app.kubernetes.io/part-of: {{ include "niceclip.name" . }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}

{{/*
Build full image reference with optional global.imageRegistry
Usage: {{ include "niceclip.image" (dict "global" .Values.global "image" .Values.gateway.image) }}
*/}}
{{- define "niceclip.image" -}}
{{- if .global.imageRegistry -}}
{{- printf "%s/%s:%s" (trimSuffix "/" .global.imageRegistry) .image.repository .image.tag -}}
{{- else -}}
{{- printf "%s:%s" .image.repository .image.tag -}}
{{- end -}}
{{- end }}

{{/*
Shared media PVC name
*/}}
{{- define "niceclip.pvcName" -}}
{{- if .Values.storage.existingClaim -}}
{{- .Values.storage.existingClaim -}}
{{- else -}}
niceclip-shared-data
{{- end -}}
{{- end }}

{{/*
Construct PostgreSQL connection URL
*/}}
{{- define "niceclip.databaseUrl" -}}
{{- if .Values.postgres.enabled -}}
{{- printf "postgres://%s:%s@niceclip-postgres:%v/%s?sslmode=disable" .Values.postgres.auth.username .Values.postgres.auth.password .Values.postgres.port .Values.postgres.auth.database -}}
{{- else -}}
{{- .Values.postgres.externalUrl -}}
{{- end -}}
{{- end }}
