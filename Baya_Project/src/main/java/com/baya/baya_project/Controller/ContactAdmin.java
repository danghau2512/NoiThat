package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.ContactDao;
import com.baya.baya_project.Model.Contact;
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
}

