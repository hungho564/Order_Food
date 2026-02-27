<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<%@page import="data.utils.API"%>

<header class="header_section">
  <div class="container">
    <nav class="navbar navbar-expand-lg custom_nav-container">

      <!-- LOGO -->
      <a class="navbar-brand" href="home">
          <span>LenaFood</span>
      </a>

      <button class="navbar-toggler" type="button" data-toggle="collapse"
              data-target="#navbarSupportedContent">
        <span class=""></span>
      </button>

      <div class="collapse navbar-collapse" id="navbarSupportedContent">

        <!-- MENU CENTER -->
        <ul class="navbar-nav mx-auto">
          <li class="nav-item active">
            <a class="nav-link" href="home">Home</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="#menu-section">Menu</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="">About</a>
          </li>
        </ul>

        <!-- RIGHT ICONS -->
        <div class="user_option">

          <!-- Nếu chưa đăng nhập -->
          <c:if test="${empty sessionScope.user}">
              <a href="login" class="user_link">
                <i class="fa fa-user" aria-hidden="true"></i>
              </a>
          </c:if>

          <!-- Nếu đã đăng nhập -->
          <c:if test="${not empty sessionScope.user}">
              <span class="mr-3" style="color: white; font-weight: 600;">
                👋 Xin chào, ${fn:split(user.name, ' ')[fn:length(fn:split(user.name, ' ')) - 1]}
              </span>

              <!-- Logout button -->
              <a href="logout" class="logout-btn">
                  Đăng xuất
              </a>
          </c:if>

          <!-- Cart -->
          <a class="cart_link" href="cart" title="Cart">
              <i class="fa fa-shopping-cart" aria-hidden="true" style="font-size:20px;"></i>

              <c:set var="cartSize" value="${not empty sessionScope.cart ? sessionScope.cart.size() : 0}"/>
              <c:if test="${cartSize > 0}">
                  <span class="cart-count">${cartSize}</span>
              </c:if>
          </a>


          <!-- Search -->
<!--          <form class="form-inline">
            <button class="btn nav_search-btn" type="submit">
              <i class="fa fa-search" aria-hidden="true"></i>
            </button>
          </form>-->

<a href="search" class="btn nav_search-btn">
    <i class="fa fa-search" aria-hidden="true"></i>
</a>

          <!-- ORDER BUTTON -->
          <a href="#menu-section" class="order_online"> Order Online </a>
        </div>

      </div>
    </nav>
  </div>
</header>
