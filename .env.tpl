{{- $secrets := secret "32992bde-d1bc-46b3-88ae-5b3279943ae6" "arceus" "/" -}}
{{- range $secrets -}}
{{- if eq .Key "TOFU_BACKEND" }}
PG_CONN_STR="{{ .Value }}"
{{- end }}
{{- end }}
