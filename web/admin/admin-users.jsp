<%@page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <title>Quản lý người dùng | Admin</title>
        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

    </head>

    <body class="sub_page">

        <div class="hero_area">
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <jsp:include page="../admin/admin-header.jsp" />
        </div>

        <div class="container mt-4">
            <h2 class="mb-4">Quản lý người dùng</h2>

            <a href="admin-users?action=create" class="btn btn-primary mb-3">+ Thêm người dùng</a>

            <table class="table table-bordered table-hover">
                <thead class="thead-dark">
                    <tr>
                        <th>ID</th>
                        <th>Tên</th>
                        <th>Email</th>
                        <th>Số điện thoại</th>
                        <th>Địa chỉ</th>
                        <th>Vai trò</th>
                        <th>Hành động</th>
                    </tr>
                </thead>

                <tbody>
                    <c:forEach var="u" items="${listUsers}">
                        <tr>
                            <td>${u.id}</td>
                            <td>${u.name}</td>
                            <td>${u.email}</td>
                            <td>${u.phone}</td>
                            <td>${u.address}</td>
                            <td>${u.role == "1" ? "Admin" : "User"}</td>

                            <td>
                                <a href="admin-users?action=edit&id=${u.id}" class="btn btn-warning btn-sm">Sửa</a>
                                <a href="admin-users?action=delete&id=${u.id}"
                                   onclick="return confirm('Bạn có chắc muốn xóa người dùng này?')"
                                   class="btn btn-danger btn-sm">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        <jsp:include page="/inc/footer.jsp" />
    </body>
</html>
