package com.baya.baya_project.Controller;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Handle.AccountGoogle;
import com.baya.baya_project.Handle.GoogleDTO;
import com.baya.baya_project.Model.User;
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
        HttpSession session = request.getSession();
        if(acc == null || acc.getEmail() == null)
        {
            response.sendRedirect("error-404.jsp");
            return;
        }
        UserDAO dao = new UserDAO();
        String url=null;
        if(dao.checkEmail(acc.getEmail())){
            User user = dao.findUserByEmail(acc.getEmail());
            session.setAttribute("user", user);
            url = "/";
        }
        else{
            session.setAttribute("acc", acc);
                        url = "FormLoginHandler.jsp";

        }
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);






//        RequestDispatcher rd = request.getRequestDispatcher("/index.jsp");
//        rd.forward(request, response);


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}