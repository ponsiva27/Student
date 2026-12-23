#1 Stage 1 : Build the Jar
FROM eclipse-temurin:17-jdk AS build
WORKDIR /app
COPY .mvn/ .mvn/
COPY mvnw pom.xml ./
RUN chmod +x mvnw && ./mvnw dependency:go-offline
COPY src/ src/
RUN ./mvnw clean package  -DskipTests

#2 Stage 2 : Runtime iamge
# Use the official Eclipse Temurin Java 17 base image
FROM eclipse-temurin:17-jre

# Set the working directory inside the container
WORKDIR /app

COPY --from=build /app/target/*.jar app.jar

# Document the port Spring boot listens on
EXPOSE 8080

# Run the JAR when the container starts
ENTRYPOINT ["java", "-jar", "/app/app.jar"]




