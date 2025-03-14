package com.baya.baya_project.Handle;

import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;

import java.util.Date;

public class JWTUtil {
    public final String SECRET_KEY = "NONG_LAM_UNIVERSITY";
    public final int EXPIRATION_TIME = 15*60*1000;
    public String verifyEmail(String email) {
        return JWT.create()
                .withSubject(email)
                .withClaim("purpose", "email_verification")
                .withExpiresAt(new Date(System.currentTimeMillis() + EXPIRATION_TIME))
                .sign(Algorithm.HMAC256(SECRET_KEY));
    }


    public static void main(String[] args) {
        JWTUtil jwtUtil = new JWTUtil();
        String token = jwtUtil.verifyEmail("email@gmail.com");
        System.out.println(token);
    }


}
