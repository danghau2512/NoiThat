package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ContactDao;
import com.baya.baya_project.Model.JavaMail;
import com.baya.baya_project.Model.Contact;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;


@WebServlet("/replyContact")
public class ReplyContactServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String contactId = request.getParameter("contactId");
        String email = request.getParameter("email");
        String replyMessage = request.getParameter("replyMessage");

        Contact contact = new Contact();
        contact.setContactID(Integer.parseInt(contactId));
        contact.setReplyMessage(replyMessage);
        contact.setStatus("replied");
        contact.setReplyTime(new java.sql.Timestamp(System.currentTimeMillis()));

        JavaMail mailSender = new JavaMail();
        mailSender.sendEmail(email, "Phản hồi từ BAYA", replyMessage);

        ContactDao contactDao = new ContactDao();
        int result = contactDao.update(contact);

        if (result > 0) {
            response.getWriter().write("success");
        } else {
            response.getWriter().write("failure");
        }
    }
}


