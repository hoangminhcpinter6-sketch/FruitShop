<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<footer class="bg-dark text-light mt-5">
    <div class="container py-4">

        <div class="row">

            <!-- ABOUT -->
            <div class="col-md-4">
                <h5>
                    <i class="fas fa-apple-alt text-success"></i> FruitShop
                </h5>

                <p>
                    Cung cấp trái cây tươi, ngon, chất lượng cao tại Việt Nam.
                </p>

                <div>
                    <a href="#" class="text-light me-2"><i class="fab fa-facebook"></i></a>
                    <a href="#" class="text-light me-2"><i class="fab fa-instagram"></i></a>
                    <a href="#" class="text-light me-2"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="text-light"><i class="fab fa-youtube"></i></a>
                </div>
            </div>

            <!-- QUICK LINKS -->
            <div class="col-md-4">
                <h5>Liên kết nhanh</h5>

                <ul class="list-unstyled">
                    <li>
                        <a href="${pageContext.request.contextPath}/"
                           class="text-light text-decoration-none">Trang chủ</a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/products"
                           class="text-light text-decoration-none">Sản phẩm</a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/products/featured"
                           class="text-light text-decoration-none">Sản phẩm nổi bật</a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/products/new"
                           class="text-light text-decoration-none">Sản phẩm mới</a>
                    </li>

                    <li>
                        <a href="${pageContext.request.contextPath}/products/best-selling"
                           class="text-light text-decoration-none">Sản phẩm bán chạy</a>
                    </li>
                </ul>
            </div>

            <!-- CONTACT -->
            <div class="col-md-4">
                <h5>Liên hệ</h5>

                <ul class="list-unstyled">
                    <li><i class="fas fa-map-marker-alt"></i> 123 Lê Lợi, Hà Nội</li>
                    <li><i class="fas fa-phone"></i> 0912 345 678</li>
                    <li><i class="fas fa-envelope"></i> info@fruitshop.vn</li>
                    <li><i class="fas fa-clock"></i> 8:00 - 21:00 (Thứ 2 - Chủ Nhật)</li>
                </ul>
            </div>

        </div>

        <hr class="bg-light">

        <div class="row">
            <div class="col-md-6">
                <p class="mb-0">
                    © 2026 FruitShop. Tất cả quyền được bảo lưu.
                </p>
            </div>

            <div class="col-md-6 text-end">
                <p class="mb-0">
                    PRJ301 - Java Web Application
                </p>
            </div>
        </div>

    </div>
</footer>

<!-- Bootstrap JavaScript -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>