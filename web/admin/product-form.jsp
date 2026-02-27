<%@page contentType="text/html; charset=UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>Admin - Sản phẩm</title>

        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">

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
                <c:if test="${product == null}">Thêm sản phẩm</c:if>
                <c:if test="${product != null}">Chỉnh sửa sản phẩm</c:if>
                </h3>

                <form action="${pageContext.request.contextPath}/admin-products" method="post">

                    <input type="hidden" name="id" value="${product.id}"/>

                <div class="mb-3">
                    <label class="form-label">Tên món</label>
                    <input type="text" class="form-control" name="name" value="${product.name}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Giá</label>
                    <input type="number" class="form-control" name="price" value="${product.price}" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">Mô tả</label>
                    <textarea class="form-control" name="description" rows="3">${product.description}</textarea>
                </div>

                <div class="mb-3">
                    <label class="form-label">Ảnh (tên file: xxx.png)</label>
                    <input type="text" class="form-control" name="image" value="${product.image}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Số lượng</label>
                    <input type="number" class="form-control" name="quantity" value="${product.quantity}">
                </div>

                <div class="mb-3">
                    <label class="form-label">Danh mục</label>
                    <select name="category_id" class="form-control">
                        <c:forEach var="c" items="${categories}">
                            <option value="${c.id}"
                                    <c:if test="${product.category_id == c.id}">selected</c:if>>
                                ${c.name}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <button class="btn btn-save" type="submit">
                    <i class="fa fa-save"></i> Lưu sản phẩm
                </button>

                <a href="admin-products" class="btn btn-secondary">Quay lại</a>
            </form>

        </div>

        <jsp:include page="/inc/footer.jsp" />

    </body>
</html>
