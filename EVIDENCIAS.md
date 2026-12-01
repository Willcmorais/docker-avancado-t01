# Exemplo medido no computador do trabalho
Execução do código do laboratório pelo assistente, em 17/11/2026. Repita em casa e registre os dados próprios no formulário vazio.

- Docker Client e Server: 29.9.3
- Plataforma: linux/amd64
- Base: golang:1.26-alpine
- Digest: golang@sha256:ecb67f987aa1a57794c91d19ade7ae0209f2f0f5496aaef9e6ae85ddf92d02ab
- Imagem completa, Size: 492519526 bytes
- Imagem enxuta, Size: 13408975 bytes
- Redução: 97,28%
- /health nas duas: {"status":"ok"}
- Config.User na enxuta: 10001:10001
- /identidade: {"gid":10001,"uid":10001}
- HostConfig.Memory: 67108864
- MEM USAGE / LIMIT: 3.285MiB / 64MiB

O uso de RAM é uma leitura instantânea. O tamanho usa o campo Size do docker image inspect. As imagens e os contêineres usam o mesmo executável; o estágio final copia apenas /api para scratch.
