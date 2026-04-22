package controller;

import dal.CartDAO;
import dal.ProductDAO;
import model.*;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

public class CartController extends HttpServlet {

    private CartDAO cartDAO = new CartDAO();
    private ProductDAO productDAO = new ProductDAO();

    // ================== VIEW CART ==================
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        Cart cart = cartDAO.getOrCreate(user.getId()); // ✅ fix

        List<CartItem> cartItems = (cart.getCartItems() != null)
                ? cart.getCartItems()
                : new ArrayList<>();

        request.setAttribute("cartItems", cartItems);
        request.setAttribute("cartTotal", cart.getTotalAmount());

        String uri = request.getRequestURI();
        if (uri.endsWith("/checkout")) {
            request.getRequestDispatcher("/view/cart/checkout.jsp").forward(request, response);
            return;
        } else if (uri.endsWith("/success")) {
            request.getRequestDispatcher("/view/cart/success.jsp").forward(request, response);
            return;
        }

        request.getRequestDispatcher("/view/cart/view.jsp").forward(request, response);
    }

    // ================== HANDLE ACTION ==================
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String uri = request.getRequestURI();

        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedInUser");

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int userId = user.getId();
        Cart cart = cartDAO.getOrCreate(userId); // ✅ luôn có cart

        try {

            // ================= ADD =================
            if (uri.endsWith("/add")) {

                int productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                Product p = productDAO.findById(productId);

                if (p != null && quantity > 0 && p.getStock() >= quantity) {
                    cartDAO.addToCart(userId, productId, quantity);
                }

                response.sendRedirect(request.getContextPath() + "/cart");
            }

            // ================= UPDATE =================
            else if (uri.endsWith("/update")) {

                int productId = Integer.parseInt(request.getParameter("productId"));
                int quantity = Integer.parseInt(request.getParameter("quantity"));

                if (quantity <= 0) {
                    cartDAO.removeItem(cart.getId(), productId); // ✅ fix
                } else {
                    cartDAO.updateQuantity(cart.getId(), productId, quantity); // ✅ fix
                }

                response.sendRedirect(request.getContextPath() + "/cart");
            }

            // ================= REMOVE =================
            else if (uri.endsWith("/remove")) {

                int productId = Integer.parseInt(request.getParameter("productId"));

                cartDAO.removeItem(cart.getId(), productId); // ✅ fix

                response.sendRedirect(request.getContextPath() + "/cart");
            }

            // ================= CHECKOUT =================
            else if (uri.endsWith("/checkout")) {
                String address = request.getParameter("address");
                String payment = request.getParameter("payment");
                String note = request.getParameter("note");

                if (cart.getCartItems() == null || cart.getCartItems().isEmpty()) {
                    response.sendRedirect(request.getContextPath() + "/cart");
                    return;
                }

                dal.OrderDAO orderDAO = new dal.OrderDAO();
                Order o = new Order();
                o.setUser(user);
                o.setTotal(cart.getTotalAmount());
                o.setAddress(address);
                o.setPayment(payment);
                o.setStatus("Pending");
                o.setNote(note);

                int orderId = orderDAO.create(o);
                if (orderId > 0) {
                    // Reduce stock
                    for (CartItem item : cart.getCartItems()) {
                        Product p = item.getProduct();
                        int newStock = p.getStock() - item.getQuantity();
                        if (newStock < 0) newStock = 0;
                        p.setStock(newStock);
                        productDAO.update(p);
                    }
                    // Clear cart
                    cartDAO.clearCart(cart.getId());
                    response.sendRedirect(request.getContextPath() + "/cart/success");
                } else {
                    response.sendRedirect(request.getContextPath() + "/cart/checkout?error=1");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}