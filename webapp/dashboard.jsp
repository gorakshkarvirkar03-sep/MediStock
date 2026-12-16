<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ page import="model.User" %>
<%
    response.setHeader("Cache-Control", "no-store");
    jakarta.servlet.http.HttpSession s = request.getSession(false);

    if ("POST".equals(request.getMethod()) && s != null) {
        s.invalidate();
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    User user = s == null ? null : (User) s.getAttribute("loggedInUser");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    String role = user.getRole();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>MediStock Dashboard</title>
    <style>
        body { margin: 0; font-family: "Segoe UI", Arial, sans-serif; background: #eef4f2; color: #17332e; }
        header { display: flex; justify-content: space-between; align-items: center; padding: 14px 40px; background: #0f5c4d; color: #fff; }
        header h2, header form { margin: 0; }
        main { max-width: 720px; margin: 40px auto; padding: 0 20px; }
        .box { background: #fff; border: 1px solid #cfe0db; border-radius: 8px; padding: 22px; }
        a.btn { display: inline-block; padding: 12px 22px; background: #0f5c4d; color: #fff; border-radius: 8px; text-decoration: none; }
        button { padding: 8px 18px; cursor: pointer; }
    </style>
</head>
<body>
    <header>
        <h2>MediStock</h2>
        <form method="post" action="${pageContext.request.contextPath}/dashboard.jsp">
            <button type="submit">Log out</button>
        </form>
    </header>
    <main>
        <h1><%= "OWNER".equals(role) ? "Medical Owner" : "SUPPLIER".equals(role) ? "Supplier" : "Admin" %> Dashboard</h1>
        <div class="box">
            <% if ("OWNER".equals(role)) { %>
                <p>Add, update and delete your medicines.</p>
                <a class="btn" href="${pageContext.request.contextPath}/medicine-page">Manage medicines</a>
                            <% } else if ("SUPPLIER".equals(role)) { %>
                <p>Add and update your business details.</p>
                <a class="btn" href="${pageContext.request.contextPath}/supplier-page">Manage details</a>
            <% } else { %>
                <p>This module is coming next.</p>
            <% } %>
        </div>
    </main>
</body>
</html>