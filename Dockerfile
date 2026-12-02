FROM oven/bun:1.3.14 AS bun

FROM node:22-bookworm-slim AS frontend
WORKDIR /build
COPY --from=bun /usr/local/bin/bun /usr/local/bin/bun
COPY package.json bun.lock ./
RUN bun install --frozen-lockfile
COPY index.html tsconfig.json vite.config.ts ./
COPY src/ ./src/
RUN npm run build

FROM maven:3.9.9-eclipse-temurin-21 AS backend
WORKDIR /build
COPY backend/pom.xml ./
COPY backend/src/ ./src/
COPY --from=frontend /build/dist/ ./src/main/resources/static/
RUN mvn -B -ntp -DskipTests package

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
RUN groupadd --system common \
    && useradd --system --gid common --home-dir /app common \
    && install -d -o common -g common /app/data
COPY --from=backend /build/target/common-chat-backend-1.0.0.jar ./common.jar

ENV PORT=8080 \
    SERVER_FORWARD_HEADERS_STRATEGY=framework \
    SPRING_DATASOURCE_URL="jdbc:h2:file:./data/common_db;DB_CLOSE_DELAY=-1"
EXPOSE 8080
USER common
CMD ["java", "-XX:MaxRAMPercentage=50", "-XX:+UseSerialGC", "-jar", "common.jar"]
