<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.Request, com.approval.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Request - Approval System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 35px rgba(0, 0, 0, 0.2);
            padding: 40px;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .header h1 {
            font-size: 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .back-btn {
            padding: 10px 20px;
            background: #f0f0f0;
            color: #666;
            text-decoration: none;
            border-radius: 10px;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .back-btn:hover {
            background: #e0e0e0;
        }
        
        .detail-section {
            background: #f8fafc;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
        }
        
        .detail-section h2 {
            color: #333;
            font-size: 18px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .detail-section h2 i {
            color: #667eea;
        }
        
        .detail-row {
            display: flex;
            margin-bottom: 15px;
            padding: 10px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .detail-row:last-child {
            border-bottom: none;
        }
        
        .label {
            width: 150px;
            font-weight: 600;
            color: #666;
        }
        
        .value {
            flex: 1;
            color: #333;
        }
        
        .status-badge {
            display: inline-block;
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-pending {
            background: #fef3c7;
            color: #d97706;
        }
        
        .status-pendinghod {
            background: #fef3c7;
            color: #d97706;
        }
        
        .status-pendingvp {
            background: #fef3c7;
            color: #d97706;
        }
        
        .status-pendingprincipal {
            background: #fef3c7;
            color: #d97706;
        }
        
        .status-approved {
            background: #d1fae5;
            color: #059669;
        }
        
        .status-rejected {
            background: #fee2e2;
            color: #dc2626;
        }
        
        .priority-normal {
            color: #666;
        }
        
        .priority-urgent {
            color: #f59e0b;
            font-weight: 600;
        }
        
        .priority-emergency {
            color: #ef4444;
            font-weight: 600;
            animation: pulse 2s infinite;
        }
        
        @keyframes pulse {
            0% { opacity: 1; }
            50% { opacity: 0.5; }
            100% { opacity: 1; }
        }
        
        .approval-timeline {
            margin-top: 30px;
        }
        
        .timeline-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px;
            background: white;
            border-radius: 10px;
            margin-bottom: 10px;
        }
        
        .timeline-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 18px;
        }
        
        .timeline-icon.approved {
            background: #d1fae5;
            color: #059669;
        }
        
        .timeline-icon.pending {
            background: #fef3c7;
            color: #d97706;
        }
        
        .timeline-icon.rejected {
            background: #fee2e2;
            color: #dc2626;
        }
        
        .timeline-content {
            flex: 1;
        }
        
        .timeline-content h4 {
            color: #333;
            margin-bottom: 5px;
        }
        
        .timeline-content p {
            color: #666;
            font-size: 14px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            margin-top: 20px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        
        .error-message {
            text-align: center;
            padding: 60px;
            color: #666;
        }
        
        .error-message i {
            font-size: 60px;
            color: #ef4444;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            Request req = (Request) request.getAttribute("request");
            User user = (User) session.getAttribute("user");
            
            if (req == null || user == null) {
                response.sendRedirect("dashboard.jsp");
                return;
            }
        %>
        
        <div class="glass-card">
            <div class="header">
                <h1><i class="fas fa-file-alt"></i> Request Details</h1>
                <a href="javascript:history.back()" class="back-btn">
                    <i class="fas fa-arrow-left"></i> Back
                </a>
            </div>
            
            <!-- Basic Information -->
            <div class="detail-section">
                <h2><i class="fas fa-info-circle"></i> Basic Information</h2>
                <div class="detail-row">
                    <div class="label">Request ID:</div>
                    <div class="value"><strong>#<%= req.getRequestId() %></strong></div>
                </div>
                <div class="detail-row">
                    <div class="label">Title:</div>
                    <div class="value"><%= req.getTitle() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Type:</div>
                    <div class="value"><%= req.getRequestType() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Description:</div>
                    <div class="value"><%= req.getDescription() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Priority:</div>
                    <div class="value">
                        <% if ("Emergency".equals(req.getPriority())) { %>
                            <span class="priority-emergency"><i class="fas fa-exclamation-triangle"></i> Emergency</span>
                        <% } else if ("Urgent".equals(req.getPriority())) { %>
                            <span class="priority-urgent"><i class="fas fa-exclamation"></i> Urgent</span>
                        <% } else { %>
                            <span class="priority-normal">Normal</span>
                        <% } %>
                    </div>
                </div>
                <div class="detail-row">
                    <div class="label">Status:</div>
                    <div class="value">
                        <span class="status-badge status-<%= req.getStatus().toLowerCase().replace(" ", "") %>">
                            <%= req.getStatus() %>
                        </span>
                    </div>
                </div>
            </div>
            
            <!-- Submitter Information -->
            <div class="detail-section">
                <h2><i class="fas fa-user"></i> Submitter Information</h2>
                <div class="detail-row">
                    <div class="label">Name:</div>
                    <div class="value"><%= req.getSubmittedByName() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Role:</div>
                    <div class="value"><%= req.getSubmittedByRole() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Department:</div>
                    <div class="value"><%= req.getSubmittedByDepartment() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Submitted Date:</div>
                    <div class="value"><%= req.getSubmittedAt() %></div>
                </div>
            </div>
			
			<% if (req.getAttachmentPath() != null && !req.getAttachmentPath().isEmpty()) { %>
            <div class="detail-section">
                <h2><i class="fas fa-paperclip"></i> Attachment</h2>
                <div class="detail-row">
                    <div class="label">Supporting Document:</div>
                    <div class="value">
                        <a href="${pageContext.request.contextPath}/download?file=<%= req.getAttachmentPath() %>" 
                           class="btn btn-primary btn-sm" 
                           target="_blank"
                           style="display: inline-block; padding: 8px 16px; background: #667eea; color: white; text-decoration: none; border-radius: 5px; font-size: 14px;">
                            <i class="fas fa-download"></i> View Attachment
                        </a>
                        <span style="margin-left: 10px; color: #666; font-size: 13px;">
                            (Click to view/download)
                        </span>
                    </div>
                </div>
            </div>
            <% } %>

            <!-- Request Specific Details -->
            <% if ("Leave".equals(req.getRequestType())) { %>
            <div class="detail-section">
                <h2><i class="fas fa-calendar-alt"></i> Leave Details</h2>
                <div class="detail-row">
                    <div class="label">From Date:</div>
                    <div class="value"><%= req.getFromDate() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">To Date:</div>
                    <div class="value"><%= req.getToDate() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Duration:</div>
                    <div class="value"><%= req.getDurationDays() %> days</div>
                </div>
            </div>
            <% } %>
            
            <% if ("Equipment".equals(req.getRequestType()) || "Budget".equals(req.getRequestType())) { %>
            <div class="detail-section">
                <h2><i class="fas fa-rupee-sign"></i> Financial Details</h2>
                <div class="detail-row">
                    <div class="label">Estimated Amount:</div>
                    <div class="value">₹<%= req.getEstimatedAmount() %></div>
                </div>
                <% if (req.getQuantity() != null) { %>
                <div class="detail-row">
                    <div class="label">Quantity:</div>
                    <div class="value"><%= req.getQuantity() %></div>
                </div>
                <% } %>
            </div>
            <% } %>
            
            <% if ("Travel".equals(req.getRequestType())) { %>
            <div class="detail-section">
                <h2><i class="fas fa-plane"></i> Travel Details</h2>
                <div class="detail-row">
                    <div class="label">Destination:</div>
                    <div class="value"><%= req.getDestination() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Travel Mode:</div>
                    <div class="value"><%= req.getTravelMode() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">From Date:</div>
                    <div class="value"><%= req.getFromDate() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">To Date:</div>
                    <div class="value"><%= req.getToDate() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Estimated Amount:</div>
                    <div class="value">₹<%= req.getEstimatedAmount() %></div>
                </div>
            </div>
            <% } %>
            
            <!-- Rejection Reason (if rejected) -->
            <% if (req.getRejectionReason() != null && !req.getRejectionReason().isEmpty()) { %>
            <div class="detail-section" style="background: #fee2e2;">
                <h2><i class="fas fa-times-circle" style="color: #dc2626;"></i> Rejection Details</h2>
                <div class="detail-row">
                    <div class="label">Reason:</div>
                    <div class="value" style="color: #dc2626;"><%= req.getRejectionReason() %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Rejected By:</div>
                    <div class="value"><%= req.getRejectedByName() != null ? req.getRejectedByName() : "Unknown" %></div>
                </div>
                <div class="detail-row">
                    <div class="label">Rejected At:</div>
                    <div class="value"><%= req.getRejectedAt() %></div>
                </div>
            </div>
            <% } %>
            
            <!-- Approval Timeline -->
            <div class="detail-section">
                <h2><i class="fas fa-history"></i> Approval Timeline</h2>
                
                <!-- HOD Approval - Only show for Teacher-submitted requests -->
                <% if ("Teacher".equals(req.getSubmittedByRole())) { %>
                <div class="timeline-item">
                    <div class="timeline-icon <%= req.getApprovedByHod() != null ? "approved" : (req.getRejectedBy() != null && "HOD".equals(req.getCurrentLevel()) ? "rejected" : (req.getStatus() != null && req.getStatus().contains("HOD") ? "pending" : "")) %>">
                        <i class="fas <%= req.getApprovedByHod() != null ? "fa-check" : (req.getRejectedBy() != null && "HOD".equals(req.getCurrentLevel()) ? "fa-times" : "fa-clock") %>"></i>
                    </div>
                    <div class="timeline-content">
                        <h4>HOD Approval</h4>
                        <% if (req.getApprovedByHod() != null) { %>
                            <p>✅ Approved on <%= req.getApprovedAtHod() %></p>
                        <% } else if (req.getRejectedBy() != null && "HOD".equals(req.getCurrentLevel())) { %>
                            <p>❌ Rejected by <%= req.getRejectedByName() != null ? req.getRejectedByName() : "HOD" %> on <%= req.getRejectedAt() %></p>
                            <p style="color: #dc2626;">Reason: <%= req.getRejectionReason() %></p>
                        <% } else if (req.getStatus() != null && req.getStatus().contains("HOD")) { %>
                            <p>⏳ Pending HOD approval</p>
                        <% } else { %>
                            <p>Not applicable (Bypassed for HOD/VP requests)</p>
                        <% } %>
                    </div>
                </div>
                <% } %>
                
                <!-- VP Approval - Only show for Teacher and HOD-submitted requests (not VP) -->
                <% if (!"Vice Principal".equals(req.getSubmittedByRole())) { %>
                <div class="timeline-item">
                    <div class="timeline-icon <%= req.getApprovedByVp() != null ? "approved" : (req.getRejectedBy() != null && "VP".equals(req.getCurrentLevel()) ? "rejected" : (req.getStatus() != null && req.getStatus().contains("VP") ? "pending" : "")) %>">
                        <i class="fas <%= req.getApprovedByVp() != null ? "fa-check" : (req.getRejectedBy() != null && "VP".equals(req.getCurrentLevel()) ? "fa-times" : "fa-clock") %>"></i>
                    </div>
                    <div class="timeline-content">
                        <h4>Vice Principal Approval</h4>
                        <% if (req.getApprovedByVp() != null) { %>
                            <p>✅ Approved on <%= req.getApprovedAtVp() %></p>
                        <% } else if (req.getRejectedBy() != null && "VP".equals(req.getCurrentLevel())) { %>
                            <p>❌ Rejected by <%= req.getRejectedByName() != null ? req.getRejectedByName() : "VP" %> on <%= req.getRejectedAt() %></p>
                            <p style="color: #dc2626;">Reason: <%= req.getRejectionReason() %></p>
                        <% } else if (req.getStatus() != null && req.getStatus().contains("VP")) { %>
                            <p>⏳ Pending VP approval</p>
                        <% } else { %>
                            <p>Not applicable (Bypassed for VP requests)</p>
                        <% } %>
                    </div>
                </div>
                <% } %>
                
                <!-- Principal Approval - Always show -->
                <div class="timeline-item">
                    <div class="timeline-icon <%= req.getApprovedByPrincipal() != null ? "approved" : (req.getRejectedBy() != null && "Principal".equals(req.getCurrentLevel()) ? "rejected" : (req.getStatus() != null && req.getStatus().contains("Principal") ? "pending" : "")) %>">
                        <i class="fas <%= req.getApprovedByPrincipal() != null ? "fa-check" : (req.getRejectedBy() != null && "Principal".equals(req.getCurrentLevel()) ? "fa-times" : "fa-clock") %>"></i>
                    </div>
                    <div class="timeline-content">
                        <h4>Principal Approval</h4>
                        <% if (req.getApprovedByPrincipal() != null) { %>
                            <p>✅ Approved on <%= req.getApprovedAtPrincipal() %></p>
                        <% } else if (req.getRejectedBy() != null && "Principal".equals(req.getCurrentLevel())) { %>
                            <p>❌ Rejected by <%= req.getRejectedByName() != null ? req.getRejectedByName() : "Principal" %> on <%= req.getRejectedAt() %></p>
                            <p style="color: #dc2626;">Reason: <%= req.getRejectionReason() %></p>
                        <% } else if (req.getStatus() != null && req.getStatus().contains("Principal")) { %>
                            <p>⏳ Pending Principal approval</p>
                        <% } else { %>
                            <p>Not yet reached this stage</p>
                        <% } %>
                    </div>
                </div>
            </div>
            
            <div style="text-align: center;">
                <a href="javascript:history.back()" class="btn btn-primary">
                    <i class="fas fa-arrow-left"></i> Go Back
                </a>
            </div>
        </div>
    </div>
</body>
</html>