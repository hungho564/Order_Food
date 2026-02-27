<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Quản lý sản phẩm | Admin</title>

        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

        <style>
            .table img {
                width: 70px;
                height: 70px;
                object-fit: cover;
            }
            .admin-container {
                margin-top: 80px;
            }
            .btn-add {
                background: #28a745;
                color: white;
                padding: 8px 18px;
                border-radius: 6px;
                text-decoration: none;
            }
            .btn-add:hover {
                background: #4CAF50;
                color: #fff;
            }
        </style>
    </head>

    <body class="sub_page">

        <div class="hero_area">
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <!-- HEADER giống user -->
            <jsp:include page="../admin/admin-header.jsp" />
        </div>

        <div class="container admin-container">

            <h2 class="text-center mb-4">Quản lý sản phẩm</h2>

            <div class="text-end mb-3">
                <a href="admin-products?action=create" class="btn-add">
                    + Thêm sản phẩm
                </a>
            </div>

            <table class="table table-bordered table-striped">
                <tr class="table-primary">
                    <th>ID</th>
                    <th>Ảnh</th>
                    <th>Tên</th>
                    <th>Mô tả</th>
                    <th>Giá</th>
                    <th>Danh mục</th>
                    <th>Hành động</th>
                </tr>

                <c:forEach var="p" items="${list}">
                    <tr>
                        <td>${p.id}</td>
                        <td><img src="./assets/images/${p.image}" width="70"></td>
                        <td>${p.name}</td>
                        <td>${p.description}</td>
                        <td>${p.price}</td>
                        <td>${p.category_id}</td>

                        <td>
                            <a href="admin-products?action=edit&id=${p.id}" class="btn btn-warning btn-sm">Sửa</a>
                            <a href="admin-products?action=delete&id=${p.id}" class="btn btn-danger btn-sm"
                               onclick="return confirm('Xóa sản phẩm?')">
                                Xóa
                            </a>
                        </td>
                    </tr>
                </c:forEach>


            </table>

        </div>

        <jsp:include page="/inc/footer.jsp" />

    </body>
</html>
