package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Contact;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class ContactDao implements DaoInterface<Contact>{

    private Jdbi jdbi;
    public ContactDao() {
        jdbi = JDBIConnector.getJdbi();
    }


    @Override
    public List<Contact> selectAll() {
        return jdbi.withHandle(
                handle -> {
                    return handle.createQuery("select * from contact").mapToBean(Contact.class).list();
                }
        );
    }

    @Override
    public Contact selectById(String id) {
        return null;
    }

    @Override
    public Contact selectById(int id) {
        return null;
    }

    @Override
    public int insert(Contact contact) {
        return jdbi.withHandle(handle -> {
            return handle.createUpdate(
                    "insert into contact(fullname,phoneNumber,email,message,userID) values(?,?,?,?,?)"
            ).bind(0,contact.getFullname())
                    .bind(1,contact.getPhoneNumber())
                    .bind(2,contact.getEmail())
                    .bind(3,contact.getMessage())
                    .bind(4,contact.getUserID()).execute();
        });
    }

    @Override
    public int update(Contact contact) {
        return 0;
    }

    @Override
    public int delete(String id) {
        return 0;
    }
}
