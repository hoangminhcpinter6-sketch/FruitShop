<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đặt Hàng Thành Công - FruitShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
<%@ include file="../layouts/header.jsp" %>

<div class="container py-5 text-center">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card shadow-sm border-success">
                <div class="card-body py-5">
                    <i class="fas fa-check-circle text-success mb-3" style="font-size: 80px;"></i>
                    <h2 class="text-success mb-3">Đặt Hàng Thành Công!</h2>
                    <p class="text-muted mb-4">
                        Cảm ơn bạn đã mua sắm tại FruitShop. Đơn hàng của bạn đã được ghi nhận và sẽ sớm được xử lý.
                    </p>
                    <p class="mb-4">
                        Bạn có thể theo dõi trạng thái đơn hàng trong phần <a href="${pageContext.request.contextPath}/orders" class="text-decoration-none fw-bold text-success">Đơn Hàng Của Tôi</a>.
                    </p>
                    <div class="d-grid gap-2 col-8 mx-auto">
                        <a href="${pageContext.request.contextPath}/products" class="btn btn-success btn-lg">
                            <i class="fas fa-shopping-bag me-2"></i>Tiếp tục mua sắm
                        </a>
                        <a href="${pageContext.request.contextPath}/home" class="btn btn-outline-secondary">
                            Về trang chủ
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../layouts/footer.jsp" %>
</body>
</html>
