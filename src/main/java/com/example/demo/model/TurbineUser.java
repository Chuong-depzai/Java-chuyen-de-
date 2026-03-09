package com.example.demo.model;

import jakarta.persistence.Id;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;

@Entity
@Table(name = "turbine_user")
public class TurbineUser {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "user_id")
    private Integer userId;
    
    @Column(name = "login_name")
    private String loginName;
    
    @Column(name = "password_value")
    private String passwordValue;
    
    @Column(name = "first_name")
    private String firstName;
    
    @Column(name = "last_name")
    private String lastName;
    
    @Column(name = "email")
    private String email;
    
    @Column(name = "position_id")
    private Integer positionId;
    
    @Column(name = "company_id")
    private Integer companyId;
    
    public Integer getUserId() { return userId; }
    public String getLoginName() { return loginName; }
    public String getPasswordValue() { return passwordValue; }
    public String getFirstName() { return firstName; }
    public String getLastName() { return lastName; }
    public String getEmail() { return email; }
    public Integer getPositionId() { return positionId; }
    public Integer getCompanyId() { return companyId; }
    
    public void setUserId(Integer userId) { this.userId = userId; }
    public void setLoginName(String loginName) { this.loginName = loginName; }
    public void setPasswordValue(String passwordValue) { this.passwordValue = passwordValue; }
    public void setFirstName(String firstName) { this.firstName = firstName; }
    public void setLastName(String lastName) { this.lastName = lastName; }
    public void setEmail(String email) { this.email = email; }
    public void setPositionId(Integer positionId) { this.positionId = positionId; }
    public void setCompanyId(Integer companyId) { this.companyId = companyId; }
}