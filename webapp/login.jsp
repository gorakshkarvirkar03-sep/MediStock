<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MediStock Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>
    <main class="card">
        <section class="brand">
            <div class="logo">&#10010;</div>
            <h1>MediStock</h1>
            <p>Medicines, stock, suppliers and sales in one place.</p>
        </section>
        <section class="panel">
            <h2>Sign in</h2>
            <p class="error">${errorMessage}</p>
            <p>${param.registered == '1' ? 'Account created. Please sign in.' : ''}</p>
            <form action="${pageContext.request.contextPath}/login" method="post">
                <fieldset>
                    <legend>I am signing in as</legend>
                    <label><input type="radio" name="role" value="ADMIN" checked><span>Admin</span></label>
                    <label><input type="radio" name="role" value="OWNER"><span>Medical Owner</span></label>
                    <label><input type="radio" name="role" value="SUPPLIER"><span>Supplier</span></label>
                </fieldset>
                <label class="field">Username
                    <input type="text" name="username" autocomplete="username" required>
                </label>
                <label class="field">Password
                    <input type="password" name="password" autocomplete="current-password" required>
                </label>
                <button type="submit">Sign in</button>
            </form>
            <p>New user? <a href="${pageContext.request.contextPath}/register.jsp">Register</a></p>
        </section>
    </main>
</body>
</html>