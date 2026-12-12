FROM eclipse-temurin:21-jdk-jammy AS build
WORKDIR /workspace

COPY --chmod=755 mvnw ./
COPY .mvn/ .mvn/
COPY pom.xml ./
COPY src/ src/
RUN --mount=type=cache,target=/root/.m2 ./mvnw --batch-mode --no-transfer-progress package

FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /workspace/target/taptest-backend-*.jar ./backend.jar
USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/backend.jar"]
