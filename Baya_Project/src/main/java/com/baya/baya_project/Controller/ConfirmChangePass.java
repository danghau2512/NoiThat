package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashPasswords;
import com.baya.baya_project.Model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.time.LocalDateTime;

@WebServlet(name = "ConfirmChangePass", value = "/confirmPassword")
public class ConfirmChangePass extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String email;
        //cần xử trường hợp khi người dùng đã out tài khoản mà nhấn vào link với mk mới và mk cũ trùng nhau
        if (session.getAttribute("user") != null) {
            User user = (User) session.getAttribute("user");
            email = user.getEmail();
        } else {
            email = session.getAttribute("email").toString();
        }
        String password = request.getParameter("password");
        UserDAO dao = new UserDAO();
        User user = dao.findUserByEmail(email);
        HashPasswords hashPasswords = new HashPasswords();

        String url;
        String message;
        if (hashPasswords.checkPassword(password, dao.getPassword(user.getPassword()))) {
            message = "Mật khẩu cũ và mật khẩu mới không được trùng nhau";
            url = "/ForgetPasswordC.jsp";

        } else {


            if (dao.updatePassword(user.getEmail(), user.getPassword()) >= 1 && dao.updatePassword(user.getEmail(), user.getPassword()) > 0) {

                message = "Thành công";

                int type = 6;
                request.setAttribute("type", type);
                url ="/resultRegister.jsp";


            } else {
                message = "Đã xảy ra lỗi";
                request.setAttribute("message", message);
                url = "/ForgetPasswordC.jsp";

            }
            RequestDispatcher rd = request.getRequestDispatcher(url);
            rd.forward(request, response);

        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

    }
}