# Evidências da Ficha 6 — 131056

**Aluno:** 131056  
**Projeto:** DiscoveriesBattleshipGame

## WordPress — trabalho individual

Criei um site WordPress com o meu currículo, executado através de Docker Compose.

O repositório inclui a configuração dos contentores, o backup da base de dados, a pasta wp-content e as instruções de utilização.

[Repositório WordPress — aluno 131056](https://github.com/LEI-131056/WordPress)

## Trabalho realizado

### JAR, Docker e documentação

No [PR #25](https://github.com/LEI-124708/DiscoveriesBattleshipGame/pull/25), configurei o JAR executável e a imagem Docker, bem como o portal do projeto, a documentação Javadoc e os relatórios de testes e cobertura.

### Atualização de segurança

No [PR #28](https://github.com/LEI-124708/DiscoveriesBattleshipGame/pull/28), participei na atualização de segurança das dependências do projeto.

### Pipeline completa de CI/CD

No [PR #29](https://github.com/LEI-124708/DiscoveriesBattleshipGame/pull/29), configurei a pipeline completa, incluindo:

- Checkout e verificação das dependências.
- Compilação e execução dos testes unitários.
- Geração do relatório de cobertura.
- Análise SonarQube Cloud e verificação do Quality Gate.
- Construção e publicação da imagem Docker.
- Geração e publicação da documentação no GitHub Pages.

## Teste individual da imagem Docker

Realizei o teste local da imagem publicada, utilizando o Docker Desktop e o terminal.

Comandos utilizados:

```powershell
docker pull grupotp04lei4/battleship-game:latest

docker run --rm -it grupotp04lei4/battleship-game:latest
```

O teste incluiu a verificação do arranque do contentor e da interação com a aplicação através do terminal.

![Teste local da imagem Docker realizado pelo aluno 131056](Execução-Docker-131056.png)

## Execução da pipeline

O resultado da execução da pipeline e os registos de cada etapa podem ser consultados na seguinte ligação:

[Execução 50543194998](https://github.com/LEI-124708/DiscoveriesBattleshipGame/actions/runs/50543194998)

## Portal e relatórios

- [Portal do projeto](https://lei-124708.github.io/DiscoveriesBattleshipGame/)
- [Documentação da API — Javadoc](https://lei-124708.github.io/DiscoveriesBattleshipGame/apidocs/)
- [Relatório de testes — Surefire](https://lei-124708.github.io/DiscoveriesBattleshipGame/surefire-report.html)
- [Relatório de cobertura — JaCoCo](https://lei-124708.github.io/DiscoveriesBattleshipGame/jacoco/)
- [Site gerado pelo Maven](https://lei-124708.github.io/DiscoveriesBattleshipGame/maven-site.html)

## Imagem publicada

[Imagem battleship-game no Docker Hub](https://hub.docker.com/r/grupotp04lei4/battleship-game)