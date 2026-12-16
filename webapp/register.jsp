<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>MediStock Register</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>
    <main class="card">
        <section class="brand">
            <div class="logo">&#10010;</div>
            <h1>MediStock</h1>
            <p>Create your account.</p>
        </section>
        <section class="panel">
            <h2>Register</h2>
            <p class="error">${errorMessage}</p>
            <form action="${pageContext.request.contextPath}/register" method="post">
                <fieldset>
                    <legend>I am registering as</legend>
                    <label><input type="radio" name="role" value="OWNER" checked><span>Medical Owner</span></label>
                    <label><input type="radio" name="role" value="SUPPLIER"><span>Supplier</span></label>
                </fieldset>
                <label class="field">Full name
                    <input type="text" name="fullName" maxlength="100" required>
                </label>
                <label class="field">Username
                    <input type="text" name="username" maxlength="50" required>
                </label>
                <label class="field">Password (at least 8 characters)
                    <input type="password" name="password" minlength="8" autocomplete="new-password" required>
                </label>
                <button type="submit">Create account</button>
            </form>
            <p>Already registered? <a href="${pageContext.request.contextPath}/login.jsp">Sign in</a></p>
        </section>
    </main>
</body>
</html>