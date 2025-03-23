package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashTokens;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalDateTime;

@WebServlet(name = "ActiveTokensRegister", value = "/activate")
public class ActivateTokensRegister extends HttpServlet {
    public final int IS_ACTIVE = 1;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String activeTokens = request.getParameter("tokens");
        System.out.println(activeTokens);
        UserDAO userDAO = new UserDAO();
        String email = request.getParameter("email");
        int type = -1;
        String message;
        if (activeTokens == null || activeTokens.isEmpty()) {
            response.sendRedirect("/errorTokens");
            return;
        } else {
//
//            if (result != null) {
//                UserDAO dao = new UserDAO();
//                if (dao.updateStatus(result, IS_ACTIVE) > 0) {
//                    type = 1;
//                    response.sendRedirect("/successTokens");
//                    return;
//                }
//            } else {
//                response.sendRedirect("/errorTokens");
//                return;
//            }
            LocalDateTime now = LocalDateTime.now();
            HttpSession session = request.getSession();
            if (userDAO.checkStatus(email) == IS_ACTIVE) {


                response.sendRedirect("/isActivate");
                return;
            }
            else {


                if (userDAO.checkEmail(email) && new HashTokens().checkTokens(activeTokens, userDAO.getActiveCode(email))) {
                    LocalDateTime timeCreated = userDAO.getTimeActiveMail(email);
                    if (Duration.between(now, timeCreated).toHours() < 24) {
                        if (userDAO.updateStatus(email, IS_ACTIVE) > 0 && userDAO.updateCreateAt(now, email) > 0) {

                            response.sendRedirect("/successTokens");
                            return;
                        }
                    } else {


                        session.setAttribute("email", email);

                        response.sendRedirect("/expiredTokens");
                        return;
                    }


                }
            }
            response.sendRedirect("/errorTokens");
            return;

        }


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}