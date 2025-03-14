package com.baya.baya_project.Handle;

import com.auth0.jwt.JWT;
import com.auth0.jwt.JWTVerifier;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import com.auth0.jwt.interfaces.DecodedJWT;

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
    public String confirmToken(String token) {
        try {
            Algorithm algorithm = Algorithm.HMAC256(SECRET_KEY);
            JWTVerifier verifier = JWT.require(algorithm)
                    .withClaim("purpose", "email_verification")
                    .build();
            DecodedJWT decodedJWT = verifier.verify(token);
            return decodedJWT.getSubject(); // Trả về email nếu hợp lệ
        } catch (JWTVerificationException exception) {
            return null; // Token không hợp lệ
        }
    }


    public static void main(String[] args) {
        JWTUtil jwtUtil = new JWTUtil();
        String token = jwtUtil.verifyEmail("email@gmail.com");
        System.out.println("tokens "+token);
        System.out.println("decode "+jwtUtil.confirmToken(token));
    }


}
