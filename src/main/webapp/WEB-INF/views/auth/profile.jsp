<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hồ sơ cá nhân - BKGrade Calc</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

<!-- 1. THANH MENU (NAVBAR) -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/grades">
            <i class="fa-solid fa-graduation-cap me-2"></i> BKGrade Calc
        </a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <span class="text-white small me-2 d-none d-sm-inline">
                <i class="fa-solid fa-circle-user me-1"></i>
                <c:out value="${sessionScope.currentUser.fullname}" />
            </span>
            <a href="${pageContext.request.contextPath}/grades" class="btn btn-outline-light btn-sm">
                <i class="fa-solid fa-table-list me-1"></i> Bảng điểm
            </a>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-warning btn-sm fw-bold">
                <i class="fa-solid fa-right-from-bracket me-1"></i> Đăng xuất
            </a>
        </div>
    </div>
</nav>

<!-- 2. NỘI DUNG CHÍNH -->
<main class="container my-5">
    <!-- Thông báo thành công / lỗi -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i>
            <c:out value="${successMessage}" />
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
            <i class="fa-solid fa-triangle-exclamation me-2"></i>
            <c:out value="${errorMessage}" />
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="row g-4">
        <!-- CỘT TRÁI: THẺ THÔNG TIN TÀI KHOẢN -->
        <div class="col-lg-4">
            <div class="card border-0 shadow-sm text-center p-4 h-100">
                <div class="card-body d-flex flex-column">
                    <div class="bg-primary text-white rounded-circle d-inline-flex justify-content-center align-items-center mx-auto mb-3 shadow-sm"
                         style="width: 90px; height: 90px;">
                        <i class="fa-solid fa-user-graduate fa-3x"></i>
                    </div>
                    <h4 class="fw-bold mb-1">
                        <c:out value="${sessionScope.currentUser.fullname}" />
                    </h4>
                    <p class="text-muted small mb-3">
                        @<c:out value="${sessionScope.currentUser.username}" />
                    </p>
                    <div class="mb-4">
                            <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2">
                                <i class="fa-solid fa-shield-halved me-1"></i> Bảo mật BCrypt (12 rounds)
                            </span>
                    </div>

                    <ul class="list-group list-group-flush text-start small mb-4">
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Mã người dùng</span>
                            <span class="fw-semibold">#<c:out value="${sessionScope.currentUser.id}" /></span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Tên đăng nhập</span>
                            <span class="fw-semibold"><c:out value="${sessionScope.currentUser.username}" /></span>
                        </li>
                        <li class="list-group-item d-flex justify-content-between px-0">
                            <span class="text-muted">Trạng thái phiên</span>
                            <span class="text-success fw-semibold">Đang hoạt động</span>
                        </li>
                    </ul>

                    <div class="mt-auto d-grid gap-2">
                        <a href="${pageContext.request.contextPath}/grades" class="btn btn-primary fw-bold">
                            <i class="fa-solid fa-calculator me-2"></i>Quay lại Bảng điểm
                        </a>
                        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-danger">
                            <i class="fa-solid fa-right-from-bracket me-2"></i>Đăng xuất khỏi hệ thống
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- CỘT PHẢI: CÀI ĐẶT TÀI KHOẢN & BẢO MẬT -->
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white border-bottom pt-3 px-4">
                    <ul class="nav nav-tabs card-header-tabs" id="profileTabs" role="tablist">
                        <li class="nav-item" role="presentation">
                            <button class="nav-link ${activeTab == 'password' ? '' : 'active'} fw-semibold"
                                    id="info-tab" data-bs-toggle="tab" data-bs-target="#info-pane"
                                    type="button" role="tab">
                                <i class="fa-solid fa-id-card me-2"></i>Thông tin cá nhân
                            </button>
                        </li>
                        <li class="nav-item" role="presentation">
                            <button class="nav-link ${activeTab == 'password' ? 'active' : ''} fw-semibold"
                                    id="security-tab" data-bs-toggle="tab" data-bs-target="#security-pane"
                                    type="button" role="tab">
                                <i class="fa-solid fa-key me-2"></i>Đổi mật khẩu
                            </button>
                        </li>
                    </ul>
                </div>

                <div class="card-body p-4">
                    <div class="tab-content" id="profileTabsContent">
                        <!-- TAB 1: CẬP NHẬT HỌ TÊN -->
                        <div class="tab-pane fade ${activeTab == 'password' ? '' : 'show active'}"
                             id="info-pane" role="tabpanel">
                            <h5 class="fw-bold mb-3">Chỉnh sửa thông tin hiển thị</h5>
                            <form action="${pageContext.request.contextPath}/profile" method="post">
                                <input type="hidden" name="action" value="updateProfile">

                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Tên đăng nhập</label>
                                    <input type="text" class="form-control bg-light"
                                           value="<c:out value='${sessionScope.currentUser.username}' />"
                                           disabled readonly>
                                    <div class="form-text">Tên đăng nhập là định danh duy nhất và không thể thay đổi.</div>
                                </div>

                                <div class="mb-4">
                                    <label for="fullname" class="form-label fw-semibold">Họ và tên sinh viên</label>
                                    <input type="text" id="fullname" name="fullname" class="form-control"
                                           value="<c:out value='${sessionScope.currentUser.fullname}' />"
                                           maxlength="100" required>
                                </div>

                                <button type="submit" class="btn btn-primary px-4 fw-bold">
                                    <i class="fa-solid fa-floppy-disk me-2"></i>Lưu thay đổi
                                </button>
                            </form>
                        </div>

                        <!-- TAB 2: ĐỔI MẬT KHẨU -->
                        <div class="tab-pane fade ${activeTab == 'password' ? 'show active' : ''}"
                             id="security-pane" role="tabpanel">
                            <h5 class="fw-bold mb-3">Thay đổi mật khẩu đăng nhập</h5>
                            <form action="${pageContext.request.contextPath}/profile" method="post" id="changePasswordForm">
                                <input type="hidden" name="action" value="changePassword">

                                <div class="mb-3">
                                    <label for="currentPassword" class="form-label fw-semibold">Mật khẩu hiện tại</label>
                                    <div class="input-group">
                                        <input type="password" id="currentPassword" name="currentPassword"
                                               class="form-control" required>
                                        <button class="btn btn-outline-secondary toggle-pw" type="button" data-target="currentPassword">
                                            <i class="fa-solid fa-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <label for="newPassword" class="form-label fw-semibold">Mật khẩu mới</label>
                                    <div class="input-group">
                                        <input type="password" id="newPassword" name="newPassword"
                                               class="form-control" minlength="6" required>
                                        <button class="btn btn-outline-secondary toggle-pw" type="button" data-target="newPassword">
                                            <i class="fa-solid fa-eye"></i>
                                        </button>
                                    </div>
                                    <div class="form-text">Tối thiểu 6 ký tự.</div>
                                    <%--same password in all 3 fields--%>
                                    <div id="samePwFeedback" class="text-danger small mt-1 d-none">
                                        <i class="fa-solid fa-circle-exclamation me-1"></i>
                                        Mật khẩu mới không được trùng với mật khẩu hiện tại!
                                    </div>
                                </div>

                                <div class="mb-4">
                                    <label for="confirmPassword" class="form-label fw-semibold">Xác nhận mật khẩu mới</label>
                                    <div class="input-group">
                                        <input type="password" id="confirmPassword" name="confirmPassword"
                                               class="form-control" minlength="6" required>
                                        <button class="btn btn-outline-secondary toggle-pw" type="button" data-target="confirmPassword">
                                            <i class="fa-solid fa-eye"></i>
                                        </button>
                                    </div>
                                    <div id="pwMismatchFeedback" class="text-danger small mt-1 d-none">
                                        Mật khẩu xác nhận không khớp!
                                    </div>
                                </div>

                                <button type="submit" class="btn btn-warning px-4 fw-bold">
                                    <i class="fa-solid fa-lock me-2"></i>Cập nhật mật khẩu
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

<!-- 3. CHÂN TRANG (FOOTER) -->
<footer class="py-4 bg-dark text-white text-center mt-auto">
    <div class="container">
        <p class="mb-0 small">© 2026 BKGrade Calc. Dự án môn học Công nghệ Web.</p>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Ẩn / hiện mật khẩu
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

    // Kiểm tra khớp mật khẩu mới trước khi gửi form
    document.getElementById('changePasswordForm').addEventListener('submit', function (e) {
        const currentPw = document.getElementById('currentPassword').value;
        const newPw = document.getElementById('newPassword').value;
        const confirmPw = document.getElementById('confirmPassword').value;

        const sameFeedback = document.getElementById('samePwFeedback');
        const mismatchFeedback = document.getElementById('pwMismatchFeedback');

        let hasError = false;

        if (currentPw && newPw && currentPw === newPw) {
            sameFeedback.classList.remove('d-none');
            hasError = true;
        } else {
            sameFeedback.classList.add('d-none');
        }

        if (newPw !== confirmPw) {
            mismatchFeedback.classList.remove('d-none');
            hasError = true;
        } else {
            mismatchFeedback.classList.add('d-none');
        }

        if (hasError) {
            e.preventDefault();
        }
    });
</script>
</body>
</html>