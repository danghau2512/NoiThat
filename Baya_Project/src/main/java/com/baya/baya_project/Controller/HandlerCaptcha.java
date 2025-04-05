package com.baya.baya_project.Controller;

import com.baya.baya_project.Handle.CaptchaGoogle;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "HandlerCaptcha", value = "/handlerCaptcha")
public class HandlerCaptcha extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userResponse = request.getParameter("respone");
        boolean result = new CaptchaGoogle().getCaptcha(userResponse);
        System.out.println(result);

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}