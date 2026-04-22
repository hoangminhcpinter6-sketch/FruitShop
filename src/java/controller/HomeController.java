package controller;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;

import java.io.IOException;







import java.util.List;















import model.Product;
import model.User;
import model.Order;
import dal.OrderDAO;







import service.ProductService;







import service.UserService;















public class HomeController extends HttpServlet {















    private final ProductService productService = new ProductService();







    private final UserService userService = new UserService();
    private final OrderDAO orderDAO = new OrderDAO();















    @Override







    protected void doGet(HttpServletRequest request, HttpServletResponse response)







            throws ServletException, IOException {















        String action = request.getServletPath();















        if (action == null) action = "/home";















        switch (action) {







            case "/":







            case "/home":







                showHome(request, response);







                break;















            case "/login":







                request.getRequestDispatcher("/view/login.jsp").forward(request, response);







                break;















            case "/register":







                request.getRequestDispatcher("/view/register.jsp").forward(request, response);







                break;















            case "/logout":







                HttpSession session = request.getSession();







                session.invalidate();







                response.sendRedirect(request.getContextPath() + "/home");







                break;















            case "/orders":
                showOrders(request, response);
                break;
            case "/profile":
                showProfile(request, response);
                break;
            case "/change-password":
                showChangePassword(request, response);
                break;
            default:







                response.sendRedirect(request.getContextPath() + "/home");







                break;







        }







    }















    private void showHome(HttpServletRequest request, HttpServletResponse response)







            throws ServletException, IOException {















        List<Product> products = productService.findAll();















        request.setAttribute("products", products);















        HttpSession session = request.getSession(false);







        if (session != null) {







            request.setAttribute("loggedInUser", session.getAttribute("loggedInUser"));







        }















        request.getRequestDispatcher("/view/home.jsp").forward(request, response);







    }















    @Override







    protected void doPost(HttpServletRequest request, HttpServletResponse response)







            throws ServletException, IOException {















        String action = request.getServletPath();















        if ("/login".equals(action)) {







            login(request, response);







        } else if ("/register".equals(action)) {







            register(request, response);







        } else {







            response.sendRedirect(request.getContextPath() + "/home");







        }







    }















    private void login(HttpServletRequest request, HttpServletResponse response)







            throws IOException, ServletException {















        String username = request.getParameter("username");







        String password = request.getParameter("password");















        User user = userService.authenticate(username, password);















        if (user != null) {







            HttpSession session = request.getSession();







            session.setAttribute("loggedInUser", user);

            
            response.sendRedirect(request.getContextPath() + "/home");

        } else {

            request.setAttribute("error", "Sai tài khoản hoặc mật khẩu");
            request.getRequestDispatcher("/view/login.jsp").forward(request, response);

        }

    }

    private void register(HttpServletRequest request, HttpServletResponse response)


            throws IOException, ServletException {

        User u = new User();

        u.setUsername(request.getParameter("username"));

        u.setPassword(request.getParameter("password"));

        u.setFullname(request.getParameter("fullname"));

        u.setEmail(request.getParameter("email"));

        boolean ok = userService.register(u);
        if (ok) {







            response.sendRedirect(request.getContextPath() + "/login");







        } else {







            request.setAttribute("error", "Đăng ký thất bại");







            request.getRequestDispatcher("/view/register.jsp").forward(request, response);







        }







    }

    private void showOrders(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("loggedInUser") : null;
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        List<Order> orders = orderDAO.getByUserId(user.getId());
        request.setAttribute("orders", orders);
        request.getRequestDispatcher("/view/user/orders.jsp").forward(request, response);
    }

    private void showProfile(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        request.getRequestDispatcher("/view/user/profile.jsp").forward(request, response);
    }

    private void showChangePassword(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }
        request.getRequestDispatcher("/view/user/change-password.jsp").forward(request, response);
    }
}