# Battleship

<p align="center">
    <img src="images/battleship.jpg" alt="battleship" width="200"></image>
</p>

-----------

## Grupo Adamastor
| Curso |    Nome       | Número |
| ---   | ---           | ---    |
| LEI   |José Cardoso   | 124708 |
| LEI   |João Rebelo    | 131056 |
| LEI   | Daniel Santos | 131591 |
| LEI   | Pedro Victor  | 129823 |

-----------

## Requisitos

Para compilar o projeto e executar os testes:

- JDK 17 ou posterior; recomenda-se Java 21 para manter consistência com a integração contínua.
- Maven 3.9 ou posterior.
- Git, para obter o código-fonte.

Para executar a imagem Docker:

- Docker Desktop instalado e em execução, ou Docker Engine num sistema compatível.

## Obter o projeto

```powershell
git clone https://github.com/LEI-124708/DiscoveriesBattleshipGame.git
cd DiscoveriesBattleshipGame
```

Os comandos seguintes devem ser executados na raiz do projeto, onde se encontra o ficheiro `pom.xml`.

## Construir o projeto

Para limpar os resultados anteriores, compilar, executar os testes e gerar o JAR:

```powershell
mvn clean package
```

Com a configuração do JAR executável no `pom.xml`, o ficheiro resultante é:

```text
target/battleship-game.jar
```

Para executar também a fase de verificação e gerar o relatório de cobertura:

```powershell
mvn clean verify
```

## Executar o JAR

Depois de construir o projeto:

```powershell
java -jar target/battleship-game.jar
```

A aplicação é executada no terminal. A classe principal é:

```text
iscteiul.ista.App
```

A funcionalidade iniciada depende da tarefa selecionada nessa classe. Na versão que chama `Tasks.taskB()`, o comando seguinte termina a execução:

```text
desisto
```

## Executar com Docker

### Construir e executar a imagem localmente

Depois de gerar o JAR:

```powershell
docker build -t battleship-game:latest .
docker run --rm -it battleship-game:latest
```

As opções `-it` permitem interagir com a aplicação através do terminal. A opção `--rm` remove o contentor quando a execução termina.

### Executar a imagem publicada

Descarregar a imagem do Docker Hub:

```powershell
docker pull grupotp04lei4/battleship-game:latest
```

Executar o jogo:

```powershell
docker run --rm -it grupotp04lei4/battleship-game:latest
```

### Docker Hub

