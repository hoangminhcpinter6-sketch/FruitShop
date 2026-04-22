<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thanh Toán - FruitShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>
<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">

    <h2 class="mb-4">
        <i class="fas fa-credit-card"></i> Thanh Toán
    </h2>

    <form action="${pageContext.request.contextPath}/cart/checkout" method="post">

        <div class="row">

            <!-- LEFT -->
            <div class="col-lg-8">

                <!-- ADDRESS -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5>Địa chỉ giao hàng</h5>
                    </div>

                    <div class="card-body">

                        <div class="mb-3">
                            <label class="form-label">Địa chỉ *</label>
                            <textarea class="form-control" name="address" rows="3"
                                      placeholder="Nhập địa chỉ giao hàng" required></textarea>
                        </div>

                        <div class="row">

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Số điện thoại</label>
                                <input class="form-control" name="phone"
                                       value="${loggedInUser.phone}">
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Email</label>
                                <input class="form-control" name="email"
                                       value="${loggedInUser.email}">
                            </div>

                        </div>

                    </div>
                </div>

                <!-- PAYMENT -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5>Phương thức thanh toán</h5>
                    </div>

                    <div class="card-body">

                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="payment" value="COD" checked>
                            <label class="form-check-label">COD - Thanh toán khi nhận hàng</label>
                        </div>

                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="payment" value="BANK">
                            <label class="form-check-label">Chuyển khoản ngân hàng</label>
                        </div>

                        <div class="form-check mb-2">
                            <input class="form-check-input" type="radio" name="payment" value="WALLET">
                            <label class="form-check-label">Ví điện tử</label>
                        </div>

                    </div>
                </div>

                <!-- NOTE -->
                <div class="card mb-4">
                    <div class="card-header">
                        <h5>Ghi chú</h5>
                    </div>

                    <div class="card-body">
                        <textarea class="form-control" name="note" rows="3"
                                  placeholder="Ghi chú (không bắt buộc)"></textarea>
                    </div>
                </div>

            </div>

            <!-- RIGHT -->
            <div class="col-lg-4">

                <div class="card">
                    <div class="card-header">
                        <h5>Đơn hàng</h5>
                    </div>

                    <div class="card-body">

                        <c:forEach var="item" items="${cartItems}">
                            <div class="d-flex justify-content-between mb-2">
                                <div>
                                    <b>${item.product.name}</b><br>
                                    <small class="text-muted">
                                        ${item.quantity} x
                                        <fmt:formatNumber value="${item.product.discountedPrice}" pattern="#,##0"/>
                                    </small>
                                </div>

                                <div>
                                    <fmt:formatNumber value="${item.subtotal}" pattern="#,##0"/>
                                </div>
                            </div>
                        </c:forEach>

                        <hr>

                        <div class="d-flex justify-content-between">
                            <span>Tổng tiền:</span>
                            <b class="text-danger">
                                <fmt:formatNumber value="${cartTotal}" pattern="#,##0"/> VNĐ
                            </b>
                        </div>

                        <div class="d-grid mt-3">
                            <button type="submit" class="btn btn-success btn-lg">
                                Xác nhận đặt hàng
                            </button>
                        </div>

                        <div class="text-center mt-3">
                            <a href="${pageContext.request.contextPath}/cart">
                                ← Quay lại giỏ hàng
                            </a>
                        </div>

                    </div>
                </div>

            </div>

        </div>

    </form>

</div>

<%@ include file="../layouts/footer.jsp" %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    document.querySelector("form").addEventListener("submit", function (e) {
        const address = document.querySelector("[name='address']").value;

        if (!address.trim()) {
            e.preventDefault();
            alert("Vui lòng nhập địa chỉ!");
        }
    });
</script>

</body>
</html>