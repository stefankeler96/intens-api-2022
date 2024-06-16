FROM maven:3.8.1-openjdk-11 AS build

WORKDIR /app

COPY pom.xml .

RUN mvn dependency:go-offline

COPY src ./src

RUN mvn package -DskipTests

FROM openjdk:11-jre-slim

WORKDIR /app

COPY --from=build /app/target/*.jar intens-api-2022.jar

COPY .env .env

EXPOSE 8085

CMD ["java", "-jar", "intens-api-2022.jar"]
