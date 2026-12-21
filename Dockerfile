FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /workspace

COPY AgriLink/spring-backend/pom.xml ./pom.xml
COPY AgriLink/spring-backend/src ./src

RUN mvn -B -DskipTests package

FROM eclipse-temurin:21-jre

WORKDIR /app/AgriLink/spring-backend

COPY --from=build /workspace/target/*.jar app.jar
COPY AgriLink/agrilink-frontend /app/AgriLink/agrilink-frontend

ENV UPLOAD_DIR=/app/AgriLink/spring-backend/uploads

EXPOSE 8080

CMD ["java", "-jar", "app.jar"]