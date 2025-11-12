# Stage 1: Build the JAR
FROM maven:latest AS builder
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Run the JAR
FROM alpine/java:22-jdk
WORKDIR /app
COPY --from=builder /app/target/*.jar backend.jar
EXPOSE 8080
CMD ["java", "-jar", "backend.jar"]
