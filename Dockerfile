
# Stage 1: Build the Spring Boot application
FROM maven:3.9-eclipse-temurin-17 AS builder

# Set the build working directory
WORKDIR /build

# Copy Maven configuration
COPY pom.xml .

# Download application dependencies
RUN mvn -B dependency:go-offline

# Copy application source code
COPY src ./src

# Compile, test and package the application
RUN mvn -B clean package

# Stage 2: Create the runtime image
FROM eclipse-temurin:17-jre-jammy

# Set the application working directory
WORKDIR /app

# Create a non-root application user
RUN groupadd --system appgroup && \
    useradd --system --gid appgroup appuser

# Copy only the generated application artifact
COPY --from=builder --chown=appuser:appgroup \
    /build/target/hrms-0.0.1-SNAPSHOT.jar app.jar

# Run the application as a non-root user
USER appuser

# Document the application port
EXPOSE 8080

# Configure JVM container memory management
ENV JAVA_TOOL_OPTIONS="-XX:MaxRAMPercentage=70.0 -XX:+ExitOnOutOfMemoryError"

# Start the Spring Boot application
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
