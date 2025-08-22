# Stage 1: build (z Mavenem i JDK 21)
FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
# pobierz zależności do cache (przyspiesza)
RUN mvn -q -e -U -DskipTests dependency:go-offline
COPY src ./src
RUN mvn -q clean package -DskipTests

# Stage 2: runtime (lekki JRE)
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/*-SNAPSHOT.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/app.jar"]