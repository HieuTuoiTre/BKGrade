<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký - BKGrade Calc</title>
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
            <a href="${pageContext.request.contextPath}/login" class="btn btn-outline-light me-2">Đăng nhập</a>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-warning fw-bold">Đăng ký</a>
        </div>
    </div>
</nav>

<!-- MAIN FORM -->
<main class="container my-auto py-5">
    <div class="row justify-content-center">
        <div class="col-md-6 col-lg-5">
            <div class="card shadow-sm border-0 p-4">
                <div class="text-center mb-4">
                    <div class="bg-warning text-dark rounded-circle d-inline-flex justify-content-center align-items-center mb-3" style="width: 65px; height: 65px;">
                        <i class="fa-solid fa-user-plus fa-xl"></i>
                    </div>
                    <h3 class="fw-bold text-primary mb-1">Tạo Tài Khoản Mới</h3>
                    <p class="text-muted small mb-0">Dành cho sinh viên ĐH Bách Khoa - ĐH Đà Nẵng</p>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="alert alert-danger small"><i class="fa-solid fa-circle-exclamation me-1"></i> <c:out value="${errorMessage}" /></div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="post" id="registerForm">
                    <div class="mb-3">
                        <label for="fullname" class="form-label fw-semibold">Họ và tên</label>
                        <input type="text" id="fullname" name="fullname" class="form-control"
                               value="<c:out value='${param.fullname}' />" maxlength="100" required autofocus>
                    </div>

                    <div class="mb-3">
                        <label for="username" class="form-label fw-semibold">Tên đăng nhập</label>
                        <input type="text" id="username" name="username" class="form-control"
                               value="<c:out value='${param.username}' />" maxlength="50" required>
                    </div>

                    <div class="mb-3">
                        <label for="password" class="form-label fw-semibold">Mật khẩu</label>
                        <div class="input-group">
                            <input type="password" id="password" name="password" class="form-control" minlength="6" required>
                            <button class="btn btn-outline-secondary toggle-pw" type="button" data-target="password">
                                <i class="fa-solid fa-eye"></i>
                            </button>
                        </div>
                        <div class="form-text">Tối thiểu 6 ký tự.</div>
                    </div>

                    <div class="mb-4">
                        <label for="confirmPassword" class="form-label fw-semibold">Xác nhận mật khẩu</label>
                        <div class="input-group">
                            <input type="password" id="confirmPassword" class="form-control" minlength="6" required>
                            <button class="btn btn-outline-secondary toggle-pw" type="button" data-target="confirmPassword">
                                <i class="fa-solid fa-eye"></i>
                            </button>
                        </div>
                        <div id="regPwMismatch" class="text-danger small mt-1 d-none">
                            Mật khẩu xác nhận không khớp!
                        </div>
                    </div>

                    <button type="submit" class="btn btn-warning w-100 fw-bold py-2">Đăng ký tài khoản</button>
                </form>

                <div class="text-center mt-4 small">
                    Đã có tài khoản? <a href="${pageContext.request.contextPath}/login" class="fw-semibold text-decoration-none">Đăng nhập</a>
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
    document.querySelectorAll('.toggle-pw').forEach(btn => {
        btn.addEventListener('click', () => {
            const input = document.getElementById(btn.dataset.target);
            const icon = btn.querySelector('i');
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.replace('fa-eye', 'fa-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.replace('fa-eye-slash', 'fa-eye');
            }
        });
    });

    document.getElementById('registerForm').addEventListener('submit', function (e) {
        const pw = document.getElementById('password').value;
        const confirm = document.getElementById('confirmPassword').value;
        const feedback = document.getElementById('regPwMismatch');
        if (pw !== confirm) {
            e.preventDefault();
            feedback.classList.remove('d-none');
        } else {
            feedback.classList.add('d-none');
        }
    });
</script>
</body>
</html>