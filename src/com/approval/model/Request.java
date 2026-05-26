package com.approval.model;

import java.math.BigDecimal;
import java.sql.Timestamp;
import java.time.LocalDate;

public class Request {
    private int requestId;
    
    // Basic Information
    private String requestType; // Leave, Equipment, Travel, Budget, Other
    private String title;
    private String description;
    
    // Who submitted
    private int submittedBy;
    private String submittedByName;
    private String submittedByRole;
    private String submittedByDepartment;
    private Timestamp submittedAt;
    
    // Date fields (for leave)
    private LocalDate fromDate;
    private LocalDate toDate;
    private Integer durationDays;
    
    // Financial fields
    private BigDecimal estimatedAmount;
    private Integer quantity;
    
    // Travel fields
    private String destination;
    private String travelMode;
    
    // Status tracking
    private String currentLevel; // HOD, VP, Principal
    private String status; // Pending HOD, Pending VP, Pending Principal, Approved, Rejected, Escalated
    
    // Which HOD should approve
    private String hodDepartment;
    
    // Priority
    private String priority; // Normal, Urgent, Emergency
    
    // Attachment
    private String attachmentPath;
    
    // Approval tracking
    private Integer approvedByHod;
    private Integer approvedByVp;
    private Integer approvedByPrincipal;
    private Timestamp approvedAtHod;
    private Timestamp approvedAtVp;
    private Timestamp approvedAtPrincipal;
    
    // Rejection
    private String rejectionReason;
    private Integer rejectedBy;
    private Timestamp rejectedAt;
	
	private String rejectedByName;

   // Add getter and setter
   public String getRejectedByName() { return rejectedByName; }
   public void setRejectedByName(String rejectedByName) { this.rejectedByName = rejectedByName; }
    
    // Escalation tracking
    private boolean hodReminderSent;
    private boolean vpReminderSent;
    private boolean principalReminderSent;
    private Timestamp escalatedToVpAt;
    private Timestamp escalatedToPrincipalAt;
    private int escalationCount;
    
    // Admin reminders
    private boolean adminReminderSent;
    private int adminReminderCount;
    private Timestamp lastReminderSentAt;
    
    private Timestamp lastUpdated;
    
    // Constructors
    public Request() {}
    
    public Request(String requestType, String title, String description, 
                   int submittedBy, String submittedByName, String submittedByRole, 
                   String submittedByDepartment, String hodDepartment) {
        this.requestType = requestType;
        this.title = title;
        this.description = description;
        this.submittedBy = submittedBy;
        this.submittedByName = submittedByName;
        this.submittedByRole = submittedByRole;
        this.submittedByDepartment = submittedByDepartment;
        this.hodDepartment = hodDepartment;
        this.priority = "Normal";
        this.escalationCount = 0;
        this.adminReminderCount = 0;
    }
    
    // Getters and Setters for all fields
    public int getRequestId() { return requestId; }
    public void setRequestId(int requestId) { this.requestId = requestId; }
    
