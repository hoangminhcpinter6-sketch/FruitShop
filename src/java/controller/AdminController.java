package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AdminController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Object userObj = session != null ? session.getAttribute("loggedInUser") : null;

        // Check if user is logged in and is admin
        if (userObj == null || !(userObj instanceof model.User) || !((model.User) userObj).isAdmin()) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String path = request.getPathInfo();
        if (path == null) path = "/";

        switch (path) {
            case "/":
            case "/dashboard":
                showDashboard(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/admin/dashboard");
                break;
        }
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setAttribute("loggedInUser", request.getSession(false).getAttribute("loggedInUser"));
        request.getRequestDispatcher("/view/admin/dashboard.jsp").forward(request, response);
    }
}
