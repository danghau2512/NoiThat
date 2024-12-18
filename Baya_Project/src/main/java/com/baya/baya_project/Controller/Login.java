package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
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

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
<<<<<<< 22130217CK

        HttpSession session = request.getSession();

        System.out.println("ashvfasgd");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        if (email == null && password == null) {
=======
        HttpSession session = request.getSession();
        if(session.getAttribute("user") != null) {
                RequestDispatcher rd = request.getRequestDispatcher("profile.jsp");
                rd.forward(request, response);
                return;
        }
        System.out.println("ashvfasgd");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        if(email == null && password == null) {
>>>>>>> main
            RequestDispatcher rd = request.getRequestDispatcher("login.jsp");
            rd.forward(request, response);
            return;
        }

        UserDAO userDAO = new UserDAO();
        String url = null;
        String error = null;
        User user = userDAO.findUser(email, password);

        if (user != null) {
            session.setAttribute("user", user);
            if (user.getRoleID() == 1) {
                url = "home";
            } else {
                url = "adminPage.jsp";

            }
        } else {
            error = "Tên đăng nhập hoặc mật khẩu không hợp lệ";

            session.setAttribute("error", error);
        }

        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
    }

}