package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "ForgetPassword", value = "/forgetPassword")
public class ForgetPassword extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email = request.getParameter("email");
        UserDAO dao = new UserDAO();
        String url;
        String message;
        if(dao.checkEmail(email)) {
            session.setAttribute("email", email);
            url = "ForgetPasswordC.jsp";

        }
        else{
            message = "Không tìm thấy email";
            url ="ForgetPassword.jsp";

        }
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}