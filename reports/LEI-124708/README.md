# Evidências da Ficha 6 — 124708

**Aluno:** José Cardoso — 124708 ([LEI-124708](https://github.com/LEI-124708))  
**Projeto:** DiscoveriesBattleshipGame

## WordPress — trabalho individual

Criei um site WordPress em português com o meu currículo, executado numa aplicação multi-contentor Docker (WordPress, MySQL e phpMyAdmin) configurada com Docker Compose.

O repositório inclui o `docker-compose.yml`, o dump da base de dados (`db/backup.sql` gerado com `mysqldump`), a pasta `wp-content/` e o `README.md` com as portas e credenciais de acesso ao `wp-admin`.

[Repositório WordPress — aluno 124708](https://github.com/LEI-124708/WordPress)

## Teste individual da imagem Docker

Descarreguei e executei localmente a imagem publicada pelo grupo no Docker Hub utilizando o Docker Desktop e o PowerShell:

```powershell
docker pull grupotp04lei4/battleship-game:latest
docker run --rm -it grupotp04lei4/battleship-game:latest
```

Durante a execução interativa no terminal, criei uma frota com o comando `nova` (11 barcas em posições não adjacentes, confirmadas com `11 navios adicionados com sucesso!`), consultei a frota com `estado` e terminei a execução de forma limpa com `desisto` (`Bons ventos!`).

![Download e arranque do contentor Docker — 124708](Execucao-Docker-Pull-Run-124708.jpg)

![Execução interativa do jogo e encerramento limpo — 124708](Execucao-Docker-Jogo-124708.jpg)

## Execução da pipeline completa de CI/CD e segurança

Executei manualmente (`workflow_dispatch`) a pipeline **Complete CI/CD** (`.github/workflows/completeWorkflow.yaml`) no ramo `main`, concluída com sucesso em todas as 8 etapas (checkout, verificação de dependências, compilação, testes unitários, cobertura JaCoCo, Quality Gate no SonarQube Cloud, construção e publicação da imagem no Docker Hub e publicação da documentação no GitHub Pages):

- [Execução 50678864823 (Run #9 — LEI-124708)](https://github.com/LEI-124708/DiscoveriesBattleshipGame/actions/runs/50678864823)

Confirmei também no separador **Security** do repositório que os alertas do **Dependabot** (*Dependabot alerts* e *Dependabot security updates*) e o **Code scanning (CodeQL)** se encontram ativos e sem alertas pendentes.

## Portal, relatórios e imagem publicada

- [Portal do projeto (GitHub Pages)](https://lei-124708.github.io/DiscoveriesBattleshipGame/)
- [Documentação da API — Javadoc](https://lei-124708.github.io/DiscoveriesBattleshipGame/apidocs/)
- [Relatório de testes — Surefire](https://lei-124708.github.io/DiscoveriesBattleshipGame/surefire-report.html)
- [Relatório de cobertura — JaCoCo](https://lei-124708.github.io/DiscoveriesBattleshipGame/jacoco/)
- [Site gerado pelo Maven](https://lei-124708.github.io/DiscoveriesBattleshipGame/maven-site.html)
- [Imagem `grupotp04lei4/battleship-game` no Docker Hub](https://hub.docker.com/r/grupotp04lei4/battleship-game)
