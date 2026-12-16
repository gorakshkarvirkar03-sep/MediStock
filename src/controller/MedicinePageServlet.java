package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import model.Medicine;
import model.User;
import service.MedicineService;

@WebServlet("/medicine-page")
public class MedicinePageServlet extends HttpServlet {

    private final MedicineService service = new MedicineService();

    private boolean isOwner(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        User user = (User) session.getAttribute("loggedInUser");
        return user != null && "OWNER".equals(user.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isOwner(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        request.setAttribute("medicines", service.getAllMedicines());
        request.getRequestDispatcher("/WEB-INF/medicines.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isOwner(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        boolean ok = false;

        try {
            if ("add".equals(action)) {
                ok = service.addMedicine(new Medicine(0,
                    request.getParameter("medicineName"),
                    request.getParameter("manufacturer"),
                    request.getParameter("category"),
                    Double.parseDouble(request.getParameter("price")),
                    Integer.parseInt(request.getParameter("quantity")),
                    request.getParameter("expiryDate")));
            } else if ("update".equals(action)) {
                ok = service.updateMedicine(
                    Integer.parseInt(request.getParameter("medicineId")),
                    Double.parseDouble(request.getParameter("price")),
                    Integer.parseInt(request.getParameter("quantity")));
            } else if ("delete".equals(action)) {
                ok = service.deleteMedicine(
                    Integer.parseInt(request.getParameter("medicineId")));
            }
        } catch (NumberFormatException e) {
            ok = false;
        }

        response.sendRedirect(request.getContextPath() + "/medicine-page?ok=" + ok);
    }
}
