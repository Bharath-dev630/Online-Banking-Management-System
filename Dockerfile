
FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

FROM tomcat:9-jdk17-temurin-jammy

COPY --from=build /app/target/OnlineBankingManagementSystem.war /usr/local/tomcat/webapps/ROOT.war

CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-10000}\\\"/\" \"$CATALINA_HOME/conf/server.xml\" && catalina.sh run"]
