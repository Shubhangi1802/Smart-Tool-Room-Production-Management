package com.smarttoolroom.model;

public class Customer {

    private int customer_id;
    private String name;
    private String mobile;
    private String email;

    // Database मध्ये user_id NULL असू शकतो,
    // म्हणून int ऐवजी Integer वापरले आहे.
    private Integer user_id;


    // Constructor
    public Customer() {
    }


    // Getters and Setters

    public int getCustomer_id() {
        return customer_id;
    }

    public void setCustomer_id(int customer_id) {
        this.customer_id = customer_id;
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


    public Integer getUser_id() {
        return user_id;
    }

    public void setUser_id(Integer user_id) {
        this.user_id = user_id;
    }
}