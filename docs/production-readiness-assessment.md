# Avaliação de prontidão — telecom-lab em Kubernetes (Helm)

## Diagnóstico
A versão anterior já havia migrado para Kubernetes, mas ainda faltavam alguns ajustes de baseline operacional para evitar erro de render/deploy e melhorar comportamento em runtime.

## Ajustes aplicados nesta revisão
1. Padronização de `Service.type` parametrizado em `values.yaml`.
2. Correção da interface `PFCP_PEER` (formatação do valor).
3. Inclusão de `readinessProbe`/`livenessProbe` básicos em componentes principais.
4. Inclusão de suporte a `imagePullSecrets` no chart.
5. Melhoria do preflight (`scripts/preflight-k8s.sh`) com mensagens explícitas para ausência de binários.

## Mapeamento das interfaces (baseline)
- `open5gs-control` -> `mongodb:27017/TCP`
- `open5gs-userplane` <-> `open5gs-control:8805/UDP` (PFCP)
- `ims-core` -> `ims-mysql:3306/TCP`
- `ims-core` <-> `ims-rtpengine:2223/UDP`
- `telecom-prometheus` -> `open5gs-control:7777/TCP`

## Próximos passos para produção
1. Configuração detalhada das NFs (Open5GS, Kamailio, RTPengine) via ConfigMap/Secret versionados.
2. Políticas de segurança mais restritivas (egress controls, PSP replacements, mTLS).
3. Afinidade/anti-afinidade por domínio (controle x user plane).
4. Testes E2E automatizados com cenários EPS + 5GC + IMS.