    public String getRequestType() { return requestType; }
    public void setRequestType(String requestType) { this.requestType = requestType; }
    
    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }
    
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    
    public int getSubmittedBy() { return submittedBy; }
    public void setSubmittedBy(int submittedBy) { this.submittedBy = submittedBy; }
    
    public String getSubmittedByName() { return submittedByName; }
    public void setSubmittedByName(String submittedByName) { this.submittedByName = submittedByName; }
    
    public String getSubmittedByRole() { return submittedByRole; }
    public void setSubmittedByRole(String submittedByRole) { this.submittedByRole = submittedByRole; }
    
    public String getSubmittedByDepartment() { return submittedByDepartment; }
    public void setSubmittedByDepartment(String submittedByDepartment) { this.submittedByDepartment = submittedByDepartment; }
    
    public Timestamp getSubmittedAt() { return submittedAt; }
    public void setSubmittedAt(Timestamp submittedAt) { this.submittedAt = submittedAt; }
    
    public LocalDate getFromDate() { return fromDate; }
    public void setFromDate(LocalDate fromDate) { this.fromDate = fromDate; }
    
    public LocalDate getToDate() { return toDate; }
    public void setToDate(LocalDate toDate) { this.toDate = toDate; }
    
    public Integer getDurationDays() { return durationDays; }
    public void setDurationDays(Integer durationDays) { this.durationDays = durationDays; }
    
    public BigDecimal getEstimatedAmount() { return estimatedAmount; }
    public void setEstimatedAmount(BigDecimal estimatedAmount) { this.estimatedAmount = estimatedAmount; }
    
    public Integer getQuantity() { return quantity; }
    public void setQuantity(Integer quantity) { this.quantity = quantity; }
    
    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }
    
    public String getTravelMode() { return travelMode; }
    public void setTravelMode(String travelMode) { this.travelMode = travelMode; }
    
    public String getCurrentLevel() { return currentLevel; }
    public void setCurrentLevel(String currentLevel) { this.currentLevel = currentLevel; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public String getHodDepartment() { return hodDepartment; }
    public void setHodDepartment(String hodDepartment) { this.hodDepartment = hodDepartment; }
    
    public String getPriority() { return priority; }
    public void setPriority(String priority) { this.priority = priority; }
    
    public String getAttachmentPath() { return attachmentPath; }
    public void setAttachmentPath(String attachmentPath) { this.attachmentPath = attachmentPath; }
    
    public Integer getApprovedByHod() { return approvedByHod; }
    public void setApprovedByHod(Integer approvedByHod) { this.approvedByHod = approvedByHod; }
    
    public Integer getApprovedByVp() { return approvedByVp; }
    public void setApprovedByVp(Integer approvedByVp) { this.approvedByVp = approvedByVp; }
    
    public Integer getApprovedByPrincipal() { return approvedByPrincipal; }
    public void setApprovedByPrincipal(Integer approvedByPrincipal) { this.approvedByPrincipal = approvedByPrincipal; }
    
    public Timestamp getApprovedAtHod() { return approvedAtHod; }
    public void setApprovedAtHod(Timestamp approvedAtHod) { this.approvedAtHod = approvedAtHod; }
    
    public Timestamp getApprovedAtVp() { return approvedAtVp; }
    public void setApprovedAtVp(Timestamp approvedAtVp) { this.approvedAtVp = approvedAtVp; }
    
    public Timestamp getApprovedAtPrincipal() { return approvedAtPrincipal; }
    public void setApprovedAtPrincipal(Timestamp approvedAtPrincipal) { this.approvedAtPrincipal = approvedAtPrincipal; }
    
    public String getRejectionReason() { return rejectionReason; }
    public void setRejectionReason(String rejectionReason) { this.rejectionReason = rejectionReason; }
    
    public Integer getRejectedBy() { return rejectedBy; }
    public void setRejectedBy(Integer rejectedBy) { this.rejectedBy = rejectedBy; }
    
    public Timestamp getRejectedAt() { return rejectedAt; }
    public void setRejectedAt(Timestamp rejectedAt) { this.rejectedAt = rejectedAt; }
    
    public boolean isHodReminderSent() { return hodReminderSent; }
    public void setHodReminderSent(boolean hodReminderSent) { this.hodReminderSent = hodReminderSent; }
    
    public boolean isVpReminderSent() { return vpReminderSent; }
    public void setVpReminderSent(boolean vpReminderSent) { this.vpReminderSent = vpReminderSent; }
    
    public boolean isPrincipalReminderSent() { return principalReminderSent; }
    public void setPrincipalReminderSent(boolean principalReminderSent) { this.principalReminderSent = principalReminderSent; }
    
    public Timestamp getEscalatedToVpAt() { return escalatedToVpAt; }
    public void setEscalatedToVpAt(Timestamp escalatedToVpAt) { this.escalatedToVpAt = escalatedToVpAt; }
    
    public Timestamp getEscalatedToPrincipalAt() { return escalatedToPrincipalAt; }
    public void setEscalatedToPrincipalAt(Timestamp escalatedToPrincipalAt) { this.escalatedToPrincipalAt = escalatedToPrincipalAt; }
    
    public int getEscalationCount() { return escalationCount; }
    public void setEscalationCount(int escalationCount) { this.escalationCount = escalationCount; }
    
    public boolean isAdminReminderSent() { return adminReminderSent; }
    public void setAdminReminderSent(boolean adminReminderSent) { this.adminReminderSent = adminReminderSent; }
    
    public int getAdminReminderCount() { return adminReminderCount; }
    public void setAdminReminderCount(int adminReminderCount) { this.adminReminderCount = adminReminderCount; }
    
    public Timestamp getLastReminderSentAt() { return lastReminderSentAt; }
    public void setLastReminderSentAt(Timestamp lastReminderSentAt) { this.lastReminderSentAt = lastReminderSentAt; }
    
    public Timestamp getLastUpdated() { return lastUpdated; }
    public void setLastUpdated(Timestamp lastUpdated) { this.lastUpdated = lastUpdated; }
    
    // Helper methods
    public boolean isLeaveRequest() { return "Leave".equals(requestType); }
    public boolean isEquipmentRequest() { return "Equipment".equals(requestType); }
    public boolean isTravelRequest() { return "Travel".equals(requestType); }
    public boolean isBudgetRequest() { return "Budget".equals(requestType); }
    
    public boolean isPending() { 
        return status != null && status.startsWith("Pending"); 
    }
    
    public boolean isApproved() { 
        return "Approved".equals(status); 
    }
    
    public boolean isRejected() { 
        return "Rejected".equals(status); 
    }
    
    public boolean isEscalated() { 
        return "Escalated".equals(status); 
    }
    
    public String getStatusBadgeClass() {
        if (isApproved()) return "status-approved";
        if (isRejected()) return "status-rejected";
        if (isEscalated()) return "status-escalated";
        if ("Urgent".equals(priority)) return "status-urgent";
        return "status-pending";
    }
    
    @Override
    public String toString() {
        return "Request{" +
                "requestId=" + requestId +
                ", title='" + title + '\'' +
                ", submittedBy='" + submittedByName + '\'' +
                ", department='" + submittedByDepartment + '\'' +
                ", status='" + status + '\'' +
                '}';
    }
}