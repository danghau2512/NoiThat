package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.service.UserAdminService;
import com.baya.baya_project.service.LogServiceAdmin;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.util.List;
@WebServlet(name = "UserPageAdmin", value = "/userPage")
public class UserPageAdmin extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        UserDAO userDAO = new UserDAO();
        List<User> listUser = userDAO.selectAll();
        request.setAttribute("listUser", listUser);
        RequestDispatcher rd = request.getRequestDispatcher("userPage.jsp");
        rd.forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        UserAdminService userAdminService = new UserAdminService();
        LogServiceAdmin logServiceAdmin = new LogServiceAdmin();

        if ("delete".equals(action)) {
            try {
                int userIdToDelete = Integer.parseInt(request.getParameter("id"));
                User deletedUser = userAdminService.deleteUser(userIdToDelete);

                if (deletedUser != null) {
                    HttpSession session = request.getSession();
                    Integer adminId = (Integer) session.getAttribute("adminId");
                    logServiceAdmin.alert(
                            adminId,
                            "Admin Panel",
                            "Đang thực hiện xóa  User ID: " + deletedUser.getUserID(),
                            "Deleted"
                    );
                    request.setAttribute("message", "Xóa người dùng thành công.");
                } else {
                    request.setAttribute("message", "Người dùng không tồn tại.");
                }
            } catch (Exception e) {
                request.setAttribute("message", "Đã xảy ra lỗi khi xóa người dùng: " + e.getMessage());
            }
        }
        doGet(request, response);
    }

}