package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.NewsDao;
import com.baya.baya_project.Model.News;
import com.baya.baya_project.service.ResponseStatus;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.json.JSONObject;

import java.io.BufferedReader;
import java.io.IOException;

@WebServlet(name = "EditArticlePage", value = "/editArticle")
public class EditArticlePage extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        BufferedReader reader = request.getReader();
        StringBuilder sb = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            sb.append(line);
        }
        try {
            System.out.println(sb.toString());
            String jsonString = sb.toString();
            JSONObject json = new JSONObject(jsonString);

            int newsID = Integer.parseInt(json.getString("newsID"));
            int typeID = Integer.parseInt(json.getString("newsTypeID"));
            String thumbnail = json.getString("thumbnail");
            String title = json.getString("tiltle");
            String content = json.getString("content");
            News news = new News();
            news.setNewsID(newsID);
            news.setTitle(title);
            news.setContent(content);
            news.setThumbnail(thumbnail);
            news.setNewsTypeID(typeID);
            NewsDao newsDao = new NewsDao();
            int insert =  newsDao.update(news);
            String message;
            String url;
            if(insert>=1){
                ResponseStatus.successResponse(response);
            }else{
                message = "Đã xảy ra lỗi trong quá trình thêm, vui lòng thử lại";
                ResponseStatus.sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, message);
            }

        }
        catch (Exception e) {
            ResponseStatus.sendErrorResponse(response, HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi hệ thống");

        }



    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
     doGet(request, response);
    }
}