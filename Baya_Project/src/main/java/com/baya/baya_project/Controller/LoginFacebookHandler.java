package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Handle.AccountFB;
import com.baya.baya_project.Handle.FacebookDTO;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "LoginFacebookHandler", value = "/loginFacebookHandler")
public class LoginFacebookHandler extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String code = request.getParameter("code");
        System.out.println("code"+code);
        FacebookDTO dto = new FacebookDTO();
        String tokens = dto.getToken(code);
        System.out.println(tokens);
        AccountFB acc = dto.getUserInfo(tokens);
        System.out.println(acc);
        UserDAO dao = new UserDAO();
        if(acc == null )
        {
            response.sendRedirect("error-404.jsp");
            return;
        }
        String url=null;
        if(acc.getEmail() !=null){
          if(dao.checkEmail(acc.getEmail())) {
              if(dao.checkStatus(acc.getEmail()) == 1){
                  User user = dao.findUserByEmail(acc.getEmail());
                  session.setAttribute("user", user);
                  url = "/";
              }
              else if(dao.checkStatus(acc.getEmail()) == 2){
                  int type = 2;
                  request.setAttribute("type", type);
                  url = "resultRegister.jsp";
              }
//              User user = dao.findUserByEmail(acc.getEmail());
//              session.setAttribute("user", user);
//              url = "/";

          }
        }
        else{
            request.setAttribute("acc", acc);
            url = "FormLoginFBHandler.jsp";
        }
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    doGet(request, response);
    }
}