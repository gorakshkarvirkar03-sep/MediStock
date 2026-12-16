package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import service.UserService;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Saves a Medical Owner or Supplier account
        boolean created = new UserService().register(
            request.getParameter("username"),
            request.getParameter("password"),
            request.getParameter("fullName"),
            request.getParameter("role"));

        if (created) {
            response.sendRedirect(
                request.getContextPath() + "/login.jsp?registered=1");
        } else {
            request.setAttribute("errorMessage",
                "Could not register. Try another username, and use at least 8 characters for the password.");
            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);
        }
    }
}
