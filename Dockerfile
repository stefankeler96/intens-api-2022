FROM openjdk:17-jdk-alpine

WORKDIR /app

COPY target/*.jar /app

EXPOSE 8080


CMD ["java", "-jar", "*.jar"]