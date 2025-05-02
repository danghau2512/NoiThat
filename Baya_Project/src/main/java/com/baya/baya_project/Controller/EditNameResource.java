package com.baya.baya_project.Controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;

@WebServlet(name = "EditNameResource", value = "/editNameResource")
public class EditNameResource extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        BufferedReader reader = request.getReader();
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }
        System.out.println(sb.toString());
        String jsonString = sb.toString();
        JSONObject json = new JSONObject(jsonString);


        int featureID = json.getInt("featureID");
        String featureName = json.getString("featureName");
        String type = json.getString("type");
        System.out.println("Feature ID: " + featureID);
        System.out.println("Feature Name: " + featureName);
        System.out.println("Type: " + type);



    }
}