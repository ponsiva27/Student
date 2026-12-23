# Use the official Eclipse Temurin Java 17 base image
FROM eclipse-temurin:17-jre

# Set the working directory inside the container
WORKDIR /app

COPY target/*.jar app.jar

# Document the port Spring boot listens on
EXPOSE 8080

# Run the JAR when the container starts
ENTRYPOINT ["java", "-jar", "/app/app.jar"]




