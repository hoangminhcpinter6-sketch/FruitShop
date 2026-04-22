<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Sản Phẩm Theo Danh Mục - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>
<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">
    <h2 class="mb-4">
        <i class="fas fa-tag"></i> Sản Phẩm Theo Danh Mục
        <small class="text-muted">(${totalProducts} sản phẩm)</small>
    </h2>

    <!-- Không có sản phẩm -->
    <c:if test="${empty products}">
        <div class="alert alert-info text-center">
            <i class="fas fa-info-circle"></i>
            Chưa có sản phẩm nào trong danh mục này.
        </div>
    </c:if>

    <!-- Có sản phẩm -->
    <c:if test="${not empty products}">
        <div class="row">
            <c:forEach var="product" items="${products}">
                <div class="col-md-3 col-sm-6 mb-4">
                    <div class="card h-100 product-card">

                        <!-- IMAGE -->
                        <div class="position-relative">
                            <img src="${pageContext.request.contextPath}/images/${empty product.image ? 'default.png' : product.image}"
                                 class="card-img-top product-image"
                                 alt="${product.name}">

                            <c:if test="${product.discount > 0}">
                                <span class="badge bg-danger position-absolute top-0 start-0 m-2">
                                    -${product.discount}%
                                </span>
                            </c:if>
                        </div>

                        <!-- BODY -->
                        <div class="card-body d-flex flex-column">

                            <h5 class="card-title">${product.name}</h5>

                            <!-- Rating -->
                            <div class="rating mb-2">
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
                            <div class="price mb-2">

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
                                <a href="${pageContext.request.contextPath}/products/detail?id=${product.id}"
                                   class="btn btn-outline-primary btn-sm w-100">
                                    Xem Chi Tiết
                                </a>
                            </div>

                        </div>

                    </div>
                </div>
            </c:forEach>
        </div>
    </c:if>

    <!-- BACK -->
    <div class="mt-4">
        <a href="${pageContext.request.contextPath}/products"
           class="btn btn-secondary">
            <i class="fas fa-arrow-left"></i> Quay lại danh sách
        </a>
    </div>
</div>

<%@ include file="../layouts/footer.jsp" %>
</body>
</html>