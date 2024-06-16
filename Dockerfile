# Koristi zvaničnu Maven sliku za build
FROM maven:3.8.1-openjdk-11 AS build

# Postavi radni direktorijum za build
WORKDIR /app

# Kopiraj Maven konfiguracione fajlove
COPY pom.xml .

# Preuzmi sve zavisnosti pre kopiranja ostatka koda
RUN mvn dependency:go-offline

# Kopiraj ostatak aplikacije
COPY src ./src

# Builduj aplikaciju
RUN mvn package -DskipTests

# Koristi zvaničnu JDK sliku za runtime
FROM openjdk:11-jre-slim

# Postavi radni direktorijum za aplikaciju
WORKDIR /app

# Kopiraj JAR fajl iz build stepa
COPY --from=build /app/target/*.jar intens-api-2022.jar

# Kopiraj environment varijable
COPY .env .env

EXPOSE 8084

CMD ["java", "-jar", "intens-api-2022.jar"]
