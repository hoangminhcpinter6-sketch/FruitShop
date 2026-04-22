<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Kết quả tìm kiếm - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">
    <div class="row">
        <div class="col-md-12">

            <h2 class="mb-4">
                <i class="fas fa-search"></i> Kết quả tìm kiếm
                <small class="text-muted">(${totalProducts} kết quả)</small>
            </h2>

            <!-- Form tìm kiếm -->
            <div class="card mb-4">
                <div class="card-body">

                    <form action="${pageContext.request.contextPath}/products/search"
                          method="get"
                          class="row g-3">

                        <div class="col-md-8">
                            <input type="text"
                                   name="keyword"
                                   class="form-control"
                                   placeholder="Tìm kiếm sản phẩm..."
                                   value="${keyword}">
                        </div>

                        <div class="col-md-4">
                            <button type="submit" class="btn btn-primary w-100">
                                <i class="fas fa-search"></i> Tìm kiếm
                            </button>
                        </div>

                    </form>

                </div>
            </div>

            <!-- Không có kết quả -->
            <c:if test="${empty products}">
                <div class="alert alert-info text-center">
                    <i class="fas fa-info-circle"></i>
                    Không tìm thấy sản phẩm nào với từ khóa "<b>${keyword}</b>".
                    <br>
                    <small>Hãy thử từ khóa khác.</small>
                </div>
            </c:if>

            <!-- Có kết quả -->
            <c:if test="${not empty products}">
                <div class="row">

                    <c:forEach var="product" items="${products}">
                        <div class="col-md-3 col-sm-6 mb-4">

                            <div class="card h-100 product-card">

                                <!-- Image -->
                                <div class="position-relative">
                                    <img src="${pageContext.request.contextPath}/images/${product.image}"
                                         class="card-img-top product-image"
                                         alt="${product.name}">

                                    <c:if test="${product.discount > 0}">
                                        <span class="position-absolute top-0 start-0 badge bg-danger m-2">
                                            -${product.discount}%
                                        </span>
                                    </c:if>
                                </div>

                                <div class="card-body d-flex flex-column">

                                    <h5 class="card-title">
                                        ${product.name}
                                    </h5>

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

                                    <!-- Price -->
                                    <div class="price mb-2">

                                        <c:choose>
                                            <c:when test="${product.discount > 0}">
                                                <span class="text-decoration-line-through text-muted">
                                                    <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                                                </span>
                                                <br>
                                                <span class="text-danger fw-bold">
                                                    <fmt:formatNumber value="${product.discountedPrice}" pattern="#,##0"/> VNĐ
                                                </span>
                                            </c:when>

                                            <c:otherwise>
                                                <span class="text-danger fw-bold">
                                                    <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                                                </span>
                                            </c:otherwise>
                                        </c:choose>

                                    </div>

                                    <!-- Button -->
                                    <div class="mt-auto">
                                        <a href="${pageContext.request.contextPath}/products/detail?id=${product.id}"
                                           class="btn btn-outline-primary btn-sm w-100">
                                            Xem chi tiết
                                        </a>
                                    </div>

                                </div>
                            </div>

                        </div>
                    </c:forEach>

                </div>
            </c:if>

            <!-- Back -->
            <div class="mt-4">
                <a href="${pageContext.request.contextPath}/products"
                   class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Quay lại danh sách
                </a>
            </div>

        </div>
    </div>
</div>

<%@ include file="../layouts/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>