package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.User;
import service.UserService;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private UserService userService;

    @Override
    public void init() throws ServletException {
        userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
                         throws ServletException, IOException {

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
                          throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        User user = userService.login(username, password);

        // The selected role must match the account's role
        if (user != null
                && !user.getRole().equals(request.getParameter("role"))) {
            user = null;
        }

        if (user != null) {

            HttpSession session = request.getSession(true);

            session.setAttribute("loggedInUser", user);

            response.sendRedirect(
                request.getContextPath() + "/dashboard.jsp"
            );

        } else {

            request.setAttribute(
                "errorMessage",
                "Invalid username, password or role."
            );

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}