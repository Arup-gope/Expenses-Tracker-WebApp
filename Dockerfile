# Stage 1: Build the JAR
FROM maven:3.8.3-openjdk-17 AS builder
WORKDIR /app
COPY . .
#create JAR File
RUN mvn clean install -DskipTests=true

#Stage 2: execute the JAR
FROM openjdk:17-alpine

WORKDIR /app

COPY --from=builder /app/target/*.jar /app/expenseapp.jar

CMD [ "java","-jar", "expenseapp.jar" ]
