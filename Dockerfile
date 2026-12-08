# ---------- 阶段一：构建前端 ----------
FROM node:20-alpine AS web
WORKDIR /app

# 先复制依赖清单，利用 Docker 层缓存；npm 使用国内镜像加速
COPY frontend/package.json frontend/package-lock.json ./frontend/
RUN cd frontend && npm ci --no-audit --no-fund --registry=https://registry.npmmirror.com

# 复制前端源码；vite 的 outDir 为 ../backend/src/main/resources/static
COPY frontend/ ./frontend/
RUN cd frontend && npm run build

# ---------- 阶段二：构建后端 ----------
FROM maven:3.9-eclipse-temurin-8 AS api
WORKDIR /app

COPY backend/pom.xml ./backend/
# Maven 使用阿里云镜像，避免国内直连中央仓库超时
COPY maven-settings.xml /root/.m2/settings.xml
RUN cd backend && mvn -q -B -DskipTests dependency:go-offline

COPY backend/src ./backend/src
# 用前端构建产物覆盖静态资源目录，前端打进同一个 jar
COPY --from=web /app/backend/src/main/resources/static ./backend/src/main/resources/static
RUN cd backend && mvn -q -B -DskipTests package

# ---------- 阶段三：运行镜像 ----------
FROM eclipse-temurin:8-jre-jammy
WORKDIR /app

ENV TZ=Asia/Shanghai
ENV JAVA_OPTS="-Xms256m -Xmx512m"

# 上传目录与日志目录，运行时用 volume 挂载做持久化
RUN mkdir -p /app/data/uploads /app/logs

COPY --from=api /app/backend/target/cscats.jar /app/app.jar

EXPOSE 8080

ENTRYPOINT ["sh", "-c", "exec java $JAVA_OPTS -Duser.timezone=Asia/Shanghai -Dfile.encoding=UTF-8 -jar /app/app.jar"]
