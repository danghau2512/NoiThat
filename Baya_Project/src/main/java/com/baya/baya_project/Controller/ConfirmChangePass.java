package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashPasswords;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "ConfirmChangePass", value = "/confirmPassword")
public class ConfirmChangePass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email;
        if(session.getAttribute("user") != null) {
           User user =  (User) session.getAttribute("user");
           email = user.getEmail();
        }
        else{
            email = session.getAttribute("email").toString();
        }


        String password = request.getParameter("password");
        UserDAO dao = new UserDAO();
        User user =dao.findUserByEmail(email);

        user.setPassword(new HashPasswords().hashPassword(password));
        String url;
        String message;
        if(dao.updatePassword(user.getEmail(), user.getPassword() ) >=1){

            message ="Thành công";
            url = "Success.jsp";

            
        }
        else{
            message="Đã xảy ra lỗi";
            request.setAttribute("message", message);
            url = "ForgetPasswordC.jsp";

        }
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}