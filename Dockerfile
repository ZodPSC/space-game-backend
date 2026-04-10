# Step 1
FROM gradle:8.14-jdk-21-and-24-alpine AS builder
WORKDIR /app
COPY --chown=gradle:gradle . .
RUN gradle build -x test

# Step2
FROM amazoncorretto:21-alpine-jdk
LABEL authors="Dmitriy"
WORKDIR /app

COPY --from=builder /app/build/libs/*.jar app.jar

EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]