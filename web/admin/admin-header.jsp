<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn"%>

<header class="header_section">
  <div class="container">
    <nav class="navbar navbar-expand-lg custom_nav-container">

      <a class="navbar-brand" href="admin-products">
        <span>LenaFood Admin</span>
      </a>

      <div class="collapse navbar-collapse" id="navbarSupportedContent">

        <ul class="navbar-nav mx-auto">
          <li class="nav-item">
            <a class="nav-link" href="admin-products">Quản lý sản phẩm</a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="admin-users">Quản lý người dùng</a>
          </li>
        </ul>

        <!-- USER INFO -->
        <div class="user_option">
            <c:if test="${empty sessionScope.user}">
                <a href="logout" class="logout-btn">
                    Đăng xuất
                </a>          
            </c:if>
        </div>

      </div>
    </nav>
  </div>
</header>
