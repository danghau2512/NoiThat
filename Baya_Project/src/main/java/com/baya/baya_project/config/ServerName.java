package com.baya.baya_project.config;

public class ServerName {
    private String serverName = "http://localhost:8080/";
    public ServerName() {
    }

    public String getServerName() {
        return serverName;
    }

    public void setServerName(String serverName) {
        this.serverName = serverName;
    }

    @Override
    public String toString() {
        return "ServerName{" +
                "serverName='" + serverName + '\'' +
                '}';
    }
}
