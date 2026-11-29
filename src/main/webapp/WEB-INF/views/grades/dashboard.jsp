<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bảng Điểm Học Tập - BKGrade Calc</title>
    <!-- Bootstrap 5 CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome Icon -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <!-- Custom CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body class="bg-light d-flex flex-column min-vh-100">

    <!-- 1. THANH MENU (NAVBAR) -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary sticky-top shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/profile">
                <i class="fa-solid fa-graduation-cap me-2"></i> BKGrade Calc
            </a>
            <div class="ms-auto d-flex align-items-center gap-2">
            <span class="text-white small me-2">
                <i class="fa-solid fa-circle-user me-1"></i>
                <c:out value="${sessionScope.currentUser.fullname}" default="Sinh viên DUT" />
            </span>
                <a href="${pageContext.request.contextPath}/profile" class="btn btn-outline-light btn-sm">
                    <i class="fa-solid fa-user me-1"></i> Hồ sơ
                </a>
                <a href="${pageContext.request.contextPath}/logout" class="btn btn-warning btn-sm fw-bold">
                    <i class="fa-solid fa-right-from-bracket me-1"></i> Đăng xuất
                </a>
            </div>
        </div>
    </nav>

    <!-- NỘI DUNG CHÍNH (Dùng container-fluid để hiển thị trọn vẹn mọi cột) -->
    <main class="container-fluid px-lg-4 px-3 my-4 flex-grow-1">

        <!-- 2. THÔNG BÁO (LỖI / THÀNH CÔNG) -->
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger alert-dismissible fade show shadow-sm" role="alert">
                <i class="fa-solid fa-triangle-exclamation me-2"></i>${errorMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm" role="alert">
                <i class="fa-solid fa-circle-check me-2"></i>${successMessage}
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <!-- 3. KHỐI THỐNG KÊ (3 CARDS) -->
        <div class="row g-3 mb-4">
            <!-- Thẻ Tổng tín chỉ -->
            <div class="col-md-4">
                <div class="card card-stat shadow-sm border-0 border-primary h-100">
                    <div class="card-body d-flex align-items-center">
                        <div class="bg-primary text-white rounded-circle p-3 me-3">
                            <i class="fa-solid fa-book-bookmark fa-2x"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold text-uppercase">Tín chỉ tích lũy (CPA)</div>
                            <h3 class="fw-bold mb-0 text-primary">
                                <fmt:formatNumber value="${not empty totalSummary ? totalSummary.totalCredits : 0}" pattern="#.#"/> 
                                <span class="fs-6 text-muted fw-normal">TC</span>
                            </h3>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Thẻ Điểm TB (GPA) -->
            <div class="col-md-4">
                <div class="card card-stat shadow-sm border-0 border-warning h-100">
                    <div class="card-body d-flex align-items-center">
                        <div class="bg-warning text-dark rounded-circle p-3 me-3">
                            <i class="fa-solid fa-chart-line fa-2x"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold text-uppercase">Điểm trung bình (CPA)</div>
                            <h3 class="fw-bold mb-0 text-warning">
                                ${not empty totalSummary ? totalSummary.gpa4 : 0.0} 
                                <span class="fs-6 text-muted fw-normal">/ 4.0 (${not empty totalSummary ? totalSummary.gpa10 : 0.0} / 10)</span>
                            </h3>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Thẻ Xếp loại học lực -->
            <div class="col-md-4">
                <div class="card card-stat shadow-sm border-0 border-success h-100">
                    <div class="card-body d-flex align-items-center">
                        <div class="bg-success text-white rounded-circle p-3 me-3">
                            <i class="fa-solid fa-award fa-2x"></i>
                        </div>
                        <div>
                            <div class="text-muted small fw-semibold text-uppercase">Xếp loại học lực</div>
                            <h3 class="fw-bold mb-0 text-success">${not empty totalSummary ? totalSummary.academicRank : 'Chưa có'}</h3>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 4. KHỐI NHẬP LIỆU (DÁN BẢNG ĐIỂM) -->
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-header bg-white py-3">
                <h5 class="fw-bold mb-0 text-primary">
                    <i class="fa-solid fa-paste me-2"></i>Bóc tách bảng điểm từ DUT
                </h5>
            </div>
            <div class="card-body">
                <form action="grades" method="post">
                    <input type="hidden" name="action" value="import">
                    <div class="mb-3">
                        <label for="rawDutText" class="form-label text-muted">
                            Vào <code>sv.dut.udn.vn</code> ➔ <strong>Kết quả học tập</strong> ➔ Quét chuột tô các dòng (hỗ trợ cả các môn đang học và 7 cột điểm thành phần) ➔ <code>Ctrl + C</code> và dán vào đây:
                        </label>
                        <textarea class="form-control font-monospace" id="rawDutText" name="rawDutText" rows="4" 
                                  placeholder="Dán toàn bộ các dòng copy từ bảng điểm sv.dut.udn.vn vào đây..." required></textarea>
                    </div>
                    <div class="d-flex justify-content-between align-items-center flex-wrap gap-2">
                        <small class="text-muted">
                            <i class="fa-solid fa-circle-info me-1"></i>Tự động tính điểm theo công thức, bỏ qua môn 0 TC & môn chưa có kết quả khi tính CPA tích lũy.
                        </small>
                        <button type="submit" class="btn btn-primary px-4 fw-semibold shadow-sm">
                            <i class="fa-solid fa-calculator me-1"></i>Bóc tách & Lưu điểm
                        </button>
                    </div>
                </form>
            </div>
        </div>

        <!-- 5. KHỐI BẢNG ĐIỂM CHI TIẾT -->
        <div class="card shadow-sm border-0 mb-4">
            <div class="card-header bg-white py-3 d-flex justify-content-between align-items-center flex-wrap gap-2">
                <div class="d-flex align-items-center">
                    <h5 class="fw-bold mb-0 text-dark me-2">
                        <i class="fa-solid fa-table-list me-2 text-primary"></i>Chi tiết các môn học
                    </h5>
                    <span class="badge bg-secondary">${not empty gradeList ? gradeList.size() : 0} môn</span>
                </div>
                <div>
                    <button type="button" class="btn btn-outline-primary btn-sm fw-semibold" data-bs-toggle="modal" data-bs-target="#addCourseModal">
                        <i class="fa-solid fa-plus me-1"></i>Thêm môn học thủ công
                    </button>
                </div>
            </div>
            <div class="card-body p-0">
                <div class="table-responsive">
                    <table class="table table-hover table-striped align-middle mb-0 table-grades">
                        <thead class="table-light text-uppercase small text-muted text-center">
                            <tr>
                                <th style="width: 40px;">STT</th>
                                <th>Học kỳ</th>
                                <th class="text-start">Tên môn học</th>
                                <th>Số TC</th>
                                <th>Công thức</th>
                                <th class="col-comp bg-body-tertiary">BT</th>
                                <th class="col-comp bg-body-tertiary">BV</th>
                                <th class="col-comp bg-body-tertiary">CK</th>
                                <th class="col-comp bg-body-tertiary">DA</th>
                                <th class="col-comp bg-body-tertiary">GK</th>
                                <th class="col-comp bg-body-tertiary">QT</th>
                                <th class="col-comp bg-body-tertiary">TH</th>
                                <th>Thang 10</th>
                                <th>Thang 4</th>
                                <th>Điểm chữ</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty gradeList}">
                                    <c:forEach var="g" items="${gradeList}" varStatus="loop">
                                        <tr>
                                            <td class="text-center fw-semibold text-muted">${loop.index + 1}</td>
                                            <td class="text-center"><span class="badge bg-light text-dark border">${g.semester}</span></td>
                                            <td class="fw-semibold text-start">${g.courseName}</td>
                                            <td class="text-center">
                                                <span class="${g.credits == 0 ? 'text-muted fst-italic' : 'fw-bold text-primary'}">
                                                    <fmt:formatNumber value="${g.credits}" pattern="#.#"/>
                                                </span>
                                            </td>

                                            <!-- Công thức điểm -->
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${not empty g.formula}">
                                                        <span class="formula-pill font-monospace" title="${g.formula}">${g.formula}</span>
                                                    </c:when>
                                                    <c:otherwise><span class="text-null">-</span></c:otherwise>
                                                </c:choose>
                                            </td>

                                            <!-- 7 Cột Điểm thành phần -->
                                            <td class="col-comp">${g.scoreBt != null ? g.scoreBt : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreBv != null ? g.scoreBv : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreCk != null ? g.scoreCk : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreDa != null ? g.scoreDa : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreGk != null ? g.scoreGk : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreQt != null ? g.scoreQt : '<span class="text-null">-</span>'}</td>
                                            <td class="col-comp">${g.scoreTh != null ? g.scoreTh : '<span class="text-null">-</span>'}</td>

                                            <!-- Điểm tổng kết -->
                                            <td class="text-center fw-bold text-secondary">
                                                ${g.score10 != null ? g.score10 : '<span class="text-null">-</span>'}
                                            </td>
                                            <td class="text-center fw-bold text-primary">
                                                ${g.score4 != null ? g.score4 : '<span class="text-null">-</span>'}
                                            </td>
                                            <td class="text-center">
                                                <c:choose>
                                                    <c:when test="${g.scoreLetter == 'Đạt'}">
                                                        <span class="badge bg-success badge-grade">
                                                            <i class="fa-solid fa-circle-check me-1"></i>Đạt
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${empty g.scoreLetter}">
                                                        <span class="badge bg-warning text-dark badge-grade">
                                                            <i class="fa-solid fa-hourglass-half me-1"></i>Đang học
                                                        </span>
                                                    </c:when>
                                                    <c:when test="${g.scoreLetter == 'A' || g.scoreLetter == 'A+'}">
                                                        <span class="badge bg-success badge-grade">${g.scoreLetter}</span>
                                                    </c:when>
                                                    <c:when test="${g.scoreLetter == 'B' || g.scoreLetter == 'B+'}">
                                                        <span class="badge bg-primary badge-grade">${g.scoreLetter}</span>
                                                    </c:when>
                                                    <c:when test="${g.scoreLetter == 'C' || g.scoreLetter == 'C+'}">
                                                        <span class="badge bg-warning text-dark badge-grade">${g.scoreLetter}</span>
                                                    </c:when>
                                                    <c:when test="${g.scoreLetter == 'D' || g.scoreLetter == 'D+'}">
                                                        <span class="badge bg-secondary badge-grade">${g.scoreLetter}</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="badge bg-danger badge-grade">${g.scoreLetter}</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <!-- Thao tác -->
                                            <td class="text-center">
                                                <button type="button" class="btn btn-sm btn-outline-secondary me-1" 
                                                        title="Sửa điểm / Dự báo GPA"
                                                        data-id="${g.id}"
                                                        data-name="${g.courseName}"
                                                        data-sem="${g.semester}"
                                                        data-credits="${g.credits}"
                                                        data-formula="${g.formula}"
                                                        data-bt="${g.scoreBt}"
                                                        data-bv="${g.scoreBv}"
                                                        data-ck="${g.scoreCk}"
                                                        data-da="${g.scoreDa}"
                                                        data-gk="${g.scoreGk}"
                                                        data-qt="${g.scoreQt}"
                                                        data-th="${g.scoreTh}"
                                                        data-s10="${g.score10}"
                                                        data-s4="${g.score4}"
                                                        data-sletter="${g.scoreLetter}"
                                                        onclick="openEditModalFromBtn(this)">
                                                    <i class="fa-solid fa-pen-to-square"></i>
                                                </button>
                                                <form action="grades" method="post" class="d-inline" onsubmit="return confirm('Bạn có chắc chắn muốn xóa môn này khỏi bảng điểm?');">
                                                    <input type="hidden" name="action" value="delete">
                                                    <input type="hidden" name="gradeId" value="${g.id}">
                                                    <button type="submit" class="btn btn-sm btn-outline-danger" title="Xóa môn">
                                                        <i class="fa-solid fa-trash-can"></i>
                                                    </button>
                                                </form>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr>
                                        <td colspan="16" class="text-center py-5 text-muted">
                                            <i class="fa-solid fa-inbox fa-3x mb-3 text-secondary"></i>
                                            <p class="mb-0">Chưa có dữ liệu môn học nào. Hãy dán bảng điểm ở khung phía trên!</p>
                                        </td>
                                    </tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

    </main>

    <!-- MODAL SỬA ĐIỂM (GPA SIMULATOR) -->
    <div class="modal fade" id="editGradeModal" tabindex="-1" aria-labelledby="editGradeModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content shadow">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title fw-bold" id="editGradeModalLabel">
                        <i class="fa-solid fa-sliders me-2"></i>Chỉnh sửa điểm & Dự báo GPA (Simulator)
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="grades" method="post">
                    <input type="hidden" name="action" value="update">
                    <input type="hidden" id="editGradeId" name="gradeId">
                    <div class="modal-body">
                        <!-- Thông tin môn -->
                        <div class="alert alert-light border mb-3">
                            <div class="row align-items-center">
                                <div class="col-md-8">
                                    <strong id="editCourseName" class="text-primary fs-6"></strong> 
                                    <div class="small text-muted">Học kỳ: <span id="editSemester" class="fw-semibold"></span></div>
                                </div>
                                <div class="col-md-4 text-md-end">
                                    <span class="badge bg-secondary" id="editCreditsBadge"></span>
                                </div>
                            </div>
                        </div>

                        <!-- Công thức điểm -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Công thức điểm:</label>
                            <div class="input-group">
                                <input type="text" class="form-control font-monospace" id="editFormula" name="formula" 
                                       placeholder="Ví dụ: [GK]*0.20+[BT]*0.20+[CK]*0.60" oninput="calculateSimulator('edit')">
                                <button class="btn btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Mẫu có sẵn
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[GK]*0.20+[BT]*0.20+[CK]*0.60')">Chuẩn: [GK]*0.20+[BT]*0.20+[CK]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[GK]*0.30+[BT]*0.10+[CK]*0.60')">[GK]*0.30+[BT]*0.10+[CK]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[GK]*0.30+[CK]*0.70')">[GK]*0.30+[CK]*0.70</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[DA]*0.30+[CK]*0.70')">PBL: [DA]*0.30+[CK]*0.70</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[QT]*0.40+[BV]*0.60')">PBL: [QT]*0.40+[BV]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('edit', '[CK]*1.00')">100% Cuối kỳ: [CK]*1.00</a></li>
                                </ul>
                            </div>
                        </div>

                        <!-- 7 Điểm thành phần -->
                        <label class="form-label fw-semibold">Điểm thành phần (BT, BV, CK, DA, GK, QT, TH):</label>
                        <div class="row g-2 mb-3">
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">BT</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreBt" name="scoreBt" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">BV</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreBv" name="scoreBv" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center text-primary fw-bold">CK</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center border-primary" id="editScoreCk" name="scoreCk" placeholder="Dự kiến" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">DA</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreDa" name="scoreDa" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">GK</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreGk" name="scoreGk" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">QT</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreQt" name="scoreQt" oninput="calculateSimulator('edit')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">TH</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="editScoreTh" name="scoreTh" oninput="calculateSimulator('edit')">
                            </div>
                        </div>

                        <!-- Điểm tổng kết -->
                        <div class="card bg-body-tertiary border-0 p-3 mb-3">
                            <div class="row align-items-center">
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Điểm tổng kết (Thang 10)</label>
                                    <input type="number" step="0.1" min="0" max="10" class="form-control fw-bold text-center border-primary" id="editScore10" name="score10" placeholder="Tự tính hoặc gõ tay" oninput="syncFromScore10('edit')">
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Thang 4 <span class="badge bg-secondary">Tự động</span></label>
                                    <input type="text" class="form-control fw-bold text-primary text-center bg-light" id="editScore4" name="score4" readonly tabindex="-1" placeholder="-">
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Điểm chữ <span class="badge bg-secondary">Tự động</span></label>
                                    <input type="text" class="form-control fw-bold text-success text-center bg-light" id="editScoreLetter" name="scoreLetter" readonly tabindex="-1" placeholder="-">
                                </div>
                            </div>
                            <div class="small text-success mt-2" id="editSimNotice">
                                <i class="fa-solid fa-wand-magic-sparkles me-1"></i>Hệ thống tự động quy đổi Thang 4 và Điểm chữ từ Điểm 10 theo đúng quy chế đào tạo tín chỉ DUT.
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary px-4 fw-semibold">
                            <i class="fa-solid fa-floppy-disk me-1"></i>Lưu thay đổi
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- MODAL THÊM MÔN HỌC THỦ CÔNG (Không cần nhập mã học phần phức tạp) -->
    <div class="modal fade" id="addCourseModal" tabindex="-1" aria-labelledby="addCourseModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content shadow">
                <div class="modal-header bg-success text-white">
                    <h5 class="modal-title fw-bold" id="addCourseModalLabel">
                        <i class="fa-solid fa-plus-circle me-2"></i>Thêm môn học thủ công
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form action="grades" method="post">
                    <input type="hidden" name="action" value="add">
                    <div class="modal-body">
                        <div class="row g-3 mb-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Học kỳ <span class="text-danger">*</span></label>
                                <input type="text" class="form-control" name="semester" placeholder="Ví dụ: 1/2026-2027" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Số tín chỉ <span class="text-danger">*</span></label>
                                <input type="number" step="0.5" min="0" max="15" class="form-control" name="credits" placeholder="Ví dụ: 2 hoặc 2.5" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label fw-semibold">Tên môn học <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" name="courseName" placeholder="Ví dụ: Công nghệ Web" required>
                        </div>

                        <!-- Công thức tính điểm -->
                        <div class="mb-3">
                            <label class="form-label fw-semibold">Công thức tính điểm (tùy chọn):</label>
                            <div class="input-group">
                                <input type="text" class="form-control font-monospace" id="addFormula" name="formula" 
                                       placeholder="Ví dụ: [GK]*0.20+[BT]*0.20+[CK]*0.60" oninput="calculateSimulator('add')">
                                <button class="btn btn-outline-secondary dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                    Mẫu có sẵn
                                </button>
                                <ul class="dropdown-menu dropdown-menu-end">
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[GK]*0.20+[BT]*0.20+[CK]*0.60')">Chuẩn: [GK]*0.20+[BT]*0.20+[CK]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[GK]*0.30+[BT]*0.10+[CK]*0.60')">[GK]*0.30+[BT]*0.10+[CK]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[GK]*0.30+[CK]*0.70')">[GK]*0.30+[CK]*0.70</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[DA]*0.30+[CK]*0.70')">PBL: [DA]*0.30+[CK]*0.70</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[QT]*0.40+[BV]*0.60')">PBL: [QT]*0.40+[BV]*0.60</a></li>
                                    <li><a class="dropdown-item" href="javascript:void(0)" onclick="setFormulaPreset('add', '[CK]*1.00')">100% Cuối kỳ: [CK]*1.00</a></li>
                                </ul>
                            </div>
                            <div class="form-text small text-muted">
                                Chọn mẫu có sẵn hoặc gõ mã điểm (<code>[BT]</code>, <code>[BV]</code>, <code>[CK]</code>, <code>[DA]</code>, <code>[GK]</code>, <code>[QT]</code>, <code>[TH]</code>) nhân với hệ số.
                            </div>
                        </div>

                        <!-- 7 Điểm thành phần -->
                        <label class="form-label fw-semibold">Điểm thành phần (để trống nếu chưa có):</label>
                        <div class="row g-2 mb-3">
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">BT</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreBt" name="scoreBt" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">BV</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreBv" name="scoreBv" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">CK</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreCk" name="scoreCk" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">DA</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreDa" name="scoreDa" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">GK</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreGk" name="scoreGk" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">QT</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreQt" name="scoreQt" oninput="calculateSimulator('add')">
                            </div>
                            <div class="col-4 col-sm">
                                <label class="small text-muted d-block text-center">TH</label>
                                <input type="number" step="0.1" min="0" max="10" class="form-control text-center" id="addScoreTh" name="scoreTh" oninput="calculateSimulator('add')">
                            </div>
                        </div>

                        <!-- Điểm tổng kết -->
                        <div class="card bg-body-tertiary border-0 p-3 mb-2">
                            <div class="row align-items-center">
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Điểm tổng kết 10 (tùy chọn)</label>
                                    <input type="number" step="0.1" min="0" max="10" class="form-control text-center border-primary fw-bold" id="addScore10" name="score10" placeholder="Để trống nếu đang học" oninput="syncFromScore10('add')">
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Thang 4 <span class="badge bg-secondary">Tự động</span></label>
                                    <input type="text" class="form-control text-center text-primary fw-bold bg-light" id="addScore4" name="score4" readonly tabindex="-1" placeholder="-">
                                </div>
                                <div class="col-md-4">
                                    <label class="form-label small fw-semibold text-muted">Điểm chữ <span class="badge bg-secondary">Tự động</span></label>
                                    <input type="text" class="form-control text-center text-success fw-bold bg-light" id="addScoreLetter" name="scoreLetter" readonly tabindex="-1" placeholder="-">
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-success px-4 fw-semibold">
                            <i class="fa-solid fa-plus me-1"></i>Thêm môn học
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 6. CHÂN TRANG (FOOTER) -->
    <footer class="py-3 bg-dark text-white text-center mt-auto">
        <div class="container-fluid px-lg-4">
            <small class="text-secondary">© 2026 DUT Grade Calculator. Phân hệ Bóc tách bảng điểm & Quản lý điểm DUT.</small>
        </div>
    </footer>

    <!-- Bootstrap 5 JS Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <!-- Dashboard JS -->
    <script src="${pageContext.request.contextPath}/assets/js/dashboard.js"></script>
</body>
</html>
