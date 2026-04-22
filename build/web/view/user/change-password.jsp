<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title> i i M t Kh u - FruitShop</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<%@ include file="../layouts/header.jsp" %>

<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <div class="card">
                <div class="card-header">
                    <h4 class="mb-0">
                        <i class="fas fa-key"></i> i i M t Kh u
                    </h4>
                </div>
                <div class="card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                            ${error}
                        </div>
                    </c:if>
                    
                    <c:if test="${not empty success}">
                        <div class="alert alert-success">
                            ${success}
                        </div>
                    </c:if>
                    
                    <form method="post" action="${pageContext.request.contextPath}/change-password">
                        <div class="mb-3">
                            <label for="currentPassword" class="form-label">M t kh u hi n t i</label>
                            <input type="password" class="form-control" id="currentPassword" 
                                   name="currentPassword" required>
                        </div>
                        
                        <div class="mb-3">
                            <label for="newPassword" class="form-label">M t kh u m i</label>
                            <input type="password" class="form-control" id="newPassword" 
                                   name="newPassword" required minlength="6">
                        </div>
                        
                        <div class="mb-3">
                            <label for="confirmPassword" class="form-label">X c nh n m t kh u m i</label>
                            <input type="password" class="form-control" id="confirmPassword" 
                                   name="confirmPassword" required minlength="6">
                        </div>
                        
                        <div class="d-flex justify-content-between">
                            <a href="${pageContext.request.contextPath}/profile" class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> Quay lai
                            </a>
                            <button type="submit" class="btn btn-primary">
                                <i class="fas fa-save"></i> i i M t Kh u
                            </button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="../layouts/footer.jsp" %>

</body>
</html>
