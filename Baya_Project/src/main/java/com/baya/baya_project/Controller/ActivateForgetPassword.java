package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashTokens;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalDateTime;

@WebServlet(name = "ActivateForgetPassword", value = "/activateForgetPassword")
public class ActivateForgetPassword extends HttpServlet {
    public final int IS_ACTIVE = 1;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String activeTokens = request.getParameter("tokens");
        HttpSession session = request.getSession();
        System.out.println(activeTokens);
        UserDAO userDAO = new UserDAO();
        String email = request.getParameter("email");
        int type = -1;
        String message;
        if (activeTokens == null || activeTokens.isEmpty()) {
            response.sendRedirect("/errorTokens");
            return;
        }
        else{
            LocalDateTime now = LocalDateTime.now();
            if (userDAO.checkEmail(email) && new HashTokens().checkTokens(activeTokens, userDAO.getActiveCode(email))) {
                LocalDateTime timeCreated = userDAO.getTimeActiveMail(email);
                if (Duration.between(now, timeCreated).toHours() < 24) {
                    if (userDAO.updateCreateAt(now, email) > 0) {

                        request.getRequestDispatcher("/ForgetPasswordC.jsp").forward(request, response);
                        return;
                    }
                } else {


                    session.setAttribute("email", email);

                    response.sendRedirect("/expiredTokens");
                    return;
                }


            }
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}