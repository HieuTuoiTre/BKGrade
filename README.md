# 🎓 DUT Grade Calculator (BKGrade Calc)

> **Hệ thống Quản lý Bảng điểm, Bóc tách Điểm tự động từ sv.dut.udn.vn & Bộ mô phỏng Dự đoán Mục tiêu GPA dành riêng cho sinh viên Đại học Bách Khoa - Đại học Đà Nẵng (DUT).**

🌐 **Live Demo (Render + TiDB Cloud):** [https://bkgrade.onrender.com](https://bkgrade.onrender.com)

---

## 📌 Mục lục
1. [Giới thiệu dự án](#-giới-thiệu-dự-án)
2. [Tính năng nổi bật](#-tính-năng-nổi-bật)
3. [Công nghệ sử dụng](#-công-nghệ-sử-dụng-tech-stack)
4. [Cấu trúc thư mục](#-cấu-trúc-thư-mục-dự-án)
5. [Quy chế tính điểm chuẩn DUT](#-quy-chế-tính-điểm-chuẩn-dut)
6. [Hướng dẫn cài đặt & Chạy ứng dụng](#-hướng-dẫn-cài-đặt--chạy-ứng-dụng)
7. [Kiến trúc Cân bằng tải (Load Balancing) & Cloud](#-kiến-trúc-cân-bằng-tải-load-balancing--cloud)
8. [Hướng dẫn sử dụng chi tiết](#-hướng-dẫn-sử-dụng-chi-tiết)
9. [Quy trình phát triển & Git Workflow](#-quy-trình-phát-triển--git-workflow)

---

## 📖 Giới thiệu dự án

**BKGrade Calc** ra đời nhằm giải quyết những khó khăn thực tế của sinh viên Bách Khoa Đà Nẵng trong việc theo dõi điểm học tập:
* Trang tín chỉ `sv.dut.udn.vn` có giao diện điểm phân tán, không có công cụ tính ngược xem thi cuối kỳ cần mấy điểm để qua môn hay đạt A/B+.
* Điểm CPA toàn khóa tính toán phức tạp do mỗi môn có công thức trọng số khác nhau (`[GK]`, `[BT]`, `[CK]`, `[QT]`, `[TH]`, `[DA]`, `[BV]`) và các môn 0 tín chỉ (GDTC, GDQP) không tham gia tính điểm.
* Sinh viên thiếu một công cụ mô phỏng giả lập: *"Nếu kỳ này mình được các điểm này thì CPA sẽ nhảy lên bao nhiêu? Cần học những môn nào để kéo CPA lên 3.2 (Bằng Giỏi)?"*.

Hệ thống **BKGrade Calc** cung cấp giải pháp toàn diện từ bóc tách dữ liệu 1 chạm, quản lý điểm, tính toán CPA chuẩn quy chế, bộ mô phỏng chiến lược điểm số thời gian thực cho đến kiến trúc triển khai cụm Load Balancing đa node.

---

## 🚀 Tính năng nổi bật

### 1. ⚡ Bóc tách bảng điểm thông minh 1 chạm (DUT Smart Parser)
* Không cần nhập liệu thủ công từng môn!
* Chỉ cần vào trang `sv.dut.udn.vn` → **Kết quả học tập** → Quét chuột tô các dòng và bấm `Ctrl + C` → Dán vào hệ thống.
* Thuật toán bóc tách tự động nhận diện: Tên môn, Số tín chỉ, Học kỳ, 7 cột điểm thành phần (`BT`, `BV`, `CK`, `DA`, `GK`, `QT`, `TH`), Công thức môn học và Trạng thái môn đang học.

### 2. 🧮 Tính điểm CPA/GPA chuẩn quy chế đào tạo tín chỉ DUT
* Tự động nhận diện công thức điểm (ví dụ: `[GK]*0.20+[BT]*0.20+[CK]*0.60`, `[QT]*0.40+[BV]*0.60`...).
* Tự động loại trừ các môn 0 tín chỉ (GDTC, GDQP), các môn chưa có kết quả (đang học) và điểm dự đoán giả định (`is_predicted`) khỏi CPA tích lũy chính thức.
* Quy đổi chính xác từ Thang điểm 10 → Thang điểm 4 → Điểm chữ (`A`, `B+`, `B`, `C+`, `C`, `D+`, `D`, `F`) theo đúng quy chế DUT.
* Bảng thống kê chi tiết theo từng học kỳ và toàn khóa (Tổng TC tích lũy, CPA hệ 4, CPA hệ 10, Xếp loại học lực).

### 3. 🎯 Dự đoán điểm thành phần môn học (Course Target Solver)
* Trả lời câu hỏi: *"Môn này đã có GK = 8, BT = 7, vậy thi cuối kỳ (CK) cần tối thiểu mấy điểm để được A, B+, B...?"*.
* Tự động giải phương trình trọng số tuyến tính và hiển thị bảng điểm CK cần đạt tương ứng từng mốc điểm chữ.
* **1-Click Autofill:** Bấm trực tiếp vào mốc điểm mong muốn → Hệ thống tự điền điểm thi CK dự kiến và tự cập nhật điểm tổng kết.

### 4. 🪄 Bộ mô phỏng mục tiêu GPA thời gian thực (GPA Goal Sandbox)
* **Chế độ Thử nghiệm an toàn (Sandbox):** Thử nghiệm hàng chục kịch bản điểm số trong RAM trình duyệt mà không làm sai lệch bảng điểm thật trong CSDL.
* **Tách biệt điểm dự kiến (`is_predicted`):** Lưu kịch bản dự kiến vào CSDL mà vẫn gắn cờ `is_predicted` để tách bạch với điểm chính thức.
* **Live KPI:** Kéo chọn điểm chữ (`A` → `F`) cho các môn đang học → Thước đo tiến độ và CPA dự phóng nhảy số tức thì.
* **Smart Optimizer (Gợi ý kịch bản tối ưu):**
  * Nhập mốc CPA mục tiêu (ví dụ `3.20` - Bằng Giỏi, `3.60` - Bằng Xuất sắc) → Bấm *"Gợi ý kịch bản"*.
  * Sinh 2 kịch bản: **Kịch bản Đồng đều (An toàn)** và **Kịch bản Tối ưu tín chỉ (Chiến lược)**.

### 5. 🛠️ Quản lý học phần linh hoạt & Xóa hàng loạt (Bulk Delete)
* Thêm môn học thủ công với các mẫu công thức phổ biến (Chuẩn 20-20-60, PBL 30-70, PBL 40-60, 100% Cuối kỳ...).
* Chỉnh sửa điểm số, sửa công thức hoặc xóa từng môn nhanh chóng.
* **Xóa hàng loạt (Bulk Delete):** Checkbox chọn từng dòng hoặc chọn tất cả (Select All) trên bảng điểm, đi kèm Modal xác nhận và xử lý batch SQL (`deleteGradesBatch`).

### 6. 🛡️ Bảo mật, Hiệu năng & Sẵn sàng cho Cluster
* **Chống lỗ hổng Web:** Bảo vệ CSRF token cho toàn bộ request thay đổi dữ liệu (`POST`), kiểm tra quyền sở hữu bản ghi chống IDOR (`WHERE id = ? AND user_id = ?`), escape đầu ra chống XSS (`fn:escapeXml`), thiết lập Security Headers (`X-Content-Type-Options`, `X-Frame-Options`).
* **Externalized Config:** Tách thông tin kết nối CSDL ra biến môi trường (`DB_URL`, `DB_USER`, `DB_PASSWORD`) hoặc file `db.properties` (đã gitignore).
* **Custom Connection Pool:** Tự xây dựng bằng `Semaphore` và hàng đợi lock-free, tự kiểm tra `isValid(1)` với kết nối idle > 30 giây và thu hồi tài nguyên an toàn khi dừng server.

---

## 💻 Công nghệ sử dụng (Tech Stack)

| Tầng (Layer) | Công nghệ | Chi tiết |
| :--- | :--- | :--- |
| **Backend** | Java Servlet / JSP (Java 21) | `HttpServlet`, JSP 2.3, JSTL 1.2 |
| **Web Server** | Apache Tomcat 9.0.x | Servlet API 4.0 (`javax.servlet`), `<distributable/>` |
| **Load Balancer** | Apache HTTP Server 2.4 | `mod_proxy_balancer` (`lbmethod=byrequests`, `stickysession=JSESSIONID`) |
| **Cơ sở dữ liệu** | MySQL 8.0 / TiDB Cloud | TiDB Cloud Serverless (MySQL-compatible) |
| **Connection Pool** | Custom Connection Pool | `CustomConnectionPool.java` dùng `Semaphore`, kiểm tra `isValid(1)` |
| **Container & Cloud** | Docker & Render | Multi-stage `Dockerfile` (Maven + Tomcat 9), live tại Render |
| **Testing & Build** | Apache Maven & JUnit 4 | Maven Wrapper (`mvnw`), đóng gói `WAR`, 7 Unit Tests |
| **Frontend** | Bootstrap 5.3.3 + Vanilla JS | Bootstrap Nav-Pills/Modal, FontAwesome 6, ES6 (`dashboard.js`, `simulator.js`) |

---

## 📁 Cấu trúc thư mục dự án

```text
grade-calculator/
├── database/
│   ├── schema.sql                                  # DDL khởi tạo bảng users, courses, grades
│   ├── migration_v2.sql                            # Migration thêm cột credits & is_predicted
│   ├── courses.sql                                 # Dữ liệu mẫu danh mục môn học
│   └── grades.sql                                  # Dữ liệu mẫu bảng điểm
├── deploy/
│   └── load-balancer/
│       ├── apache-docker-lb.conf                   # Cấu hình Apache LB cho Docker Compose
│       ├── docker-compose.yml                      # Cụm 1 Apache LB + 2 Tomcat Nodes
│       ├── httpd-gradecalc-lb.conf                 # Cấu hình Apache LB cho XAMPP Windows
│       └── README.md                               # Hướng dẫn chi tiết kiến trúc Load Balancing
├── docs/                                           # Tài liệu đặc tả thiết kế & kế hoạch
├── scripts/
│   ├── start-cluster.bat / .ps1                    # Khởi động nhanh cụm 2 Tomcat + Apache trên Windows
│   └── stop-cluster.bat / .ps1                     # Dừng nhanh cụm 2 Tomcat + Apache trên Windows
├── src/
│   ├── main/
│   │   ├── java/com/gradecalc/
│   │   │   ├── config/
│   │   │   │   └── CustomConnectionPool.java       # Connection Pool (Semaphore + isValid)
│   │   │   ├── controller/
│   │   │   │   ├── AuthController.java             # Đăng nhập, đăng ký, hồ sơ (Track A)
│   │   │   │   └── GradeController.java            # Bảng điểm, import, CRUD, bulk delete, sandbox (Track B)
│   │   │   ├── filter/
│   │   │   │   ├── AuthFilter.java                 # Kiểm tra phiên đăng nhập
│   │   │   │   └── EncodingFilter.java             # Thiết lập UTF-8
│   │   │   └── model/
│   │   │       ├── Bean/                           # Course, Grade, SemesterSummary, User (Serializable)
│   │   │       ├── Bo/                             # DutParserBO, GradeCalculatorBO, UserBO
│   │   │       └── Dao/                            # CourseDAO, GradeDAO, UserDAO
│   │   ├── resources/
│   │   │   └── db.properties.example               # Mẫu cấu hình CSDL (copy thành db.properties)
│   │   └── webapp/
│   │       ├── assets/
│   │       │   ├── css/style.css                   # Giao diện tùy chỉnh
│   │       │   └── js/
│   │       │       ├── dashboard.js                # Modal sửa điểm, chọn hàng loạt & Bulk Delete
│   │       │       └── simulator.js                # Engine dự đoán điểm & bộ mô phỏng GPA Sandbox
│   │       └── WEB-INF/
│   │           ├── views/
│   │           │   ├── auth/                       # login.jsp, register.jsp, profile.jsp
│   │           │   └── grades/dashboard.jsp        # Bảng điểm chính thức & Tab Sandbox
│   │           └── web.xml                         # Cấu hình Servlet & <distributable/>
│   └── test/
│       └── java/com/gradecalc/                     # Unit Tests (JUnit 4) cho Parser, Calculator, Bulk Delete
├── .dockerignore                                   # Loại trừ file không cần thiết khỏi Docker context
├── Dockerfile                                      # Multi-stage build triển khai Render & Docker Cluster
├── pom.xml                                         # Cấu hình Maven dependencies
└── README.md                                       # Tài liệu hướng dẫn dự án
```

---

## 📐 Quy chế tính điểm chuẩn DUT

Hệ thống áp dụng nghiêm ngặt quy chế đào tạo theo hệ thống tín chỉ của Đại học Bách Khoa - ĐHĐN:

### 1. Bảng quy đổi Thang điểm 10 sang Thang điểm 4 & Điểm chữ
| Điểm Thang 10 | Điểm Thang 4 | Điểm chữ | Xếp loại tương ứng |
| :---: | :---: | :---: | :--- |
| **8.5 – 10.0** | **4.0** | **A** | Giỏi / Xuất sắc |
| **8.0 – 8.4** | **3.5** | **B+** | Khá giỏi |
| **7.0 – 7.9** | **3.0** | **B** | Khá |
| **6.5 – 6.9** | **2.5** | **C+** | Trung bình khá |
| **5.5 – 6.4** | **2.0** | **C** | Trung bình |
| **5.0 – 5.4** | **1.5** | **D+** | Trung bình yếu |
| **4.0 – 4.9** | **1.0** | **D** | Yếu (Vừa đủ qua môn) |
| **< 4.0** | **0.0** | **F** | Kém (Phải học lại) |

### 2. Quy tắc tính CPA tích lũy

$$CPA = \frac{\sum (\text{Tín chỉ}_i \times \text{Điểm hệ 4}_i)}{\sum \text{Tín chỉ}_i}$$

* **Ngoại lệ:** Môn 0 tín chỉ (GDTC, GDQP), các môn chưa có điểm tổng kết (đang học) và điểm dự đoán (`is_predicted = true`) **không tính** vào CPA chính thức.

---

## 🛠️ Hướng dẫn cài đặt & Chạy ứng dụng

### 1. Yêu cầu môi trường
* **Java SDK:** Phiên bản 21 trở lên (khuyến nghị JDK 21).
* **Apache Tomcat:** Phiên bản 9.0.x.
* **CSDL:** MySQL 8.0+ hoặc TiDB Cloud (chạy script `database/schema.sql`, nếu nâng cấp từ bản cũ thì chạy thêm `database/migration_v2.sql`).
* **Maven:** Đã tích hợp sẵn Maven Wrapper (`mvnw`), không bắt buộc cài Maven ngoài.

### 2. Cấu hình kết nối CSDL
Hệ thống ưu tiên đọc biến môi trường (`DB_URL`, `DB_USER`, `DB_PASSWORD`), nếu không có sẽ đọc từ `src/main/resources/db.properties`:
1. Copy `src/main/resources/db.properties.example` thành `src/main/resources/db.properties` *(file này đã được `.gitignore` để không lộ mật khẩu)*.
2. Điền thông số kết nối `db.url`, `db.user`, `db.password` trỏ tới MySQL/TiDB Cloud của bạn.

### 3. Chạy Unit Tests & Biên dịch
```powershell
# Chạy toàn bộ Unit Tests (JUnit 4 - 7 test cases)
.\mvnw test

# Biên dịch và đóng gói thư mục exploded cho Tomcat local
.\mvnw compile war:exploded
```

### 4. Cấu hình Tomcat chạy trực tiếp (Single Node)
1. Tạo file Context XML tại `<TOMCAT_HOME>\conf\Catalina\localhost\grade-calculator.xml`:
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <Context docBase="<ĐƯỜNG_DẪN_ĐẾN_DỰ_ÁN>\target\grade-calculator" reloadable="true">
   </Context>
   ```
2. Khởi động Tomcat (`bin\startup.bat`) và truy cập: `http://localhost:8080/grade-calculator/grades`.

---

## ⚖️ Kiến trúc Cân bằng tải (Load Balancing) & Cloud

Toàn bộ cấu hình và hướng dẫn triển khai cụm đa node đã được đóng gói trực tiếp trong mã nguồn:

* **Thư mục [`deploy/load-balancer/`](deploy/load-balancer/README.md):**
  * Kiến trúc **Apache HTTP Server (`mod_proxy_balancer`)** ở cổng `80` phân phối request (`lbmethod=byrequests`) kèm **Sticky Session** (`stickysession=JSESSIONID|jsessionid`) tới **2 node Apache Tomcat 9** (`node1` ở `:8080`, `node2` ở `:8081`) dùng chung **TiDB Cloud**.
  * Hỗ trợ 2 cách dựng cụm:
    1. **Docker Compose** ([`deploy/load-balancer/docker-compose.yml`](deploy/load-balancer/docker-compose.yml)) — dựng ngay cụm `apache-lb` + `tomcat-node1` + `tomcat-node2` bằng 1 lệnh `docker compose up -d --build`.
    2. **XAMPP Apache + 2 Tomcat trên Windows** ([`deploy/load-balancer/httpd-gradecalc-lb.conf`](deploy/load-balancer/httpd-gradecalc-lb.conf) và [`scripts/start-cluster.bat`](scripts/start-cluster.bat)).
  * Nhận diện trực quan node xử lý qua HTTP response header `X-Served-By-Port`, badge `Node :<port>` ở footer `dashboard.jsp` và trang giám sát `/balancer-manager`.
* **Triển khai Cloud với Docker (`Dockerfile`):**
  * Build multi-stage (`maven:3.9.9-eclipse-temurin-21-alpine` → `tomcat:9.0-jdk21-temurin-jammy`), lắng nghe biến `$PORT` và tự cấu hình `RemoteIpValve` + `JVM_ROUTE`.
  * Đang chạy thực tế tại: **[https://bkgrade.onrender.com](https://bkgrade.onrender.com)**.

---

## 📱 Hướng dẫn sử dụng chi tiết

### 1. Cách bóc tách bảng điểm từ `sv.dut.udn.vn`
1. Đăng nhập vào trang sinh viên DUT: `http://sv.dut.udn.vn`.
2. Vào mục **Kết quả học tập** → **Xem điểm học phần**.
3. Dùng chuột bôi đen toàn bộ các dòng bảng điểm và nhấn `Ctrl + C`.
4. Quay lại trang BKGrade Calc, dán vào ô **"Bóc tách bảng điểm từ DUT"** rồi bấm **"Bóc tách & Lưu điểm"**.

### 2. Cách xem dự đoán điểm thi Cuối kỳ (CK) cần đạt
1. Tại **Tab 1: Bảng điểm chính thức**, bấm nút sửa điểm ở cột Thao tác.
2. Nhập các điểm thành phần đã biết (ví dụ: GK = 8.0, BT = 7.5...).
3. Bên dưới hiển thị khung **"Dự đoán điểm thi Cuối kỳ [CK] cần đạt"** — bấm trực tiếp vào mốc điểm chữ mong muốn để điền tự động vào ô CK.

### 3. Cách sử dụng Bộ mô phỏng mục tiêu GPA (Sandbox)
1. Chuyển sang **Tab 2: `🎯 Dự đoán & Mô phỏng mục tiêu GPA`**.
2. Chọn điểm chữ giả định cho từng môn đang học để xem **CPA dự phóng** nhảy số tức thì.
3. Nhập mốc CPA mong muốn (ví dụ `3.20`) và bấm **"🪄 Gợi ý kịch bản tối ưu để đạt mục tiêu"**, sau đó chọn **"Áp dụng kịch bản"** hoặc **"💾 Lưu điểm dự kiến vào CSDL"**.

---

## 👥 Quy trình phát triển & Git Workflow

Dự án được phân chia thành 2 phân hệ rõ ràng để tránh xung đột mã nguồn:
* **Track A:** Phân hệ Xác thực, Đăng nhập, Đăng ký, Hồ sơ người dùng (`User*`, `Auth*`, `login.jsp`, `register.jsp`, `profile.jsp`).
* **Track B (Nhánh `hieu-sub`):** Phân hệ Quản lý điểm, DUT Parser, Tính điểm & Mô phỏng GPA, Bảo mật/Connection Pool, Load Balancing & Cloud Deployment (`Grade*`, `Course*`, `CustomConnectionPool`, `dashboard.jsp`, `simulator.js`, `dashboard.js`, `deploy/`, `Dockerfile`).

---

## 📄 Bản quyền & Tác giả
* **Đồ án môn học:** Công nghệ Web (CNW) - Trường Đại học Bách Khoa, Đại học Đà Nẵng.
* **Tác giả phát triển:** Hiếu & Nhóm phát triển BKGrade.
* © 2026 DUT Grade Calculator. All rights reserved.
