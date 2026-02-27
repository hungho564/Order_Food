<%@ page contentType="text/html; charset=UTF-8" %>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html lang="vi">
    <head>
        <meta charset="UTF-8">
        <title>Đặt hàng thành công | LenaFood</title>

        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">

        <!-- FontAwesome -->
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css" 
              integrity="sha512-DTOQO9RWCH3ppGqcWaEA1BIZOC6xxalwEsw9c2QQeAIftl+Vegovlnee1c9QX4TctnWMn13TZye+giMm8e2LwA==" 
              crossorigin="anonymous" referrerpolicy="no-referrer" />

        <style>
            body {
                background: #fcfcfc;
                font-family: 'Poppins', sans-serif;
                color: #3e2723;
                min-height: 100vh;
            }

            .thankyou-section {
                padding: 100px 0;
            }

            .thankyou-card {
                max-width: 600px;
                margin: 0 auto;
                background: #fff;
                border-radius: 14px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.08);
                text-align: center;
                padding: 50px 40px;
                border-top: 5px solid #ff5722;
            }

            .thankyou-card i {
                font-size: 70px;
                color: #ff9800;
                margin-bottom: 25px;
            }

            h3 {
                font-weight: 700;
                color: #e65100;
                margin-bottom: 15px;
            }

            p {
                color: #5d4037;
                margin-bottom: 35px;
                font-size: 1.1em;
            }

            .btn-home {
                background: #ff5722;
                color: #fff;
                padding: 12px 30px;
                border-radius: 30px;
                font-weight: 600;
                text-decoration: none;
                transition: .3s;
                text-transform: uppercase;
                font-size: 0.95em;
            }

            .btn-home:hover {
                background: #e64a19;
            }
        </style>
    </head>

    <body class="sub_page">
        <div class="hero_area"> 
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <jsp:include page="/inc/header.jsp" />

            <div class="subpage_heading_padding"></div>

        </div>
        <section class="thankyou-section">
            <div class="container">
                <div class="thankyou-card">

                    <i class="fas fa-utensils"></i>

                    <h3>Đặt hàng thành công!</h3>

                    <p>
                        Cảm ơn bạn đã tin tưởng <strong>LenaFood</strong> 🍕<br>
                        Đơn hàng đang được đội ngũ <strong>bếp</strong> chế biến.  
                    </p>

                    <a href="${pageContext.request.contextPath}/home?clear=1" class="btn-home">Quay lại trang chủ</a>


                </div>
            </div>
        </section>

        <jsp:include page="/inc/footer.jsp" />

    </body>
</html>
