<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">

    <head>
        <meta charset="UTF-8">
        <title>LenaFood - Home</title>
        <!-- CSS -->
        <link rel="stylesheet" href="./assets/css/bootstrap.css">
        <link rel="stylesheet" href="./assets/css/style.css">
        <link rel="stylesheet" href="./assets/css/responsive.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    </head>

    <body>

        <!-- HERO AREA -->
        <div class="hero_area">

            <!-- Background -->
            <div class="bg-box">
                <img src="./assets/images/hero-bg.jpg" alt="">
            </div>

            <!-- HEADER -->
            <jsp:include page="/inc/header.jsp" />

            <!-- SLIDER -->
            <jsp:include page="/inc/slider.jsp" />

        </div>
        <!-- END HERO AREA -->

        <!-- FOOD MENU -->
        <div class="container-fluid pt-5">   
            <jsp:include page="/inc/products.jsp" />
        </div>
        <!-- FOOTER -->
        <jsp:include page="/inc/footer.jsp" />

        <!-- JS -->
        <!--  <script src="./assets/js/jquery-3.4.1.min.js"></script>-->
        <script src="./assets/js/bootstrap.js"></script>
        <script src="./assets/js/custom.js"></script>

    </body>
</html>
