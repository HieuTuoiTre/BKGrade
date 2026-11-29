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

# Cấu hình port động ($PORT), tắt shutdown port 8005, bật jvmRoute cho Sticky Session, và RemoteIpValve nhận HTTPS từ Reverse Proxy
RUN sed -i 's/port="8080"/port="${port.http}"/' /usr/local/tomcat/conf/server.xml && \
    sed -i 's/port="8005"/port="-1"/' /usr/local/tomcat/conf/server.xml && \
    sed -i 's/<Engine name="Catalina" defaultHost="localhost">/<Engine name="Catalina" defaultHost="localhost" jvmRoute="${jvm.route}">/' /usr/local/tomcat/conf/server.xml && \
    sed -i '/<\/Host>/i \        <Valve className="org.apache.catalina.valves.RemoteIpValve" protocolHeader="X-Forwarded-Proto" />' /usr/local/tomcat/conf/server.xml

EXPOSE 8080

# Giới hạn RAM phù hợp gói Free 512MB của Render, hỗ trợ JVM_ROUTE cho cụm Docker LB
CMD ["sh", "-c", "export CATALINA_OPTS=\"-Dport.http=${PORT:-8080} -Djvm.route=${JVM_ROUTE:-node1} -Xms128m -Xmx320m\"; exec catalina.sh run"]
