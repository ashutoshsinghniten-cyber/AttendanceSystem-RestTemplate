FROM maven:3.10.0-eclipse-temurin-27 AS build
WORKDIR /app
COPY . .
RUN mvn -B -q package -DskipTests
FROM eclipse-temurin:24-jre
COPY --from=build /app/target/*.jar /app.jar
ENTRYPOINT ["java","-jar","/app.jar"]
