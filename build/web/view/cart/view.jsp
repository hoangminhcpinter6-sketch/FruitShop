<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Giỏ Hàng - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-5">
    <h2 class="mb-4"><i class="fas fa-shopping-cart"></i> Giỏ Hàng Của Bạn</h2>

    <c:choose>
        <c:when test="${empty cartItems}">
            <div class="alert alert-info text-center py-5">
                <h4>Giỏ hàng trống</h4>
                <p>Bạn chưa thêm sản phẩm nào vào giỏ hàng.</p>
                <a href="${pageContext.request.contextPath}/products" class="btn btn-success mt-3">
                    Tiếp tục mua sắm
                </a>
            </div>
        </c:when>
        
        <c:otherwise>
            <div class="row">
                <div class="col-lg-8">
                    <div class="card shadow-sm mb-4">
                        <div class="card-body p-0">
                            <div class="table-responsive">
                                <table class="table table-hover mb-0 align-middle">
                                    <thead class="table-light">
                                        <tr>
                                            <th scope="col" class="ps-4">Sản phẩm</th>
                                            <th scope="col">Đơn giá</th>
                                            <th scope="col" style="width: 150px;">Số lượng</th>
                                            <th scope="col">Thành tiền</th>
                                            <th scope="col" class="text-end pe-4">Thao tác</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item" items="${cartItems}">
                                            <tr>
                                                <td class="ps-4">
                                                    <div class="d-flex align-items-center">
                                                        <img src="${pageContext.request.contextPath}/images/${item.product.image}" 
                                                             class="img-fluid rounded me-3" style="width: 60px; height: 60px; object-fit: cover;" alt="${item.product.name}">
                                                        <div>
                                                            <h6 class="mb-0">
                                                                <a href="${pageContext.request.contextPath}/products/detail?id=${item.product.id}" class="text-decoration-none text-dark">
                                                                    ${item.product.name}
                                                                </a>
                                                            </h6>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td>
                                                    <fmt:formatNumber value="${item.product.discountedPrice}" pattern="#,##0"/> đ
                                                </td>
                                                <td>
                                                    <form action="${pageContext.request.contextPath}/cart/update" method="post" class="d-flex align-items-center">
                                                        <input type="hidden" name="productId" value="${item.product.id}">
                                                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control form-control-sm text-center me-2" style="width: 70px;">
                                                        <button type="submit" class="btn btn-sm btn-outline-secondary" title="Cập nhật">
                                                            <i class="fas fa-sync-alt"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                                <td class="fw-bold text-danger">
                                                    <fmt:formatNumber value="${item.subtotal}" pattern="#,##0"/> đ
                                                </td>
                                                <td class="text-end pe-4">
                                                    <form action="${pageContext.request.contextPath}/cart/remove" method="post" class="d-inline">
                                                        <input type="hidden" name="productId" value="${item.product.id}">
                                                        <button type="submit" class="btn btn-sm btn-outline-danger" title="Xóa" onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?');">
                                                            <i class="fas fa-trash-alt"></i>
                                                        </button>
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="col-lg-4">
                    <div class="card shadow-sm">
                        <div class="card-header bg-light">
                            <h5 class="mb-0">Tổng cộng</h5>
                        </div>
                        <div class="card-body">
                            <div class="d-flex justify-content-between mb-3">
                                <span>Tạm tính:</span>
                                <strong><fmt:formatNumber value="${cartTotal}" pattern="#,##0"/> đ</strong>
                            </div>
                            <hr>
                            <div class="d-flex justify-content-between mb-4">
                                <span class="fw-bold">Thành tiền:</span>
                                <strong class="text-danger fs-5"><fmt:formatNumber value="${cartTotal}" pattern="#,##0"/> đ</strong>
                            </div>
                            
                            <a href="${pageContext.request.contextPath}/cart/checkout" class="btn btn-success w-100 py-2 mb-2">
                                Tiến Hành Thanh Toán <i class="fas fa-arrow-right ms-1"></i>
                            </a>
                            <a href="${pageContext.request.contextPath}/products" class="btn btn-outline-secondary w-100 py-2">
                                Tiếp tục mua hàng
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<%@ include file="../layouts/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>