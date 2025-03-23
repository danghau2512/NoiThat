package com.baya.baya_project.Model;


import org.mindrot.jbcrypt.BCrypt;

public class HashPasswords {
    public HashPasswords() {

    }
    public static String hashPassword(String pass){
        return BCrypt.hashpw(pass, BCrypt.gensalt());
    }

    public static boolean checkPassword(String pass, String hash){
        return BCrypt.checkpw(pass, hash);
    }

    public static void main(String[] args) {
        String password = "123456789";
        String hashedPassword = BCrypt.hashpw(password, BCrypt.gensalt());
        String hashedPassword_2 = BCrypt.hashpw(password, BCrypt.gensalt());
        System.out.println("truoc: " + hashedPassword);
        System.out.println("truoc 2: " + hashedPassword);

        // Verifying the password
        boolean isPasswordCorrect = BCrypt.checkpw("1234566", hashedPassword_2);
        System.out.println("sau: " + isPasswordCorrect);
    }

}
