<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.Supplier" %>
<%!
    private String safe(String s) {
        return s == null ? "" : s.replace("&", "&amp;").replace("<", "&lt;").replace("\"", "&quot;");
    }
%>
<%
    Supplier s = (Supplier) request.getAttribute("supplier");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Supplier Details</title>
    <style>
        body { font-family: "Segoe UI", Arial, sans-serif; background: #eef4f2; color: #17332e; margin: 30px; }
        form { max-width: 480px; background: #fff; padding: 24px; border-radius: 10px; }
        label { display: block; margin-bottom: 12px; }
        input { display: block; width: 100%; box-sizing: border-box; padding: 9px; border: 1px solid #b9d3cc; border-radius: 6px; }
        button { padding: 10px 18px; background: #0f5c4d; color: #fff; border: 0; border-radius: 6px; cursor: pointer; }
    </style>
</head>
<body>
    <h1>My Business Details</h1>
    <p><a href="${pageContext.request.contextPath}/dashboard.jsp">Back to dashboard</a></p>
    <p>${param.ok == 'true' ? 'Saved successfully.' : ''}${param.ok == 'false' ? 'Could not save. Check the details.' : ''}</p>

    <form method="post" action="${pageContext.request.contextPath}/supplier-page">
        <label>Business name <input name="supplierName" maxlength="100" required value="<%= s == null ? "" : safe(s.getSupplierName()) %>"></label>
        <label>Contact person <input name="contactPerson" maxlength="100" value="<%= s == null ? "" : safe(s.getContactPerson()) %>"></label>
        <label>Phone <input name="phone" maxlength="15" value="<%= s == null ? "" : safe(s.getPhone()) %>"></label>
        <label>Email <input name="email" type="email" maxlength="100" value="<%= s == null ? "" : safe(s.getEmail()) %>"></label>
        <label>Address <input name="address" maxlength="255" value="<%= s == null ? "" : safe(s.getAddress()) %>"></label>
        <button>Save details</button>
    </form>
</body>
</html>