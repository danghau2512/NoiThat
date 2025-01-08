package com.baya.baya_project.Controller;
import com.baya.baya_project.Handle.AccountGoogle;
import com.baya.baya_project.Handle.GoogleDTO;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet(name = "LoginGoogleHandler", value = "/loginGoogleHandler")
public class LoginGoogleHandler extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String code = request.getParameter("code");
//
//        GoogleDTO googleDTO = new GoogleDTO();
//
//        String accessToken = googleDTO.getToken(code);
//        GoogleDTO user = googleDTO.getUserInfo(accessToken);
//        System.out.println(user);
        GoogleDTO googleDTO = new GoogleDTO();
        String tokens = googleDTO.getToken(code);
        System.out.println(tokens);
        AccountGoogle acc = googleDTO.getUserInfo(tokens);
        System.out.println(acc);


//        RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
//        rd.forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}