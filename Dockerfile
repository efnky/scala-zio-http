FROM sbtscala/scala-sbt:eclipse-temurin-jammy-21.0.5_11_1.10.6_2.13.16 AS builder
WORKDIR /src
COPY build.sbt ./
COPY project ./project
RUN sbt update
COPY src ./src
RUN sbt assembly

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /src/target/scala-2.13/*-assembly-*.jar /app/app.jar
EXPOSE 8080
USER appuser
CMD ["java", "-jar", "/app/app.jar"]