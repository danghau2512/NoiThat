package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashPasswords;
import com.baya.baya_project.Model.User;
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
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        if (session.getAttribute("user") != null) {
            response.sendRedirect("/profile");
            return;
        }
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        if (email == null || password == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        UserDAO userDAO = new UserDAO();
        User user = userDAO.findUserByEmail(email);

        if (user != null) {
            HashPasswords hashPasswords = new HashPasswords();
            if (hashPasswords.checkPassword(password, user.getPassword())) {
                session.setAttribute("user", user);
                if (user.getRoleID() == 1) {
                    response.sendRedirect("/");
                } else {
                    response.sendRedirect("adminPage.jsp");
                }
                return;
            } else {
                request.setAttribute("message", "Tên đăng nhập hoặc mật khẩu sai");
            }
        } else {
            request.setAttribute("message", "Không tìm thấy người dùng");
        }
        RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
        rd.forward(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
