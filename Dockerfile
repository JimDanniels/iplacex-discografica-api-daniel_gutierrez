# Stage 1: compila el proyecto con Gradle y genera el .jar
FROM gradle:8.8-jdk21 AS build
WORKDIR /app
COPY . .
RUN gradle build -x test --no-daemon

# Stage 2: ejecuta el .jar generado con openjdk
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/build/libs/discografia-1.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
