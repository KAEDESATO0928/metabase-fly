FROM eclipse-temurin:17-jdk

# Fly.io の小さいインスタンスでも動くようにJVMメモリを制限
ENV JAVA_TOOL_OPTIONS="-Xms256m -Xmx512m"

WORKDIR /app
ADD https://downloads.metabase.com/v0.49.15/metabase.jar metabase.jar

EXPOSE 3000

CMD ["java", "-jar", "metabase.jar"]
