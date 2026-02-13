# Como exportar e publicar este projeto

## 1) Gerar pacote do projeto para download
No diretório raiz do repositório:

```bash
./scripts/export-project.sh
```

O comando gera:
- `dist/telecom-lab-<timestamp>.tar.gz`
- `dist/telecom-lab-<timestamp>.tar.gz.sha256`

## 2) Validar integridade do pacote
```bash
sha256sum -c dist/telecom-lab-<timestamp>.tar.gz.sha256
```

## 3) Publicar no GitHub (manual)
Se você baixou e extraiu o pacote em outra máquina:

```bash
git init
git add .
git commit -m "Initial telecom-lab helm baseline"
git branch -M main
git remote add origin https://github.com/<seu-usuario>/telecom-lab.git
git push -u origin main
```

## 4) Publicar branch atual (quando rede permitir)
No ambiente local já com git:

```bash
git remote add origin https://github.com/<seu-usuario>/telecom-lab.git
git push -u origin work
```

> Observação: neste ambiente de execução, o push pode falhar por restrição de proxy/rede.
