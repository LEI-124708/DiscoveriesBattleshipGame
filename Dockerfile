FROM eclipse-temurin:21-jre

WORKDIR /app

COPY target/battleship-game.jar app.jar

ENTRYPOINT ["java", "-jar", "/app/app.jar"]