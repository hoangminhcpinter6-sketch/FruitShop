<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<!DOCTYPE html>
<html lang="vi">

<head>
    <meta charset="UTF-8">
    <title>FruitShop - Cửa hàng trái cây</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">

    <link href="${pageContext.request.contextPath}/css/style.css" rel="stylesheet">
</head>

<body>

<!-- HEADER -->
<jsp:include page="layouts/header.jsp" />

<!-- HERO -->
<section class="bg-success text-white py-5">
    <div class="container">
        <div class="row align-items-center">

            <div class="col-md-6">
                <h1 class="fw-bold">Trái Cây Tươi Ngon</h1>
                <p>Cung cấp trái cây sạch, chất lượng cao tại Việt Nam</p>

                <a href="${pageContext.request.contextPath}/products"
                   class="btn btn-light">
                    Mua ngay
                </a>
            </div>

            <div class="col-md-6">
                <img src="${pageContext.request.contextPath}/images/hero-fruits.jpg"
                     class="img-fluid rounded">
            </div>

        </div>
    </div>
</section>

<!-- FEATURED -->
<section class="py-5">
    <div class="container">

        <h3 class="text-center mb-4">Sản phẩm nổi bật</h3>

        <div class="row">

            <c:forEach var="p" items="${featuredProducts}">
                <div class="col-md-3 mb-3">

                    <div class="card h-100">

                        <img class="card-img-top"
                             src="${pageContext.request.contextPath}/images/${p.image}" />

                        <div class="card-body">

                            <h5>${p.name}</h5>

                            <p>
                                <fmt:formatNumber value="${p.price}" pattern="#,##0"/> VNĐ
                            </p>

                            <a class="btn btn-outline-primary btn-sm w-100"
                               href="${pageContext.request.contextPath}/products/detail?id=${p.id}">
                                Xem
                            </a>

                        </div>

                    </div>

                </div>
            </c:forEach>

        </div>
    </div>
</section>

<!-- NEW -->
<section class="py-5 bg-light">
    <div class="container">

        <h3 class="text-center mb-4">Sản phẩm mới</h3>

        <div class="row">

            <c:forEach var="p" items="${newProducts}">
                <div class="col-md-3 mb-3">

                    <div class="card h-100">

                        <img class="card-img-top"
                             src="${pageContext.request.contextPath}/images/${p.image}" />

                        <div class="card-body">

                            <h5>${p.name}</h5>

                            <p>
                                <fmt:formatNumber value="${p.price}" pattern="#,##0"/> VNĐ
                            </p>

                            <a class="btn btn-outline-primary btn-sm w-100"
                               href="${pageContext.request.contextPath}/products/detail?id=${p.id}">
                                Xem
                            </a>

                        </div>

                    </div>

                </div>
            </c:forEach>

        </div>
    </div>
</section>

<!-- BEST SELLING -->
<section class="py-5">
    <div class="container">

        <h3 class="text-center mb-4">Bán chạy</h3>

        <div class="row">

            <c:forEach var="p" items="${bestSellingProducts}">
                <div class="col-md-3 mb-3">

                    <div class="card h-100">

                        <img class="card-img-top"
                             src="${pageContext.request.contextPath}/images/${p.image}" />

                        <div class="card-body">

                            <h5>${p.name}</h5>

                            <p>
                                <fmt:formatNumber value="${p.price}" pattern="#,##0"/> VNĐ
                            </p>

                            <a class="btn btn-outline-primary btn-sm w-100"
                               href="${pageContext.request.contextPath}/products/detail?id=${p.id}">
                                Xem
                            </a>

                        </div>

                    </div>

                </div>
            </c:forEach>

        </div>
    </div>
</section>

<!-- FOOTER -->
<jsp:include page="layouts/footer.jsp" />

</body>
</html>