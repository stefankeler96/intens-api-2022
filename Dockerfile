# Build stage
FROM maven:3.8.1-openjdk-8-slim AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Debug: vidi šta se kreira
RUN echo "=== Contents of /app/target/ ===" && ls -la /app/target/

# Runtime stage  
FROM openjdk:8-jre-slim
ENV PORT=8080
WORKDIR /app

# Eksplicitno ime jar fajla
COPY --from=build /app/target/praksa2022-0.0.1-SNAPSHOT.jar app.jar

# Debug: proveri da li je kopiran
RUN echo "=== Contents of /app/ ===" && ls -la /app/

EXPOSE 8080
ENTRYPOINT ["java","-Dserver.port=${PORT}","-jar","app.jar"]
