FROM maven:latest as builder
WORKDIR /app
COPY pom.xml /app
COPY src /app/src
RUN mvn clean package --DignoreTests


#Stage 2

FROM alpine/java:22-jdk
COPY app/target/*.jar backend.jar
EXPOSE 8080
CMD ["java","-jar","backend.jar"]
