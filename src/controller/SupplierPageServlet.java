package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import dao.SupplierDAO;
import model.Supplier;
import model.User;

@WebServlet("/supplier-page")
public class SupplierPageServlet extends HttpServlet {

    private final SupplierDAO dao = new SupplierDAO();

    private User supplierUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return null;
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "SUPPLIER".equals(user.getRole()) ? user : null;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = supplierUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        request.setAttribute("supplier", dao.getByUserId(user.getUserId()));
        request.getRequestDispatcher("/WEB-INF/suppliers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        User user = supplierUser(request);
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");

        boolean ok = dao.saveForUser(user.getUserId(), new Supplier(0,
            request.getParameter("supplierName"),
            request.getParameter("contactPerson"),
            request.getParameter("phone"),
            request.getParameter("email"),
            request.getParameter("address")));

        response.sendRedirect(request.getContextPath() + "/supplier-page?ok=" + ok);
    }
}
