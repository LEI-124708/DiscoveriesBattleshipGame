# Evidências da Ficha 6 — 129823

**Aluno:** Pedro Victor — 129823  
**Projeto:** DiscoveriesBattleshipGame

## WordPress — trabalho individual

Site WordPress com o meu CV, executado numa aplicação multi-contentor (WordPress, MySQL e phpMyAdmin) configurada com Docker Compose.

O repositório inclui o `docker-compose.yml`, o backup da base de dados (`db/backup.sql`, obtido com `mysqldump`), a pasta `wp-content` copiada do contentor e o README com a porta e as credenciais do wp-admin.

[Repositório WordPress — aluno 129823](https://github.com/LEI-129823/WordPress)

## Teste individual da imagem Docker

Construí e executei localmente a imagem do jogo com o Docker Desktop. O JAR foi gerado com o Maven dentro de um contentor (imagem oficial `maven:3.9-eclipse-temurin-21`, a mesma versão do JDK usada na pipeline):

```powershell
docker run --rm -v "${PWD}:/app" -w /app maven:3.9-eclipse-temurin-21 mvn -B clean package -DskipTests
docker build -t battleship-game:latest .
docker run --rm -it battleship-game:latest
```

No contentor criei uma frota com o comando `nova` (11 barcas em posições não adjacentes) e consultei-a com `estado`. A aplicação confirmou "11 navios adicionados com sucesso!" e listou a frota; o comando `desisto` terminou o jogo.

![Teste local da imagem Docker realizado pelo aluno 129823](Execucao-Docker-129823.png)

## Execução da pipeline de CI/CD

Executei manualmente o workflow **Complete CI/CD** (`.github/workflows/completeWorkflow.yaml`) no ramo `main`. A execução passa por todas as etapas: checkout, verificação de dependências, compilação, testes unitários, Quality Gate do SonarQube Cloud, construção e publicação da imagem no Docker Hub e atualização do GitHub Pages.

[Execução 50648045093](https://github.com/LEI-124708/DiscoveriesBattleshipGame/actions/runs/50648045093)

### Correção da pipeline

A execução acima terminou com sucesso, mas registou três avisos. Analisei-os e corrigi dois no [PR #33](https://github.com/LEI-124708/DiscoveriesBattleshipGame/pull/33):

- `actions/upload-pages-artifact@v4` não aceita o input `include-hidden-files`, que era ignorado. Atualizei para a `v5`, que suporta esse input e já usa Node.js 24.
- `actions/deploy-pages@v4` corria sobre Node.js 20, que está descontinuado no GitHub Actions. Atualizei para a `v5` (Node.js 24).

O terceiro aviso ("Skip setting environment url") é informativo e não exige alteração.

## Ligações

- [Portal do projeto](https://lei-124708.github.io/DiscoveriesBattleshipGame/)
- [Documentação da API — Javadoc](https://lei-124708.github.io/DiscoveriesBattleshipGame/apidocs/)
- [Imagem battleship-game no Docker Hub](https://hub.docker.com/r/grupotp04lei4/battleship-game)
