<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<nav class="navbar navbar-expand-lg navbar-light bg-light shadow-sm">
    <div class="container">

        <!-- BRAND -->
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">
            <i class="fas fa-apple-alt text-success"></i> FruitShop
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>

        <!-- MENU -->
        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav me-auto">

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/">Trang chủ</a>
                </li>

                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                        Sản phẩm
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/products/featured">Nổi bật</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/products/new">Mới</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/products/best-selling">Bán chạy</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/products">Tất cả</a></li>
                    </ul>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/products">Cửa hàng</a>
                </li>

            </ul>

            <!-- SEARCH -->
            <form class="d-flex me-3"
                  action="${pageContext.request.contextPath}/products/search"
                  method="get">

                <input class="form-control me-2"
                       type="search"
                       name="keyword"
                       placeholder="Tìm kiếm..."
                       aria-label="Search">

                <button class="btn btn-outline-success" type="submit">
                    <i class="fas fa-search"></i>
                </button>
            </form>

            <!-- USER MENU -->
            <ul class="navbar-nav">

                <c:choose>

                    <c:when test="${not empty loggedInUser}">

                        <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" data-bs-toggle="dropdown">
                                <i class="fas fa-user"></i>
                                ${loggedInUser.fullname}
                            </a>

                            <ul class="dropdown-menu">

                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/profile">
                                        Tài khoản
                                    </a>
                                </li>

                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/change-password">
                                        Đổi mật khẩu
                                    </a>
                                </li>

                                <c:if test="${loggedInUser.role eq 'admin'}">
                                    <li><hr class="dropdown-divider"></li>
                                    <li>
                                        <a class="dropdown-item" href="${pageContext.request.contextPath}/admin">
                                            Quản lý
                                        </a>
                                    </li>
                                </c:if>

                                <li><hr class="dropdown-divider"></li>

                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/orders">
                                        Đơn hàng
                                    </a>
                                </li>

                                <li>
                                    <a class="dropdown-item" href="${pageContext.request.contextPath}/logout">
                                        Đăng xuất
                                    </a>
                                </li>

                            </ul>
                        </li>

                    </c:when>

                    <c:otherwise>

                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/login">
                                Đăng nhập
                            </a>
                        </li>

                        <li class="nav-item">
                            <a class="nav-link" href="${pageContext.request.contextPath}/register">
                                Đăng ký
                            </a>
                        </li>

                    </c:otherwise>

                </c:choose>

                <!-- CART -->
                <li class="nav-item">
                    <a class="nav-link position-relative"
                       href="${pageContext.request.contextPath}/cart">

                        <i class="fas fa-shopping-cart"></i>
                        Giỏ hàng

                        <c:if test="${not empty cartItemCount && cartItemCount > 0}">
                            <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger">
                                ${cartItemCount}
                            </span>
                        </c:if>

                    </a>
                </li>

            </ul>

        </div>
    </div>
</nav>