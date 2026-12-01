# Docker avançado — T01

Projeto individual de **William Coelho de Morais**, disciplina DevOps Tools, UNINASSAU. Apresentação em 01/12/2026.

Uma API Go responde a consultas de saúde. Este experimento compara duas imagens do mesmo executável, verifica a identidade do processo e configura um limite de RAM.

## Arquitetura

```text
main.go -> compilação Go -> /api
                            |-> imagem completa (ambiente Go + executável)
                            |-> imagem enxuta (scratch + executável)

127.0.0.1:18080 -> contêiner completo:8080 -> /health
127.0.0.1:18081 -> contêiner enxuto:8080   -> /health e /identidade
```

## Preparação

Instale Docker Desktop com WSL 2 no Windows, habilite virtualização se necessário e aguarde o Engine iniciar. Use contêineres Linux. Extraia ou clone este repositório e abra o PowerShell na pasta que contém Dockerfile e main.go.

```powershell
docker version
docker info --format '{{.OSType}}/{{.Architecture}}'
```

Espere as seções Client e Server e o sistema linux. A primeira build precisa de internet para obter a base. O Dockerfile fixa o digest usado no ensaio. O teste registrado usou linux/amd64 e Docker Client/Server 29.9.3. Outra arquitetura pode produzir tamanhos diferentes. O compilador Go é executado dentro da build.

## Construir e medir

```powershell
docker build --target completa -t t01:completa .
docker build --target enxuta -t t01:enxuta .
docker image inspect t01:completa --format '{{.Size}}'
docker image inspect t01:enxuta --format '{{.Size}}'
$a = [int64](docker image inspect t01:completa --format '{{.Size}}')
$b = [int64](docker image inspect t01:enxuta --format '{{.Size}}')
'{0:N2}% de redução' -f (100 * ($a - $b) / $a)
```

O alvo completa contém o ambiente de compilação, os fontes e o executável. O alvo enxuta copia o mesmo /api para scratch. Size é a medida usada nas duas imagens. RAM, transferência comprimida e espaço adicional de camadas compartilhadas são outras medidas.

## Executar e verificar

```powershell
docker run -d --name t01-completa -p 127.0.0.1:18080:8080 t01:completa
docker run -d --name t01-enxuta --memory 64m -p 127.0.0.1:18081:8080 t01:enxuta
curl.exe http://127.0.0.1:18080/health
curl.exe http://127.0.0.1:18081/health
docker inspect t01-enxuta --format '{{.Config.User}}'
curl.exe http://127.0.0.1:18081/identidade
docker inspect t01-enxuta --format '{{.HostConfig.Memory}}'
docker stats --no-stream t01-enxuta
```

Em Linux, substitua curl.exe por curl. As duas rotas de saúde devem devolver `{"status":"ok"}`. A configuração e a identidade efetiva devem mostrar UID/GID 10001. O limite esperado é 67108864 bytes (64 MiB). O uso atual em stats varia com o instante e a carga.

## Evidências

O [ensaio registrado em 17/11/2026](EVIDENCIAS.md) ocorreu no computador do trabalho com auxílio do assistente. Mediu 492519526 bytes na completa e 13408975 bytes na enxuta, redução de 97,28%. As duas rotas responderam e o usuário e limite foram conferidos. Esses dados também estão identificados nos slides por local e data do ensaio.

## Limpeza e repetição

```powershell
docker stop t01-completa t01-enxuta
docker rm t01-completa t01-enxuta
```

As imagens permanecem disponíveis. Execute novamente os comandos run para repetir. Se alterar o código, reconstrua as imagens e recrie os contêineres. Para diagnosticar, use `docker ps -a` e `docker logs t01-enxuta`. Um conflito de nome exige conferir e remover o contêiner anterior deste laboratório. Uma porta ocupada pode ser substituída, atualizando o número externo no run e na URL.

## Limitações

O ensaio verifica uma rota simples e o limite configurado sob carga leve. Faltam medições de latência, carga simultânea e pico de memória. A base scratch não inclui shell. Aplicações que necessitam de certificados ou bibliotecas adicionais precisam incluí-los. O limite de RAM de um serviço real deve ser definido a partir de medições representativas.

## Apresentação e fontes

- [Apresentação em PDF](apresentacao/Apresentacao-William-Docker-Avancado.pdf)
- [Slides editáveis](apresentacao/Apresentacao-William-Docker-Avancado.pptx)
- [Enunciado do professor Diogo Rodrigues](https://diogobrodrigues.github.io/pages/UNINASSAU/20262/DEVOPS/temas_seminarios/index.html)
- [Docker — multi-stage builds](https://docs.docker.com/build/building/multi-stage/)
- [Dockerfile reference](https://docs.docker.com/reference/dockerfile/)
- [Limites de recursos](https://docs.docker.com/engine/containers/resource_constraints/)

Material elaborado com auxílio de IA e destinado ao estudo e à reprodução do experimento pelo autor.
