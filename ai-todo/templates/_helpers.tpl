{{/*
Expand the name of the chart.
*/}}
{{- define "ai-todo.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "ai-todo.fullname" -}}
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
{{- define "ai-todo.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "ai-todo.labels" -}}
helm.sh/chart: {{ include "ai-todo.chart" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Frontend fullname
*/}}
{{- define "ai-todo.frontend.fullname" -}}
{{- printf "%s-frontend" (include "ai-todo.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Frontend selector labels
*/}}
{{- define "ai-todo.frontend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "ai-todo.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: frontend
{{- end }}

{{/*
Frontend labels
*/}}
{{- define "ai-todo.frontend.labels" -}}
{{ include "ai-todo.labels" . }}
{{ include "ai-todo.frontend.selectorLabels" . }}
{{- end }}

{{/*
Backend fullname
*/}}
{{- define "ai-todo.backend.fullname" -}}
{{- printf "%s-backend" (include "ai-todo.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Backend selector labels
*/}}
{{- define "ai-todo.backend.selectorLabels" -}}
app.kubernetes.io/name: {{ include "ai-todo.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/component: backend
{{- end }}

{{/*
Backend labels
*/}}
{{- define "ai-todo.backend.labels" -}}
{{ include "ai-todo.labels" . }}
{{ include "ai-todo.backend.selectorLabels" . }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "ai-todo.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "ai-todo.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Secret name
*/}}
{{- define "ai-todo.secretName" -}}
{{- if .Values.secrets.existingSecret }}
{{- .Values.secrets.existingSecret }}
{{- else }}
{{- printf "%s-secrets" (include "ai-todo.fullname" .) }}
{{- end }}
{{- end }}
