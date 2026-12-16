<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, model.Medicine" %>
<%!
    private String safe(String s) {
        return s == null ? "" : s.replace("&", "&amp;").replace("<", "&lt;").replace("\"", "&quot;");
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Medicines</title>
    <style>
        body { font-family: "Segoe UI", Arial, sans-serif; background: #eef4f2; color: #17332e; margin: 30px; }
        .box { background: #fff; padding: 20px; border-radius: 10px; margin-bottom: 20px; overflow-x: auto; }
        input { padding: 8px; margin: 4px; border: 1px solid #b9d3cc; border-radius: 6px; }
        button { padding: 8px 14px; background: #0f5c4d; color: #fff; border: 0; border-radius: 6px; cursor: pointer; }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 8px; border-bottom: 1px solid #cfe0db; text-align: left; }
    </style>
</head>
<body>
    <h1>Medicines</h1>
    <p><a href="${pageContext.request.contextPath}/dashboard.jsp">Back to dashboard</a></p>
    <p>${param.ok == 'true' ? 'Saved successfully.' : ''}${param.ok == 'false' ? 'Could not save. Check the details.' : ''}</p>

    <form class="box" method="post" action="${pageContext.request.contextPath}/medicine-page">
        <input type="hidden" name="action" value="add">
        <input name="medicineName" placeholder="Medicine name" required>
        <input name="manufacturer" placeholder="Manufacturer" required>
        <input name="category" placeholder="Category" required>
        <input name="price" type="number" step="0.01" min="0" placeholder="Price" required>
        <input name="quantity" type="number" min="0" placeholder="Quantity" required>
        <label>Expiry <input name="expiryDate" type="date" required></label>
        <button>Add medicine</button>
    </form>

    <div class="box">
        <table>
            <tr><th>Name</th><th>Manufacturer</th><th>Category</th><th>Expiry</th><th>Price and quantity</th><th></th></tr>
            <% for (Medicine m : (List<Medicine>) request.getAttribute("medicines")) { %>
            <tr>
                <td><%= safe(m.getMedicineName()) %></td>
                <td><%= safe(m.getManufacturer()) %></td>
                <td><%= safe(m.getCategory()) %></td>
                <td><%= safe(m.getExpiryDate()) %></td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/medicine-page">
                        <input type="hidden" name="action" value="update">
                        <input type="hidden" name="medicineId" value="<%= m.getMedicineId() %>">
                        <input name="price" type="number" step="0.01" min="0" value="<%= m.getPrice() %>" required>
                        <input name="quantity" type="number" min="0" value="<%= m.getQuantity() %>" required>
                        <button>Update</button>
                    </form>
                </td>
                <td>
                    <form method="post" action="${pageContext.request.contextPath}/medicine-page"
                          onsubmit="return confirm('Delete this medicine?')">
                        <input type="hidden" name="action" value="delete">
                        <input type="hidden" name="medicineId" value="<%= m.getMedicineId() %>">
                        <button>Delete</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>