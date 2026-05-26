package com.approval.model;

public class User {
    private int userId;
    private String email;
    private String password;
    private String fullName;
    private String department;
    private String role;
    private boolean isActive;
    
    // Constructors
    public User() {}
    
    public User(int userId, String email, String fullName, String department, String role) {
        this.userId = userId;
        this.email = email;
        this.fullName = fullName;
        this.department = department;
        this.role = role;
        this.isActive = true;
    }
    
    // Getters and Setters
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }
    
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    
    public String getFullName() { return fullName; }
    public void setFullName(String fullName) { this.fullName = fullName; }
    
    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }
    
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    // Helper methods
    public boolean isTeacher() { return "Teacher".equals(this.role); }
    public boolean isHOD() { return "HOD".equals(this.role); }
    public boolean isVP() { return "Vice Principal".equals(this.role); }
    public boolean isPrincipal() { return "Principal".equals(this.role); }
    public boolean isAdmin() { return "Admin".equals(this.role); }
    
    @Override
    public String toString() {
        return "User{" +
                "userId=" + userId +
                ", fullName='" + fullName + '\'' +
                ", department='" + department + '\'' +
                ", role='" + role + '\'' +
                '}';
    }
}