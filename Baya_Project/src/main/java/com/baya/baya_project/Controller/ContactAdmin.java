package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ContactDao;
import com.baya.baya_project.Model.Contact;
import com.baya.baya_project.service.ContactService;
import com.baya.baya_project.service.UserAdminService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;


@WebServlet(name = "ContactAdmin", urlPatterns = {"/contactAd"})
public class ContactAdmin extends HttpServlet {
    private ContactDao contactDao = new ContactDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Contact> contactList = contactDao.selectAll();
        request.setAttribute("contactList", contactList);
        request.getRequestDispatcher("contactAdmin.jsp").forward(request, response);
    }
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        ContactService contactService = new ContactService();
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                contactService.delete(id);
                request.setAttribute("message", "Xóa thông tin phản hồi thành công.");
            } catch (Exception e) {
                request.setAttribute("message", "Đã xảy ra lỗi khi xóa thông tin phản hồi: " + e.getMessage());
            }
        }
        doGet(request, response);
    }
}

