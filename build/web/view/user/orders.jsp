<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title> i n Hàng - FruitShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">
    <div class="row">
        <div class="col-12">
            <div class="card">
                <div class="card-header">
                    <h4>
                        <i class="fas fa-shopping-bag"></i> i n Hàng C a B n
                    </h4>
                </div>
                <div class="card-body">
                    <c:choose>
                        <c:when test="${empty orders or orders.size() == 0}">
                            <div class="text-center py-5">
                                <i class="fas fa-shopping-bag fa-3x text-muted mb-3"></i>
                                <h5 class="text-muted">B n ch a c o n hà n g ào</h5>
                                <p class="text-muted">B n ch a t o n m t hà n g ào n ào. Hãy i m s n ph m v i o c i!</p>
                                <a href="${pageContext.request.contextPath}/products" class="btn btn-success">
                                    <i class="fas fa-shopping-cart"></i> i m S n Ph m
                                </a>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="table-responsive">
                                <table class="table table-striped">
                                    <thead>
                                        <tr>
                                            <th>M i n h àn g</th>
                                            <th>Ngày à o</th>
                                            <th>T ng c i</th>
                                            <th>Thanh toán</th>
                                            <th>Trang thái</th>
                                            <th></th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${orders}" var="order">
                                            <tr>
                                                <td>#${order.id}</td>
                                                <td>
                                                    <fmt:formatDate value="${order.orderDate}" pattern="dd/MM/yyyy HH:mm"/>
                                                </td>
                                                <td>
                                                    <fmt:formatNumber value="${order.total}" type="currency" currencySymbol="VN"/>
                                                </td>
                                                <td>${order.paymentDisplay}</td>
                                                <td>
                                                    <span class="badge bg-${order.status eq 'Pending' ? 'warning' : order.status eq 'Shipping' ? 'info' : order.status eq 'Delivered' ? 'success' : 'danger'}">
                                                        ${order.statusDisplay}
                                                    </span>
                                                </td>
                                                <td>
                                                    <a href="#" class="btn btn-sm btn-outline-primary">
                                                        <i class="fas fa-eye"></i> Xem
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../layouts/footer.jsp" %>

</body>
</html>
