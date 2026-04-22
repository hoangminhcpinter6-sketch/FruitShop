<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Đăng nhập - FruitShop</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container">

    <div class="row justify-content-center">

        <div class="col-md-5">

            <div class="card mt-5 shadow">

                <div class="card-body">

                    <!-- TITLE -->
                    <div class="text-center mb-3">
                        <i class="fas fa-apple-alt fa-2x text-success"></i>
                        <h4>FruitShop</h4>
                        <p>Đăng nhập tài khoản</p>
                    </div>

                    <!-- ERROR -->
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger">
                                ${error}
                        </div>
                    </c:if>

                    <!-- SUCCESS -->
                    <c:if test="${param.registered == 'true'}">
                        <div class="alert alert-success">
                            Đăng ký thành công, hãy đăng nhập
                        </div>
                    </c:if>

                    <!-- FORM -->
                    <form action="${pageContext.request.contextPath}/login" method="post">

                        <div class="mb-3">
                            <label>Tên đăng nhập</label>
                            <input type="text"
                                   name="username"
                                   class="form-control"
                                   required>
                        </div>

                        <div class="mb-3">
                            <label>Mật khẩu</label>
                            <input type="password"
                                   name="password"
                                   class="form-control"
                                   required>
                        </div>

                        <button class="btn btn-success w-100">
                            Đăng nhập
                        </button>

                    </form>

                    <!-- LINKS -->
                    <div class="text-center mt-3">

                        <a href="${pageContext.request.contextPath}/register">
                            Đăng ký
                        </a>

                        <br>

                        <a href="#">
                            Quên mật khẩu
                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>