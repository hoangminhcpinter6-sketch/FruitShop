<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Chi tiết sản phẩm - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">

    <!-- Breadcrumb -->
    <nav>
        <ol class="breadcrumb">
            <li class="breadcrumb-item">
                <a href="${pageContext.request.contextPath}/home">Trang chủ</a>
            </li>
            <li class="breadcrumb-item">
                <a href="${pageContext.request.contextPath}/products">Sản phẩm</a>
            </li>
            <li class="breadcrumb-item active">${product.name}</li>
        </ol>
    </nav>

    <div class="row">

        <!-- IMAGE -->
        <div class="col-md-6">
            <img class="img-fluid rounded"
                 src="${pageContext.request.contextPath}/images/${empty product.image ? 'default.png' : product.image}">
        </div>

        <!-- INFO -->
        <div class="col-md-6">

            <h2>${product.name}</h2>

            <!-- Rating -->
            <div class="mb-2">
                <c:forEach begin="1" end="${product.rating}" var="i">
                    <i class="fas fa-star text-warning"></i>
                </c:forEach>
                (${product.sold} đã bán)
            </div>

            <!-- PRICE -->
            <c:if test="${product.discount > 0}">
                <span class="text-decoration-line-through text-muted">
                    <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                </span>

                <h4 class="text-danger">
                    <fmt:formatNumber value="${product.discountedPrice}" pattern="#,##0"/> VNĐ
                </h4>
            </c:if>

            <c:if test="${product.discount == 0}">
                <h4 class="text-danger">
                    <fmt:formatNumber value="${product.price}" pattern="#,##0"/> VNĐ
                </h4>
            </c:if>

            <p>${product.description}</p>

            <p><b>Màu:</b> ${product.color}</p>
            <p><b>Tồn kho:</b> ${product.stock}</p>

            <!-- ADD TO CART -->
            <c:if test="${product.stock > 0}">
                <form action="${pageContext.request.contextPath}/cart/add" method="post">

                    <input type="hidden" name="productId" value="${product.id}">

                    <div class="mb-2">
                        <input type="number" name="quantity" value="1" min="1"
                               max="${product.stock}" class="form-control" style="width:120px;">
                    </div>

                    <button class="btn btn-success">Thêm vào giỏ</button>

                    <a href="${pageContext.request.contextPath}/cart"
                       class="btn btn-outline-primary">Xem giỏ hàng</a>
                </form>
            </c:if>

            <c:if test="${product.stock == 0}">
                <div class="text-danger fw-bold">Hết hàng</div>
            </c:if>

        </div>
    </div>

    <!-- SIMILAR -->
    <c:if test="${not empty similarProducts}">
        <hr>
        <h4>Sản phẩm liên quan</h4>

        <div class="row">
            <c:forEach var="p" items="${similarProducts}">
                <div class="col-md-3">
                    <div class="card">
                        <img class="card-img-top"
                             src="${pageContext.request.contextPath}/images/${p.image}">

                        <div class="card-body">
                            <h6>${p.name}</h6>

                            <a class="btn btn-sm btn-outline-primary"
                               href="${pageContext.request.contextPath}/products/detail?id=${p.id}">
                                Xem
                            </a>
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