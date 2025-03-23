package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.Contact;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.service.ContactService;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;

@WebServlet(name = "Contact", value = "/contact")
public class ContactController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
            response.sendRedirect("contact.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        User user = (User) request.getSession().getAttribute("user");



        if(user == null) {
            response.sendRedirect("login");
            return;
        }

        LogService logService = new LogService();
        String beforeData= "UserId : "+user.getUserID()+" đang thực hiện bình luận " ;
        String location ="Liên hệ";
        String afterData="";

        String email = request.getParameter("email_contact");
        String phone = request.getParameter("phone_contact");
        String fullname = request.getParameter("fullname_contact");
        String content = request.getParameter("content_contact");

        ContactService  service = new ContactService();
        boolean isSuccess = service.insertContact(new Contact(fullname,Long.valueOf(phone),
                email,content,user.getUserID()));
        if(isSuccess) {
            afterData ="bình luận thành công với nội dung "+ content;
            request.setAttribute("isSuccess","success");
        }else{
            afterData ="bình luận thất bại";

            request.setAttribute("error","error");
        }
        logService.alert(user.getUserID() ,location,beforeData,afterData);
        request.getRequestDispatcher("contact.jsp").forward(request, response);
    }
}