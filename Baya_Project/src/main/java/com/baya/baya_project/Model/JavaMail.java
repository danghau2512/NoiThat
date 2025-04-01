package com.baya.baya_project.Model;

import com.baya.baya_project.service.CongratulationMail;
import com.baya.baya_project.service.VetifyAccount;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import java.util.Properties;

public class JavaMail {

    public  void sendEmail(String toEmail, String subject, String body) {

        final String fromEmail = "tailam164@gmail.com";
        final String password = "bdnpbtgnmmelluak";

        Properties props = new Properties();
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");


        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(fromEmail, password);
            }
        });


        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(fromEmail));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(toEmail)
            );
            message.setSubject(subject);
            message.setContent(body, "text/html; charset=utf-8");



            Transport.send(message);

            System.out.println("Email đã được gửi thành công!");
        } catch (MessagingException e) {
            e.printStackTrace();
            System.out.println("Gửi email thất bại!");
        }
    }

    public static void main(String[] args) {
       new JavaMail().sendEmail("22130242@st.hcmuaf.edu.vn", new VetifyAccount().getSubject(), new VetifyAccount("1111111", "22130242@st.hcmuaf.edu.vn").getContent());

    }

}
