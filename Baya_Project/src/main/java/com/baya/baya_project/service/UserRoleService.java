package com.baya.baya_project.service;

import com.baya.baya_project.Dao.JDBIConnector;
import com.baya.baya_project.Dao.RoleDao;
import com.baya.baya_project.Dao.UserDAO;
import com.baya.baya_project.Dao.UserRoleDao;
import org.jdbi.v3.core.Jdbi;

import java.util.ArrayList;
import java.util.List;

public class UserRoleService {
   UserDAO userDAO = new UserDAO();
   UserRoleDao userRoleDAO = new UserRoleDao();
   public UserRoleService(){

   }
   public List<Integer> checkExist(int userID, List<Integer> roles) {
       List<Integer> result = new ArrayList<Integer>();
       List<Integer> listRole = userDAO.listRoleByUserId(userID);
       for (Integer role : roles) {
           if (listRole.contains(role)) {
               result.add(role);
           }
       }
       return result;
   }

   public List<String> getRoleName(List<Integer> roles) {
       RoleDao roleDAO = new RoleDao();
        List<String> result = new ArrayList<>();
        for (Integer role : roles) {

            result.add(roleDAO.getRoleNameById(role));
        }
        return result;
   }
    public int insert(int userID, List<Integer> roles){
       int result =0;
        for (Integer role : roles) {
            int insert = userRoleDAO.insert(userID, role);
            if (insert == 0) {
                return -1;
            }
            result += insert;
        }
        return result;

    }
    public
}
