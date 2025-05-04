package com.baya.baya_project.service;

import com.baya.baya_project.Dao.RolePermissionDao;
import com.baya.baya_project.Dao.mapper.PermissionsDao;

import java.util.HashMap;
import java.util.List;

public class RolePermissionService {
    RolePermissionDao dao = new RolePermissionDao();

    public RolePermissionService() {
        dao = new RolePermissionDao();
    }
    public int insertRolePermission(HashMap<Integer, List<Integer>> map) {
        int result = 0;
        for (Integer key : map.keySet()) {
            List<Integer> list = map.get(key);
            for (Integer value : list) {
                result+= dao.insert(key, value);

            }
        }
        return result;
    }

    public static void main(String[] args) {

        RolePermissionService service = new RolePermissionService();

    }


}
