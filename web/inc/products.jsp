<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<section id="menu-section" class="food_section layout_padding">
  <div class="container">

    <!-- HEADING -->
    <div class="heading_container heading_center">
      <h2>Our Menu</h2>
    </div>

    <!-- CATEGORY FILTER -->
    <div class="filters_menu">
      <ul>
        <li class="active" data-filter="*">All</li>

        <c:forEach var="c" items="${listCategory}">
          <li data-filter=".c${c.id}">
            ${c.name}
          </li>
        </c:forEach>

      </ul>
    </div>

    <!-- PRODUCT GRID -->
    <div class="row grid">
      <c:forEach var="p" items="${listProducts}">
        <div class="col-sm-6 col-lg-4 all c${p.category_id}">
          <div class="box">

            <!-- IMAGE -->
            <div class="img-box">
              <img src="./assets/images/${p.image}" alt="${p.name}">
            </div>

            <!-- DETAIL -->
            <div class="detail-box">
              <h5>${p.name}</h5>
              <p>${p.description}</p>

              <div class="options">
                <h6>$${p.price}</h6>

                <!-- ADD TO CART BUTTON -->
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

    <!-- VIEW MORE BUTTON -->
    <div class="btn-box">
      <a href="#menu-section">View More</a>
    </div>

  </div>
</section>

<!-- JQUERY + ISOTOPE -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery.isotope/3.0.6/isotope.pkgd.min.js"></script>

<script>
$(document).ready(function () {

    // GRID FILTER
    var $grid = $('.grid').isotope({
        itemSelector: '.all',
        layoutMode: 'fitRows'
    });

    $('.filters_menu li').click(function () {
        $('.filters_menu li').removeClass('active');
        $(this).addClass('active');

        let filterValue = $(this).attr('data-filter');
        $grid.isotope({ filter: filterValue });
    });
});
</script>
