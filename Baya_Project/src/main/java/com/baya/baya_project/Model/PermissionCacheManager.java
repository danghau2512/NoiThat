package com.baya.baya_project.Model;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;
import java.util.concurrent.ConcurrentSkipListSet;

public class PermissionCacheManager {

    private static final ConcurrentMap<Integer, Set<String>> userPermissionsMap = new ConcurrentHashMap<>();

    private static final Set<Integer> invalidatedUsers = new ConcurrentSkipListSet<>();

    public static void setPermissionsForUser(int userId, Set<String> permissions) {
        userPermissionsMap.put(userId, permissions);
    }

    public static Set<String> getPermissionsForUser(int userId) {
        return userPermissionsMap.getOrDefault(userId, Set.of());
    }

    public static void invalidateUser(int userId) {
        invalidatedUsers.add(userId);
        userPermissionsMap.remove(userId);
    }

    public static boolean isUserInvalidated(int userId) {
        return invalidatedUsers.contains(userId);
    }

    public static void validateUser(int userId) {
        invalidatedUsers.remove(userId);
    }
}
