# Load Balancing Architecture (Apache HTTP Server + 2 Tomcat Nodes)

Tài liệu và cấu hình triển khai **Cân bằng tải (Load Balancing)** cho **BKGrade Calc** bằng **Apache HTTP Server** (`mod_proxy_balancer`, thuật toán `byrequests` + `stickysession=JSESSIONID`) điều phối lưu lượng tới **2 Apache Tomcat 9 nodes** dùng chung một **TiDB Cloud Database** (với Custom JDBC Connection Pool ở tầng ứng dụng).

---

## Kiến trúc tổng quan

```
Client Browser (http://localhost/...)
        │
        ▼
Apache HTTP Server (Port 80 - Reverse Proxy & Load Balancer)
  ├── lbmethod=byrequests (Round-Robin theo request)
  └── stickysession=JSESSIONID|jsessionid (ghim phiên theo jvmRoute)
        │
        ├──▶ Tomcat Node 1 (:8080, jvmRoute="node1") ──┐
        │                                               ├──▶ TiDB Cloud (MySQL-compatible)
        └──▶ Tomcat Node 2 (:8081, jvmRoute="node2") ──┘
```

---

## Hỗ trợ sẵn trong Source Code ứng dụng

- **`src/main/webapp/WEB-INF/web.xml`**: Khai báo `<distributable/>` chuẩn Servlet spec cho môi trường multi-node cluster.
- **`src/main/java/com/gradecalc/model/Bean/User.java`**: Implements `java.io.Serializable` để session (`User` object trong `HttpSession`) an toàn khi phân tán/migrate giữa các node.
- **`src/main/java/com/gradecalc/config/CustomConnectionPool.java`**: Connection Pool tự viết sử dụng `Semaphore` + lock-free borrow + kiểm tra idle `isValid(1)` (> 30s) để mỗi node Tomcat kết nối ổn định tới TiDB Cloud.
- **Nhận diện Node trực quan**:
  - Header HTTP `X-Served-By-Port` trả về từ `GradeController`.
  - Badge `Node :<port>` ở footer của `dashboard.jsp` (hiển thị `:8080` hoặc `:8081` khi chạy cụm local).

---

## Cách 1: Chạy bằng Docker Compose (Khuyên dùng để tái lập nhanh)

Chuẩn bị biến môi trường kết nối Database (ví dụ file `.env` đặt tại `deploy/load-balancer/.env`, **không commit lên Git**):

```env
DB_URL=jdbc:mysql://<HOST>:4000/BKGRADE?useSSL=true&characterEncoding=UTF-8&autoReconnect=true&rewriteBatchedStatements=true
DB_USER=<USERNAME>
DB_PASSWORD=<PASSWORD>
```

Khởi động cả cụm (Apache LB `:80` + Tomcat Node 1 `:8080` + Tomcat Node 2 `:8081`):

```bash
cd deploy/load-balancer
docker compose up -d --build
```

Kiểm tra:
- Ứng dụng qua Load Balancer: `http://localhost/`
- Bảng giám sát Apache Balancer Manager: `http://localhost/balancer-manager`
- Tắt cụm: `docker compose down`

---

## Cách 2: Chạy trực tiếp trên Windows với Apache XAMPP + 2 Tomcat

### 1. Cấu hình 2 Tomcat Nodes (`conf/server.xml`)
- **Node 1** (`C:\apache-tomcat-9.0.123`):
  ```xml
  <Server port="8005" shutdown="SHUTDOWN">
    ...
    <Connector port="8080" protocol="HTTP/1.1" ... />
    <Engine name="Catalina" defaultHost="localhost" jvmRoute="node1">
  ```
- **Node 2** (`C:\tomcat-node-2`):
  ```xml
  <Server port="8006" shutdown="SHUTDOWN">
    ...
    <Connector port="8081" protocol="HTTP/1.1" ... />
    <Engine name="Catalina" defaultHost="localhost" jvmRoute="node2">
  ```

### 2. Cấu hình Apache XAMPP (`httpd.conf` + `httpd-gradecalc-lb.conf`)
1. Copy `deploy/load-balancer/httpd-gradecalc-lb.conf` vào `C:\xampp\apache\conf\extra\httpd-gradecalc-lb.conf`.
2. Trong `C:\xampp\apache\conf\httpd.conf`, bỏ dấu `#` ở 4 module:
   - `LoadModule proxy_module modules/mod_proxy.so`
   - `LoadModule proxy_http_module modules/mod_proxy_http.so`
   - `LoadModule proxy_balancer_module modules/mod_proxy_balancer.so`
   - `LoadModule lbmethod_byrequests_module modules/mod_lbmethod_byrequests.so`
3. Thêm dòng cuối file `httpd.conf`:
   ```apache
   Include conf/extra/httpd-gradecalc-lb.conf
   ```

### 3. Script khởi động nhanh cả cụm trên Windows
- Khởi động 2 Tomcat Nodes + Apache Load Balancer: chạy `scripts/start-cluster.bat` (hoặc `scripts/start-cluster.ps1`).
- Dừng cụm: chạy `scripts/stop-cluster.bat` (hoặc `scripts/stop-cluster.ps1`).
- Kiểm tra trên trình duyệt:
  - Truy cập `http://localhost/grade-calculator` (theo dõi badge `Node :8080` / `Node :8081` ở footer và header `X-Served-By-Port`).
  - Truy cập `http://localhost/balancer-manager` để xem thống kê `Elected` giữa `node1` và `node2`.
