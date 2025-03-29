package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashPasswords;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.LogServiceAdmin;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet(name = "helloServlet", value = "/login")
public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Login() {
        super();
    }

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();

        // Nếu đã đăng nhập, chuyển hướng
        if (session.getAttribute("user") != null) {
            response.sendRedirect("/profile");
            return;
        }

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null) {
            response.sendRedirect("/login.jsp");
            return;
        }

        UserDAO userDAO = new UserDAO();
        User user = userDAO.findUserByEmail(email);
        LogService logServiceUser = new LogService();
        LogServiceAdmin logServiceAdmin = new LogServiceAdmin();

        String location = "Đăng nhập";
        String beforeData = "Email " + email + " đang thực hiện đăng nhập";
        String afterData;
        String message;
        String url;

        if (user != null) {
            HashPasswords hashPasswords = new HashPasswords();

            if (hashPasswords.checkPassword(password, user.getPassword())) {
                session.setAttribute("user", user);

                if (user.getRoleID() == 1) {
                    // User đăng nhập thành công
                    afterData = user.getEmail() + " đăng nhập thành công với vai trò User";
                    logServiceUser.alert(user.getUserID(), location, beforeData, afterData);
                    response.sendRedirect("/");
                } else {
                    // Admin đăng nhập thành công
                    session.setAttribute("adminId", user.getUserID()); // Lưu adminId vào session
                    afterData = user.getEmail() + " đăng nhập thành công với vai trò Admin";
                    logServiceAdmin.alert(user.getUserID(), location, beforeData, afterData);
                    response.sendRedirect("adminPage.jsp");
                }
                return;
            } else {
                // Sai mật khẩu
                afterData = "Đăng nhập thất bại, mật khẩu không chính xác";
                message = "Tên đăng nhập hoặc mật khẩu sai";
                url = "login.jsp";
            }
        } else {
            // Không tìm thấy user
            afterData = "Login thất bại, email không tồn tại";
            message = "Không tìm thấy người dùng";
            url = "login.jsp";
        }

        // Ghi log thất bại vào bảng tương ứng
        if (user != null) {
            if (user.getRoleID() == 1) {
                logServiceUser.alert(user.getUserID(), location, beforeData, afterData);
            } else {
                logServiceAdmin.alert(user.getUserID(), location, beforeData, afterData);
            }
        } else {
            logServiceUser.alert(null, location, beforeData, afterData);
        }

        request.setAttribute("message", message);
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
