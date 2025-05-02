package com.baya.baya_project.Dao;

import com.baya.baya_project.Model.Product;
import com.baya.baya_project.Model.Resource;
import org.jdbi.v3.core.Jdbi;

import java.util.List;

public class ResourceDao {
    public Jdbi jdbi;

    public ResourceDao() {
        jdbi = JDBIConnector.getJdbi();
    }
    public List<Resource> selectAllResource() {
        return jdbi.withHandle(ha -> {
            return ha.createQuery("SELECT featureID, featureName\n" +
                    "FROM features"
            ).mapToBean(Resource.class).list();
        });
    }


    public static void main(String[] args) {
        ResourceDao dao = new ResourceDao();
        List<Resource> resources = dao.selectAllResource();
        for (Resource resource : resources) {
            System.out.println(resource);
        }

    }


}
