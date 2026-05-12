package com.wedding.plan.model;

public class VendorUser extends User {
    private String businessName;
    private String category; // Photographer, Caterer, etc.

    public VendorUser(String email, String password, String businessName, String category) {
        super(email, password);
        this.businessName = businessName;
        this.category = category;
    }

    public String getBusinessName() {
        return businessName;
    }
}
