package com.baya.baya_project.Controller;

import com.baya.baya_project.Handle.AccountFB;
import com.baya.baya_project.Handle.FacebookDTO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "LoginFacebookHandle", value = "/loginFacebookHandler")
public class LoginFacebookHandler extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String code = request.getParameter("code");
        System.out.println("code"+code);
        FacebookDTO dto = new FacebookDTO();
        String tokens = dto.getToken(code);
        System.out.println(tokens);
//        AccountFB acc = dto.getUserInfo(tokens);
//        System.out.println(acc);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    doGet(request, response);
    }
}