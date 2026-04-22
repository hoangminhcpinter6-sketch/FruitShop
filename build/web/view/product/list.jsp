<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Danh Sách Sản Phẩm - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">

    <h2 class="mb-4">
        <i class="fas fa-shopping-cart"></i> Tất Cả Sản Phẩm
        <small class="text-muted">(${totalProducts} sản phẩm)</small>
    </h2>

    <!-- EMPTY -->
    <c:if test="${empty products}">
        <div class="alert alert-info text-center">
            Chưa có sản phẩm nào.
        </div>
    </c:if>

    <!-- LIST -->
    <c:if test="${not empty products}">
        <div class="row">

            <c:forEach var="product" items="${products}">
                <div class="col-md-3 col-sm-6 mb-4">

                    <div class="card h-100">

                        <!-- IMAGE -->
                        <div class="position-relative">
                            <img class="card-img-top"
                                 src="${pageContext.request.contextPath}/images/${empty product.image ? 'default.png' : product.image}">

                            <c:if test="${product.discount > 0}">
                                <span class="badge bg-danger position-absolute top-0 start-0 m-2">
                                    -${product.discount}%
                                </span>
                            </c:if>
                        </div>

                        <!-- BODY -->
                        <div class="card-body d-flex flex-column">

                            <h5>${product.name}</h5>

                            <!-- RATING -->
                            <div class="mb-2">
                                <c:forEach begin="1" end="${product.rating}" var="i">
                                    <i class="fas fa-star text-warning"></i>
                                </c:forEach>

                                <c:forEach begin="${product.rating + 1}" end="5" var="i">
                                    <i class="far fa-star text-warning"></i>
                                </c:forEach>

                                <small class="text-muted">
                                    (${product.sold} đã bán)
                                </small>
                            </div>

                            <!-- PRICE -->
                            <div class="mb-2">

                                <c:if test="${product.discount > 0}">
                                    <span class="text-decoration-line-through text-muted">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                                    </span>

                                    <span class="text-danger fw-bold">
                                        <fmt:formatNumber value="${product.discountedPrice}" pattern="#,##0"/> VNĐ
                                    </span>
                                </c:if>

                                <c:if test="${product.discount == 0}">
                                    <span class="text-danger fw-bold">
                                        <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                                    </span>
                                </c:if>

                            </div>

                            <!-- BUTTON -->
                            <div class="mt-auto">

                                <c:if test="${product.stock > 0}">
                                    <a href="${pageContext.request.contextPath}/products/detail?id=${product.id}"
                                       class="btn btn-outline-primary btn-sm w-100">
                                        Xem Chi Tiết
                                    </a>
                                </c:if>

                                <c:if test="${product.stock == 0}">
                                    <button class="btn btn-secondary btn-sm w-100" disabled>
                                        Hết hàng
                                    </button>
                                </c:if>

                            </div>

                        </div>

                    </div>

                </div>
            </c:forEach>

        </div>
    </c:if>

</div>

<%@ include file="../layouts/footer.jsp" %>

</body>
</html>