
package com.smarttoolroom.model;

public class Worker {

    private int worker_id;
    private Integer user_id;
    private String name;
    private String mobile;
    private String email;
    private String skill;

    // Used when creating a worker account
    private String username;
    private String password;

    public Worker() {
    }

    public Worker(int worker_id, Integer user_id, String name,
                  String mobile, String email, String skill) {
        this.worker_id = worker_id;
        this.user_id = user_id;
        this.name = name;
        this.mobile = mobile;
        this.email = email;
        this.skill = skill;
    }

    public int getWorker_id() {
        return worker_id;
    }

    public void setWorker_id(int worker_id) {
        this.worker_id = worker_id;
    }

    public Integer getUser_id() {
        return user_id;
    }

    public void setUser_id(Integer user_id) {
        this.user_id = user_id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getMobile() {
        return mobile;
    }

    public void setMobile(String mobile) {
        this.mobile = mobile;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getSkill() {
        return skill;
    }

    public void setSkill(String skill) {
        this.skill = skill;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
