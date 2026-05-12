package com.wedding.plan.model;

public class User {

    private String email;
    private String password;

    // Constructor:
    public User(String email, String password) {
        this.email = email;
        this.password = password;
    }

    // Getter methods:
    public String getEmail() {
        return email;
    }

    public String getPassword() {
        return password;
    }

    // Setter methods:
    public void setEmail(String email) {
        this.email = email;
    }

}
