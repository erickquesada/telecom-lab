# telecom-lab

Laboratório de telecom para integração **5GC + EPS + IMS (VoLTE/VoWiFi)** com deploy em **Kubernetes via Helm Chart**.

## Estrutura Helm
- `charts/telecom-lab/Chart.yaml`
- `charts/telecom-lab/values.yaml`
- `charts/telecom-lab/templates/*.yaml` separados por elemento (MongoDB, MySQL, Open5GS Control/User Plane, IMS Core, RTPengine, DNS, Prometheus e NetworkPolicy)

## Interfaces entre elementos (baseline)
- Open5GS Control -> MongoDB (`mongodb:27017/TCP`)
- Open5GS User Plane <-> Open5GS Control (`PFCP 8805/UDP`)
- IMS Core (Kamailio) -> MySQL (`ims-mysql:3306/TCP`)
- IMS Core (Kamailio) <-> RTPengine (`ims-rtpengine:2223/UDP`)
- Prometheus -> Open5GS Control (`open5gs-control:7777/TCP`)

## Pré-requisitos
```bash
./scripts/preflight-k8s.sh
```

## Deploy
```bash
kubectl create namespace telecom-lab
helm upgrade --install telecom-lab ./charts/telecom-lab -n telecom-lab
```

## Validação
```bash
kubectl get pods -n telecom-lab
kubectl get svc -n telecom-lab
kubectl get networkpolicy -n telecom-lab
```

## Ajustes importantes para produção
1. Externalizar configuração de Open5GS/Kamailio em ConfigMaps/Secrets.
2. Substituir credenciais default de `values.yaml` e integrar com secret manager.
3. Usar imagens pinadas por digest e política de atualização controlada.
4. Adicionar testes E2E (attach 4G/5G + registro/chamada IMS).


## Exportar projeto completo para download
```bash
./scripts/export-project.sh
```

Esse comando cria em `dist/`:
- arquivo `.tar.gz` do projeto (sem `.git`)
- arquivo `.sha256` para validação de integridade

Guia detalhado de publicação: `docs/how-to-publish.md`.
