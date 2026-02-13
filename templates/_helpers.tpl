{{- define "telecom-lab.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "telecom-lab.fullname" -}}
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

{{- define "telecom-lab.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{- define "telecom-lab.labels" -}}
helm.sh/chart: {{ include "telecom-lab.chart" . }}
{{ include "telecom-lab.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{- define "telecom-lab.selectorLabels" -}}
app.kubernetes.io/name: {{ include "telecom-lab.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{- define "telecom-lab.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "telecom-lab.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{- define "database.mongodb.endpoint" -}}
mongodb:27017
{{- end }}

{{- define "database.mysql.endpoint" -}}
mysql-ims:3306
{{- end }}

{{- define "ims.pyhss.endpoint" -}}
http://pyhss-svc:8080
{{- end }}

{{- define "open5gs.amf.endpoint" -}}
open5gs-amf:38412
{{- end }}

{{- define "open5gs.upf.endpoint" -}}
open5gs-upf
{{- end }}

{{- define "open5gs.mme.endpoint" -}}
open5gs-mme:36412
{{- end }}

{{- define "ims.pcscf.endpoint" -}}
ims-pcscf:5060
{{- end }}

{{- define "ueransim-gnb.endpoint" -}}
ueransim-gnb:4997
{{- end }}
