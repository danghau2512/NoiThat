package com.baya.baya_project.filter;

import com.baya.baya_project.Model.PermissionCacheManager;
import com.baya.baya_project.Model.UserPrincipal;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
@WebFilter("/admin/*")
public class AuthorizationFilter implements Filter {
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("/login.jsp");
            return;
        }

        UserPrincipal principal = (UserPrincipal) session.getAttribute("user");

        if (PermissionCacheManager.isUserInvalidated(principal.getUser().getUserID())) {
            session.invalidate(); // xóa session
            response.sendRedirect( "/login.jsp");
            return;
        }

        String uri = request.getRequestURI();
        String[] parts = uri.split("/");
        if (parts.length < 5) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "URL không hợp lệ");
            return;
        }
        String feature = parts[2];
        String action = parts[3];
        String permissionKey = feature + ":" + action;
        System.out.println(permissionKey);
        if (principal.getPermissions().contains(permissionKey)) {
            chain.doFilter(req, res);
        } else {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Truy cập bị từ chối");
        }
    }
}
