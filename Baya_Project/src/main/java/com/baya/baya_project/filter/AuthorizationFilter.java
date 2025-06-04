package com.baya.baya_project.filter;

import com.baya.baya_project.Dao.PermissionDao;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.PermissionCacheManager;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.Model.UserPrincipal;
import com.baya.baya_project.service.ResponseStatus;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.util.Set;

@WebFilter("/admin/*")
public class AuthorizationFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpSession session = ((HttpServletRequest) req).getSession();
        PermissionDao permissionDao = new PermissionDao();
        UserDAO dao = new UserDAO();
        User user = dao.getUserById(30);
        Set<String> permissions = permissionDao.getPermissionsByUserId(30);
        UserPrincipal userPrincipal = new UserPrincipal();
        userPrincipal.setUser(user);
        userPrincipal.setPermissions(permissions);
        System.out.println("USER PRINCICAL: " + userPrincipal);
        session.setAttribute("user", userPrincipal);
        chain.doFilter(req, res);
//        HttpServletRequest request = (HttpServletRequest) req;
//        HttpServletResponse response = (HttpServletResponse) res;
//
//        HttpSession session = request.getSession(false);
//        if (session == null || session.getAttribute("user") == null) {
//            response.sendRedirect("/login.jsp");
//            return;
//        }
//
//        UserPrincipal principal = (UserPrincipal) session.getAttribute("user");
//        System.out.println("principal : " + principal);
//        if (PermissionCacheManager.isUserInvalidated(principal.getUser().getUserID())) {
//            session.invalidate(); // xóa session
//            response.sendRedirect("/login.jsp");
//            return;
//        }
//        try {
//            String uri = request.getRequestURI();
//            System.out.println("URI: " + uri);
//
//            String[] parts = uri.split("/");
//            String feature = parts[2];
//            String action = parts[3];
//            System.out.println("action : " + action);
//            System.out.println("feature : " + feature);
//            String permissionKey = feature + ":" + action;
//            System.out.println("permissionKey : " + permissionKey);
//            System.out.println(permissionKey);
//            chain.doFilter(req, res);
//            return;
//            if (principal.getPermissions().contains(permissionKey)) {
//                System.out.println("Permission granted");
//                chain.doFilter(req, res);
//            } else {
//
//                System.out.println("Permission denied");
////                ResponseStatus.sendErrorResponse(response, HttpServletResponse.SC_FORBIDDEN, "Truy cập bị từ chối");
//               response.setStatus(HttpServletResponse.SC_FORBIDDEN);
//                return;
//            }
//       } catch (Exception e) {
//        response.sendRedirect("/error-404.jsp");
//        }

    }
}
