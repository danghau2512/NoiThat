package com.baya.baya_project.Controller;

import com.auth0.jwt.JWT;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Handle.JWTUtil;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.Key;

@WebServlet(name = "ActiveTokensRegister", value = "/active")
public class ActiveTokensRegister extends HttpServlet {
    public final int IS_ACTIVE = 1;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String activeTokens = request.getParameter("tokens");
        System.out.println(activeTokens);
        int type = -1;
        String message;
        if (activeTokens == null || activeTokens.isEmpty()) {
            response.sendRedirect("/errorTokens");
            return;
        } else {
            String result = new JWTUtil().confirmToken(activeTokens);
            if (result != null) {
                UserDAO dao = new UserDAO();
                if (dao.updateStatus(result, IS_ACTIVE) > 0) {
                    type = 1;
                    response.sendRedirect("/successTokens");
                    return;
                }
            } else {
                response.sendRedirect("/errorTokens");
                return;
            }
        }


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}