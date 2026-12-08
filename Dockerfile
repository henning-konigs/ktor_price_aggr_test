FROM eclipse-temurin:25-jdk-alpine
RUN mkdir /app
COPY ./backend/build/libs/ktor-price-agg-all.jar /app/app.jar
ENTRYPOINT ["java","-jar","/app/app.jar"]