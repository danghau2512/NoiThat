package com.baya.baya_project.Controller;

import com.baya.baya_project.service.ResponseStatus;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONArray;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

@WebServlet(name = "NewRoleAdmin", value = "/newRole")
public class NewRoleAdmin extends HttpServlet {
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
        try{
            System.out.println(sb.toString());
            String jsonString = sb.toString();
            JSONObject json = new JSONObject(jsonString);
            String roleName = json.getString("roleName");
            String roleTick = json.getString("roleTick");
            JSONObject jsonRoleTick = new JSONObject(roleTick);
            System.out.println(jsonRoleTick.toString());

            HashMap<Integer, List<Integer>> map = new HashMap<>();
            for(String key : jsonRoleTick.keySet()) {
                System.out.println("ten key: " + key);

                JSONArray array = jsonRoleTick.getJSONArray(key);
                System.out.println("array:"+ array.toString());
                List<Integer> list = new ArrayList<>();
                for(int i = 0; i < array.length(); i++) {
                    list.add(array.getInt(i));
                }
                map.put(Integer.parseInt(key), list);
            }
            System.out.println("map:"+ map.toString());



        }catch (Exception e){
            ResponseStatus.sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi hệ thống: " );


        }

    }
}