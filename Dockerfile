# Stage 1: Build WAR bằng Maven + JDK 21
FROM maven:3.9.9-eclipse-temurin-21-alpine AS build
WORKDIR /app

COPY pom.xml .
RUN mvn -B dependency:go-offline

COPY src ./src
RUN mvn -B clean package

# Stage 2: Chạy trên Apache Tomcat 9 (JDK 21)
FROM tomcat:9.0-jdk21-temurin-jammy

# Xóa app mặc định và triển khai thành ROOT.war ở đường dẫn gốc "/"
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/grade-calculator.war /usr/local/tomcat/webapps/ROOT.war

# Cấu hình port động của Render ($PORT) và RemoteIpValve nhận HTTPS từ Reverse Proxy
RUN sed -i 's/port="8080"/port="${port.http}"/' /usr/local/tomcat/conf/server.xml && \
    sed -i '/<\/Host>/i \        <Valve className="org.apache.catalina.valves.RemoteIpValve" protocolHeader="X-Forwarded-Proto" />' /usr/local/tomcat/conf/server.xml

EXPOSE 8080

# Giới hạn RAM phù hợp gói Free 512MB của Render
CMD ["sh", "-c", "export CATALINA_OPTS=\"-Dport.http=${PORT:-8080} -Xms128m -Xmx320m\"; exec catalina.sh run"]
