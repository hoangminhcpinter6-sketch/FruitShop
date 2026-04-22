package controller;

import dal.ProductDAO;
import model.Product;
import model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

public class ProductController extends HttpServlet {
private ProductDAO productDAO = new ProductDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");
        String path = request.getPathInfo();
        if (path == null) path = "/";
        // ================= LIST ALL PRODUCTS =================
        if (path.equals("/") || path.equals("")) {
            List<Product> products = productDAO.findAll();
            request.setAttribute("products", products);
            request.setAttribute("totalProducts", products.size());
            if (user != null) request.setAttribute("loggedInUser", user);
            request.getRequestDispatcher("/view/product/list.jsp").forward(request, response);
        }

        // ================= DETAIL =================
        else if (path.equals("/detail")) {
            int id = Integer.parseInt(request.getParameter("id"));















            Product p = productDAO.findById(id);















            if (p == null) {







                response.sendRedirect(request.getContextPath() + "/products");







                return;







            }















            request.setAttribute("product", p);















            if (user != null) request.setAttribute("loggedInUser", user);















            request.getRequestDispatcher("/view/product/detail.jsp").forward(request, response);







        }















        // ================= SEARCH =================







        else if (path.equals("/search")) {















            String keyword = request.getParameter("keyword");















            List<Product> products = productDAO.search(keyword);















            request.setAttribute("products", products);







            request.setAttribute("keyword", keyword);







            request.setAttribute("totalProducts", products.size());















            request.getRequestDispatcher("/view/product/search.jsp").forward(request, response);







        }















        // ================= CATEGORY =================







        else if (path.equals("/category")) {















            int categoryId = Integer.parseInt(request.getParameter("id"));















            List<Product> products = productDAO.findByCategory(categoryId);















            request.setAttribute("products", products);







            request.setAttribute("categoryId", categoryId);







            request.setAttribute("totalProducts", products.size());















            request.getRequestDispatcher("/view/product/category.jsp").forward(request, response);







        }















        // ================= DEFAULT =================







        else {







            response.sendRedirect(request.getContextPath() + "/products");







        }







    }







} 