[Repositório da imagem Docker](https://hub.docker.com/r/grupotp04lei4/battleship-game)

---

## Documentação e relatórios

Endereço previsto para o portal do projeto, a confirmar após a publicação no GitHub Pages:

[Portal do projeto](https://lei-124708.github.io/DiscoveriesBattleshipGame/)

Após a geração e publicação da documentação, os respetivos endereços são:

- [Documentação da API — Javadoc](https://lei-124708.github.io/DiscoveriesBattleshipGame/apidocs/)
- [Relatório de testes](https://lei-124708.github.io/DiscoveriesBattleshipGame/surefire-report.html)
- [Relatório de cobertura JaCoCo](https://lei-124708.github.io/DiscoveriesBattleshipGame/jacoco/)

Para gerar o site e os relatórios configurados no Maven:

```powershell
mvn clean verify
mvn site
```

O site é gerado na pasta `docs`. O relatório JaCoCo é gerado em `target/site/jacoco` e deve ser incluído na preparação da pasta publicada.

---

## Regras
> Cada jogador começa por construir duas grelhas quadriculadas iguais, com dimensões de **10×10**. Uma grelha representa o seu próprio mar e a outra representa o mar do adversário.

> De seguida, cada jogador deverá posicionar os seus navios na sua grelha (ver [Tipos de Navios](#tipos-de-navios)), respeitando a regra de que os navios **não podem tocar entre si**, nem horizontal, vertical ou diagonalmente.

> As coordenadas são representadas pelo par **(x, y)**, onde **x, y ∈ [0, 9]**.

-----------

## Regras Adicionais
Depois de os dois jogadores posicionarem as suas frotas, o jogo decorre por turnos.

Para cada turno, o jogador efetua uma rajada de três tiros, indicando as coordenadas **(x, y)** correspondentes às posições que este quer atacar no tabuleiro do oponente.

O oponente indica o resultado de cada tiro:
- **Água**: o tiro não atingiu nenhum navio.
- **Acerto**: o tiro atingiu um navio.
- **Afundado**: todas as posições ocupadas por este navio foram atingidas.

A partida se encerra quando um dos jogadores atinge todos os navios de seu adversário.


## Tipos de Navios

>Para esta versão do jogo Batalha Naval, os tipos de navios são inspirados na épocsa dos Descobrimentos. Cada jogador dispõe de uma frota de navios, com os seguintes tipos:

| Navio     | Dimensão  | #Navios   |
| --------- | --------- | --------- |
| Galeão    |   5       |   1       |
| Fragata   |   4       |   1       |
| Nau       |   3       |   2       |
| Caravela  |   2       |   3       |
| Barca     |   1       |   4       |

-----------

### Fotografias:

<p align="center">
    <img src="images/Galeao.jpg" 
    alt="galeão" 
    width="200"></image>
</p>

<p align="center">
    <img src="images/4canhões.jpg" alt="4 canhões" class="center" width="200"></image>
</p>


<p align="center">
    <img src="images/submarino.jpg" alt="submarino" class="center" width="200"></image>
</p>

-------------

## Testes e integração contínua — Fichas 3/4

O projeto requer Java 17 ou posterior e Maven 3.9. A validação local descrita nos relatórios foi realizada com Java 21.

### Executar os testes

Para executar os testes unitários:

```powershell
mvn test
```

Para limpar os resultados anteriores, compilar, executar os testes e gerar a cobertura:

```powershell
mvn --batch-mode clean verify
```

Este comando executa JUnit Jupiter 6.0.0 e gera cobertura JaCoCo 0.8.14 em:

```text
target/site/jacoco/index.html
```

São também gerados relatórios XML e CSV.

JUnit 6 segue o requisito inicial da Ficha 4; a referência posterior a JUnit 5 é tratada como referência à API Jupiter, utilizada por estes testes.

### Integração contínua

O workflow `.github/workflows/maven.yml` executa em cada push e pull request, com Java 21 e relatórios disponibilizados como artifacts.

Uma execução local bem-sucedida não prova que o GitHub Actions passou: deve ser verificada a execução associada ao commit do Pull Request.

Não há exclusões artificiais de classes para aumentar percentagens.

Os testes `KNOWN DEFECT` caracterizam defeitos existentes, não comportamento correto; consultar a issue #22. Devem ser convertidos em testes de regressão quando os defeitos forem corrigidos.

### Relatórios e acompanhamento

Consultar:

- [Relatórios de LEI-129823](reports/LEI-129823/README.md)
- [Métricas de código](CodeMetrics/README.md)
- [Oportunidades de refatoração](RefactoringOpportunities.md)

Os testes de apoio ao grupo não substituem a reunião de distribuição individual.

As funcionalidades das issues #14 — IA — e #15 — JSON — continuam pendentes.

---

#### Referências:

> Wikipedia contributors. (n.d.). Battleship (game). In *Wikipedia*. Retrieved September 18, 2026, from [https://en.wikipedia.org/wiki/Battleship_(game)](https://en.wikipedia.org/wiki/Battleship_\(game\))

>Colaboradores da Wikipédia. (s.d.). Galeão. Em *Wikipédia, a enciclopédia livre*. Consultado em 18 de setembro de 2026, em [https://pt.wikipedia.org/wiki/Galeão](https://pt.wikipedia.org/wiki/Gale%C3%A3o)

> Colaboradores da Wikipédia. (s.d.). Submarino. Em *Wikipédia, a enciclopédia livre*. Consultado em 18 de setembro de 2026, em [https://pt.wikipedia.org/wiki/Submarino](https://pt.wikipedia.org/wiki/Submarino)
