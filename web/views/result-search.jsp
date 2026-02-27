<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Tìm kiếm</title>

        <!-- CSS -->
        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">

        <!-- FontAwesome -->
        <link rel="stylesheet"
              href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css"/>
    </head>

    <body class="sub_page">

        <!-- banner / header -->
        <div class="hero_area">
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <jsp:include page="/inc/header.jsp"/>
        </div>

        <section class="food_section layout_padding">
            <div class="container">

                <div class="heading_container heading_center mb-4">
                    <h2>Kết quả tìm kiếm</h2>

                    <!-- FORM NHẬP TỪ KHÓA -->
                    <form action="search" method="get"
                          class="d-flex justify-content-center mt-4 w-75 mx-auto">
                        <input type="text"
                               name="keyword"
                               class="form-control"
                               placeholder="Nhập tên món ăn..."
                               value="${keyword}">
                        <button type="submit" class="btn btn-warning ml-3">
                            <i class="fa fa-search"></i> Tìm kiếm
                        </button>
                    </form>

                    <!-- Hiển thị từ khóa -->
                    <c:if test="${not empty keyword}">
                        <h4 class="mt-3">
                            Kết quả tìm kiếm cho:
                            <span class="text-danger">"${keyword}"</span>
                        </h4>
                    </c:if>
                </div>


                <!-- ----- DANH SÁCH MÓN ĂN ----- -->
                <c:if test="${not empty listProduct}">
                    <div class="row">
                        <c:forEach var="p" items="${listProduct}">
                            <div class="col-sm-6 col-md-4 col-lg-3">
                                <div class="box">
                                    <div class="img-box">
                                        <img src="assets/images/${p.image}" alt="${p.name}">
                                    </div>

                                    <div class="detail-box">
                                        <h5>${p.name}</h5>
                                        <p>${p.description}</p>

                                        <div class="options">
                                            <h6>
                                                <fmt:formatNumber value="${p.price}" type="currency"/>
                                            </h6>

                                            <c:choose>
                                                <c:when test="${empty sessionScope.user}">
                                                    <!-- CHƯA LOGIN → CHUYỂN LOGIN -->
                                                    <a href="login">
                                                        <i class="fa fa-shopping-cart"></i>
                                                    </a>
                                                </c:when>

                                                <c:otherwise>
                                                    <!-- ĐÃ LOGIN → GỬI id_product LÊN HOME SERVLET -->
                                                    <a href="home?id_product=${p.id}">
                                                        <i class="fa fa-shopping-cart"></i>
                                                    </a>
                                                </c:otherwise>
                                            </c:choose>



                                        </div>

                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>

                <!-- thông báo không tìm thấy -->
                <c:if test="${not empty error_find}">
                    <div class="alert alert-danger text-center mt-4">
                        <i class="fa-solid fa-circle-exclamation"></i>
                        ${error_find}
                    </div>
                </c:if>

            </div>
        </section>

        <jsp:include page="/inc/footer.jsp"/>

        <script src="./assets/js/jquery-3.4.1.min.js"></script>
        <script src="./assets/js/bootstrap.js"></script>

    </body>
</html>
