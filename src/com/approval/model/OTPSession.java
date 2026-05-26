package com.approval.model;

import java.sql.Timestamp;

public class OTPSession {
    private int sessionId;
    private int userId;
    private String otpCode;
    private Timestamp sessionStart;
    private boolean isActive;
    private Timestamp expiresAt;
    
    // Constructors
    public OTPSession() {}
    
    public OTPSession(int userId, String otpCode, Timestamp expiresAt) {
        this.userId = userId;
        this.otpCode = otpCode;
        this.expiresAt = expiresAt;
        this.isActive = true;
    }
    
    // Getters and Setters
    public int getSessionId() { return sessionId; }
    public void setSessionId(int sessionId) { this.sessionId = sessionId; }
    
    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }
    
    public String getOtpCode() { return otpCode; }
    public void setOtpCode(String otpCode) { this.otpCode = otpCode; }
    
    public Timestamp getSessionStart() { return sessionStart; }
    public void setSessionStart(Timestamp sessionStart) { this.sessionStart = sessionStart; }
    
    public boolean isActive() { return isActive; }
    public void setActive(boolean active) { isActive = active; }
    
    public Timestamp getExpiresAt() { return expiresAt; }
    public void setExpiresAt(Timestamp expiresAt) { this.expiresAt = expiresAt; }
    
    public boolean isExpired() {
        return expiresAt != null && expiresAt.before(new Timestamp(System.currentTimeMillis()));
    }
}