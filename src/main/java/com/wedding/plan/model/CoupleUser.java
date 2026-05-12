package com.wedding.plan.model;

    // Inheritance:
    public class CoupleUser extends User {
        private double budget;

        public CoupleUser(String email, String password, double budget) {
            super(email, password);
            this.budget = budget;
        }

        public double getBudget() {
            return budget;
        }
}
