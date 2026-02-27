<%@page contentType="text/html; charset=UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Admin - Người dùng</title>

        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">

        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

        <style>
            .form-container {
                margin-top: 40px;
                max-width: 650px;
            }
            .btn-save {
                background: #007bff;
                color: white;
            }
            .btn-save:hover {
                opacity: 0.9;
            }
        </style>
    </head>

    <body class="sub_page">

        <div class="hero_area">
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <jsp:include page="../admin/admin-header.jsp" />
        </div>

        <div class="container form-container">

            <h3 class="text-center mb-4">
                <c:if test="${userForm  == null}">Thêm người dùng</c:if>
                <c:if test="${userForm  != null}">Chỉnh sửa người dùng</c:if>
                </h3>

                <form action="${pageContext.request.contextPath}/admin-users" method="post">
                <input type="hidden" name="id" value="${userForm != null ? userForm.id : 0}">

                <div class="mb-3">
                    <label>Họ tên</label>
                    <input type="text" class="form-control" name="name"
                           value="${userForm != null ? userForm.name : ''}" required>
                </div>

                <div class="mb-3">
                    <label>Email</label>
                    <input type="email" class="form-control" name="email"
                           value="${userForm != null ? userForm.email : ''}" required>
                </div>

                <div class="mb-3">
                    <label>Số Điện Thoại</label>
                    <input type="text" class="form-control" name="phone"
                           value="${userForm != null ? userForm.phone : ''}">
                </div>

                <div class="mb-3">
                    <label>Địa chỉ</label>
                    <input type="text" class="form-control" name="address"
                           value="${userForm != null ? userForm.address : ''}">
                </div>

                <div class="mb-3">
                    <label>Mật khẩu</label>
                    <input type="text" class="form-control" name="password"
                           value="${userForm != null ? userForm.password : ''}" required>
                </div>

                <div class="mb-3">
                    <label>Vai trò</label>
                    <select name="role" class="form-control">
                        <option value="0" ${userForm != null && userForm.role == "0" ? "selected" : ""}>User</option>
                        <option value="1" ${userForm != null && userForm.role == "1" ? "selected" : ""}>Admin</option>
                    </select>
                </div>

                <button class="btn btn-primary" type="submit">Lưu</button>
                <a href="admin-users" class="btn btn-secondary">Quay lại</a>
            </form>

        </div>

        <jsp:include page="/inc/footer.jsp" />

    </body>
</html>
