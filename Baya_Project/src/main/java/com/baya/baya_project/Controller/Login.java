package com.baya.baya_project.Controller;

import com.baya.baya_project.Dao.PermissionDao;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Model.HashPasswords;
import com.baya.baya_project.Model.User;
import com.baya.baya_project.Model.UserPrincipal;
import com.baya.baya_project.service.LogService;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.Duration;
import java.time.LocalDateTime;
import java.util.Set;

@WebServlet(name = "helloServlet", value = "/login")
public class Login extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public Login() {
        super();
    }

    public void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession();
        LogService log = new LogService();
        if (session.getAttribute("user") != null) {
            response.sendRedirect("profile");
            return;
        }
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        if (email == null || password == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        UserDAO userDAO = new UserDAO();
        String url = null;
        String message = null;

        User user = userDAO.findUserByEmail(email);
        System.out.println("user: " + user);

        if (user != null  && user.getStatusID() != 4) {

            HashPasswords hashPasswords = new HashPasswords();
            int failPassword = userDAO.failPassword(email);
            LocalDateTime lockUntil = userDAO.lockUntil(email);
            String hash = user.getPassword();
            System.out.println(hash);
            if (userDAO.checkStatus(email) == 2) {
                message = "Tài khoản này hiện đang bị khóa, hãy nhập tài khoản khác";
                url = "login.jsp";
                log.warning(user.getUserID(), "Đăng nhập", "Tài khoản bị khóa", "Vẫn đăng nhập lại khi tài khoản bị khóa");
            }
            else if (userDAO.checkStatus(email) == 3) {
                message = "Tài khoản đang chờ kích hoạt, vui lòng kiểm tra Email";
                url = "login.jsp";
                log.warning(user.getUserID(), "Đăng nhập", "Tài khoản chờ kích hoạt ", "Vẫn đăng nhập lại khi tài khoản đang chờ kích hoạt");

            }else if (lockUntil != null && lockUntil.isAfter(LocalDateTime.now())) {
                long minutesDifference = Duration.between(LocalDateTime.now(), lockUntil).toMinutes();
                message = "Vui lòng thử lại sau " + minutesDifference + " phút";
            }
            else if (hashPasswords.checkPassword(password, hash)) {

                userDAO.updateFailPassword(email, 0);
                if (user.getAccountType() == 0) {
                    session.setAttribute("user", user);
                    response.sendRedirect("/");
                    log.infor(user.getUserID(), "Đăng nhập", "Chưa đăng nhập", "Đăng nhập thành công với tài khoản User");
                    return;
                } else {
                    PermissionDao permissionDao = new PermissionDao();
                    Set<String> permissions = permissionDao.getPermissionsByUserId(user.getUserID());
                    UserPrincipal userPrincipal = new UserPrincipal();
                    userPrincipal.setUser(user);
                    userPrincipal.setPermissions(permissions);
                    session.setAttribute("user", userPrincipal);
                    log.infor(user.getUserID(), "Đăng nhập", "Chưa đăng nhập", "Đăng nhập thành công với tài khoản Người Quản Trị");
                    response.sendRedirect("/admin/dashboard/view");
                    return;
                }
            } else {
                if (failPassword < 2) {
                    message = "Sai mật khẩu";
                } else if (failPassword == 2) {
                    message = "Mật khẩu nhập sai quá 5 lần thì sẽ bị khóa trong 15 phút";
                } else if (failPassword == 3) {
                    message = "Tài khoản chỉ còn 1 lần nhập sai nữa";
                } else if (failPassword == 4) {
                    message = "Bạn đã bị khóa tài khoản trong 15 phút";
                    log.warning(user.getUserID(), "Đăng nhập", "Thực hiện đăng nhập", "Bị khóa tài khoản trong 15 phút");

                    int updatFailPassword = userDAO.updateLockUntil(LocalDateTime.now().plusMinutes(15), email);
                }
                userDAO.updateFailPassword(email, failPassword + 1);
            }
            url = "login.jsp";
        } else {
            message = "Không tìm thấy người dùng";
            url = "login.jsp";
        }
        request.setAttribute("message", message);
        RequestDispatcher rd = request.getRequestDispatcher(url);
        rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}