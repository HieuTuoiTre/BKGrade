<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - BKGrade Calc</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/">
            <i class="fa-solid fa-graduation-cap me-2"></i> BKGrade Calc
        </a>
        <div class="ms-auto">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light me-2 active">Đăng nhập</a>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-warning fw-bold">Đăng ký</a>
        </div>
    </div>
</nav>

<!-- MAIN FORM -->
<main class="container my-auto py-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-4">
            <div class="card shadow-sm border-0 p-4">
                <div class="text-center mb-4">
                    <div class="bg-primary text-white rounded-circle d-inline-flex justify-content-center align-items-center mb-3" style="width: 65px; height: 65px;">
                        <i class="fa-solid fa-right-to-bracket fa-xl"></i>
                    </div>
                    <h3 class="fw-bold text-primary mb-1">Đăng Nhập</h3>
                    <p class="text-muted small mb-0">Truy cập bảng điểm học tập của bạn</p>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger small"><i class="fa-solid fa-circle-exclamation me-1"></i> <c:out value="${errorMessage}" /></div>
                </c:if>
                <c:if test="${param.registered == 'true'}">
                    <div class="alert alert-success small"><i class="fa-solid fa-circle-check me-1"></i> Đăng ký thành công! Vui lòng đăng nhập.</div>
                </c:if>
                <c:if test="${param.error == 'unauthorized'}">
                    <div class="alert alert-warning small"><i class="fa-solid fa-lock me-1"></i> Vui lòng đăng nhập để tiếp tục.</div>
                </c:if>

                <form action="${pageContext.request.contextPath}/login" method="post">
                    <div class="mb-3">
                        <label for="username" class="form-label fw-semibold">Tên đăng nhập</label>
                        <input type="text" id="username" name="username" class="form-control"
                               value="<c:out value='${param.username}' />" required autofocus>
                    </div>
                    <div class="mb-4">
                        <label for="password" class="form-label fw-semibold">Mật khẩu</label>
                        <div class="input-group">
                            <input type="password" id="password" name="password" class="form-control" required>
                            <button class="btn btn-outline-secondary" type="button" id="toggleLoginPw">
                                <i class="fa-solid fa-eye"></i>
                            </button>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-primary w-100 fw-bold py-2">Đăng nhập</button>
                </form>

                <div class="text-center mt-4 small">
                    Chưa có tài khoản? <a href="${pageContext.request.contextPath}/register" class="fw-semibold text-decoration-none">Đăng ký ngay</a>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- FOOTER -->
<footer class="py-4 bg-dark text-white text-center mt-auto">
    <div class="container">
        <p class="mb-0 small">© 2026 BKGrade Calc. Dự án môn học Công nghệ Web.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.getElementById('toggleLoginPw').addEventListener('click', function () {
        const input = document.getElementById('password');
        const icon = this.querySelector('i');
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    });
</script>
</body>
</html>