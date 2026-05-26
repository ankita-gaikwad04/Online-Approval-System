<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User, com.approval.dao.RequestDAO, java.util.*" %>
<%@ page import="com.approval.model.Request" %>
<!DOCTYPE html>
<html>
<head>
    <title>HOD Dashboard - Approval System</title>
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
            max-width: 1400px;
            margin: 0 auto;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 35px rgba(0, 0, 0, 0.2);
            padding: 30px;
            margin-bottom: 30px;
        }
        
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        
        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        
        .avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 24px;
            font-weight: bold;
        }
        
        .user-details h2 {
            color: #333;
            margin-bottom: 5px;
        }
        
        .user-details p {
            color: #666;
            font-size: 14px;
        }
        
        .badge {
            display: inline-block;
            padding: 4px 12px;
            background: #dbeafe;
            color: #1d4ed8;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }
        
        .badge-warning {
            background: #fef3c7;
            color: #d97706;
        }
        
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }
        
        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            border-left: 4px solid #667eea;
        }
        
        .stat-card h3 {
            font-size: 28px;
            color: #333;
            margin-bottom: 5px;
        }
        
        .stat-card p {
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
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        
        .btn-success {
            background: #10b981;
            color: white;
        }
        
        .btn-success:hover {
            background: #059669;
        }
        
        .btn-danger {
            background: #ef4444;
            color: white;
        }
        
        .btn-danger:hover {
            background: #dc2626;
        }
        
        .btn-logout {
            background: #f0f0f0;
            color: #666;
        }
        
        .btn-logout:hover {
            background: #e0e0e0;
        }
        
        .request-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 15px;
            overflow: hidden;
        }
        
        .request-table th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: 600;
            padding: 15px;
            text-align: left;
        }
        
        .request-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .request-table tr:hover {
            background: #f8fafc;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            display: inline-block;
        }
        
        .status-pending {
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
        
        .action-buttons {
            display: flex;
            gap: 10px;
        }
        
        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px;
            color: #666;
        }
        
        .empty-state i {
            font-size: 60px;
            color: #667eea;
            margin-bottom: 20px;
            opacity: 0.3;
        }
        
        .tab-container {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .tab {
            padding: 10px 20px;
            background: #f0f0f0;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .tab.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        /* Section divider */
        .section-divider {
            margin: 40px 0 20px 0;
            border-bottom: 2px solid rgba(102, 126, 234, 0.3);
            position: relative;
        }
        
        .section-divider h3 {
            position: absolute;
            top: -12px;
            left: 20px;
            background: white;
            padding: 0 15px;
            color: #667eea;
            font-size: 18px;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            User user = (User) session.getAttribute("user");
            if (user == null || !"HOD".equals(user.getRole())) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            RequestDAO requestDAO = new RequestDAO();
            List<Request> pendingRequests = requestDAO.getPendingRequestsForHOD(user.getDepartment());
            List<Request> allDepartmentRequests = requestDAO.getRequestsByDepartment(user.getDepartment());
            List<Request> myRequests = requestDAO.getRequestsBySubmitter(user.getUserId());
        %>
        
        <!-- Header -->
        <div class="glass-card">
            <div class="header">
                <div class="user-info">
                    <div class="avatar">
                        <%= user.getFullName().charAt(0) %>
                    </div>
                    <div class="user-details">
                        <h2>Welcome, <%= user.getFullName() %>! <span class="badge badge-warning">HOD</span></h2>
                        <p>
                            <i class="fas fa-envelope"></i> <%= user.getEmail() %> 
                            <span class="badge"><%= user.getDepartment() %> Department</span>
                        </p>
                    </div>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/submit-request" class="btn btn-primary">
                        <i class="fas fa-plus-circle"></i> New Request
                    </a>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-logout">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3><%= pendingRequests.size() %></h3>
                <p>Pending Approval</p>
            </div>
            <div class="stat-card" style="border-left-color: #f59e0b;">
                <h3><%= allDepartmentRequests.stream().filter(r -> r.getStatus().startsWith("Pending")).count() %></h3>
                <p>Total Pending</p>
            </div>
            <div class="stat-card" style="border-left-color: #10b981;">
                <h3><%= requestDAO.getApprovedHODRequestsCount(user.getDepartment()) %></h3>
                <p>Approved</p>
            </div>
            <div class="stat-card" style="border-left-color: #ef4444;">
                <h3><%= requestDAO.getRejectedHODRequestsCount(user.getDepartment()) %></h3>
                <p>Rejected</p>
            </div>
            <div class="stat-card" style="border-left-color: #8b5cf6;">
                <h3><%= myRequests.size() %></h3>
                <p>My Requests</p>
            </div>
        </div>
        
        <!-- Pending Requests Section -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #333;">
                <i class="fas fa-clock" style="color: #f59e0b;"></i> 
                Pending Approval (<%= pendingRequests.size() %>)
            </h2>
            
            <% if (pendingRequests.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-check-circle" style="color: #10b981;"></i>
                    <h3>All caught up!</h3>
                    <p>No pending requests in your department.</p>
                </div>
            <% } else { %>
                <table class="request-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Teacher</th>
                            <th>Title</th>
                            <th>Type</th>
                            <th>Priority</th>
                            <th>Submitted</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Request req : pendingRequests) { %>
                            <tr>
                                <td>#<%= req.getRequestId() %></td>
                                <td>
                                    <strong><%= req.getSubmittedByName() %></strong>
                                </td>
                                <td><%= req.getTitle() %></td>
                                <td><%= req.getRequestType() %></td>
                                <td>
                                    <% if ("Emergency".equals(req.getPriority())) { %>
                                        <span class="priority-emergency"><i class="fas fa-exclamation-triangle"></i> Emergency</span>
                                    <% } else if ("Urgent".equals(req.getPriority())) { %>
                                        <span class="priority-urgent"><i class="fas fa-exclamation"></i> Urgent</span>
                                    <% } else { %>
                                        <span style="color: #666;">Normal</span>
                                    <% } %>
                                </td>
                                <td><%= req.getSubmittedAt() %></td>
                                <td>
                                    <div class="action-buttons">
                                        <a href="${pageContext.request.contextPath}/approve-request?id=<%= req.getRequestId() %>" class="btn btn-success btn-sm">
                                            <i class="fas fa-check"></i> Approve
                                        </a>
                                        <a href="${pageContext.request.contextPath}/reject-request?id=<%= req.getRequestId() %>" class="btn btn-danger btn-sm">
                                            <i class="fas fa-times"></i> Reject
                                        </a>
                                        <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm">
                                            <i class="fas fa-eye"></i> View
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
        
        <!-- Section Divider for HOD's Own Requests -->
        <div class="section-divider">
            <h3>MY PERSONAL REQUESTS</h3>
        </div>
        
        <!-- My Requests - Requests submitted by HOD -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #8b5cf6;">
                <i class="fas fa-user"></i> My Submitted Requests
            </h2>
            
            <%
                long myPending = myRequests.stream().filter(r -> r.getStatus().startsWith("Pending")).count();
                long myApproved = myRequests.stream().filter(r -> "Approved".equals(r.getStatus())).count();
                long myRejected = myRequests.stream().filter(r -> "Rejected".equals(r.getStatus())).count();
            %>
            
            <!-- My Requests Stats -->
            <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 15px; margin-bottom: 20px;">
                <div style="background: #fef3c7; padding: 15px; border-radius: 10px; text-align: center;">
                    <h3 style="color: #d97706; font-size: 24px;"><%= myPending %></h3>
                    <p style="color: #666;">Pending</p>
                </div>
                <div style="background: #d1fae5; padding: 15px; border-radius: 10px; text-align: center;">
                    <h3 style="color: #059669; font-size: 24px;"><%= myApproved %></h3>
                    <p style="color: #666;">Approved</p>
                </div>
                <div style="background: #fee2e2; padding: 15px; border-radius: 10px; text-align: center;">
                    <h3 style="color: #dc2626; font-size: 24px;"><%= myRejected %></h3>
                    <p style="color: #666;">Rejected</p>
                </div>
            </div>
            
            <!-- My Requests Table -->
            <table class="request-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Status</th>
                        <th>Priority</th>
                        <th>Submitted</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% if (myRequests.isEmpty()) { %>
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 30px; color: #666;">
                                <i class="fas fa-inbox" style="font-size: 40px; margin-bottom: 10px; display: block;"></i>
                                You haven't submitted any requests yet.
                            </td>
                        </tr>
                    <% } else { %>
                        <% for (Request req : myRequests) { %>
                            <tr>
                                <td>#<%= req.getRequestId() %></td>
                                <td><%= req.getTitle() %></td>
                                <td><%= req.getRequestType() %></td>
                                <td>
                                    <span class="status-badge status-<%= req.getStatus().toLowerCase().replace(" ", "") %>">
                                        <%= req.getStatus() %>
                                    </span>
                                </td>
                                <td>
                                    <% if ("Emergency".equals(req.getPriority())) { %>
                                        <span style="color: #ef4444;">Emergency</span>
                                    <% } else if ("Urgent".equals(req.getPriority())) { %>
                                        <span style="color: #f59e0b;">Urgent</span>
                                    <% } else { %>
                                        Normal
                                    <% } %>
                                </td>
                                <td><%= req.getSubmittedAt() %></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" 
                                       class="btn btn-primary btn-sm">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    <% } %>
                </tbody>
            </table>
        </div>
        
        <!-- Approved HOD Requests -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #10b981;">
                <i class="fas fa-check-circle"></i> 
                Approved Requests (<%= requestDAO.getApprovedHODRequestsCount(user.getDepartment()) %>)
            </h2>
            
            <table class="request-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Teacher</th>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Priority</th>
                        <th>Approved Date</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<Request> approvedRequests = requestDAO.getApprovedHODRequests(user.getDepartment());
                        for (Request req : approvedRequests) { 
                    %>
                    <tr>
                        <td>#<%= req.getRequestId() %></td>
                        <td><%= req.getSubmittedByName() %></td>
                        <td><%= req.getTitle() %></td>
                        <td><%= req.getRequestType() %></td>
                        <td>
                            <% if ("Emergency".equals(req.getPriority())) { %>
                                <span style="color: #ef4444;">Emergency</span>
                            <% } else if ("Urgent".equals(req.getPriority())) { %>
                                <span style="color: #f59e0b;">Urgent</span>
                            <% } else { %>
                                Normal
                            <% } %>
                        </td>
                        <td><%= req.getApprovedAtHod() %></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <!-- Rejected HOD Requests -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #ef4444;">
                <i class="fas fa-times-circle"></i> 
                Rejected Requests (<%= requestDAO.getRejectedHODRequestsCount(user.getDepartment()) %>)
            </h2>
            
            <table class="request-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Teacher</th>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Priority</th>
                        <th>Rejected Date</th>
                        <th>Reason</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
                        List<Request> rejectedRequests = requestDAO.getRejectedHODRequests(user.getDepartment());
                        for (Request req : rejectedRequests) { 
                    %>
                    <tr>
                        <td>#<%= req.getRequestId() %></td>
                        <td><%= req.getSubmittedByName() %></td>
                        <td><%= req.getTitle() %></td>
                        <td><%= req.getRequestType() %></td>
                        <td>
                            <% if ("Emergency".equals(req.getPriority())) { %>
                                <span style="color: #ef4444;">Emergency</span>
                            <% } else if ("Urgent".equals(req.getPriority())) { %>
                                <span style="color: #f59e0b;">Urgent</span>
                            <% } else { %>
                                Normal
                            <% } %>
                        </td>
                        <td><%= req.getRejectedAt() %></td>
                        <td><%= req.getRejectionReason() %></td>
                        <td>
                            <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm">
                                <i class="fas fa-eye"></i> View
                            </a>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>  
        
        <!-- All Department Requests -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #333;">
                <i class="fas fa-history"></i> 
                All Department Requests
            </h2>
            
            <table class="request-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Teacher</th>
                        <th>Title</th>
                        <th>Status</th>
                        <th>Priority</th>
                        <th>Submitted</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Request req : allDepartmentRequests) { %>
                        <tr>
                            <td>#<%= req.getRequestId() %></td>
                            <td><%= req.getSubmittedByName() %></td>
                            <td><%= req.getTitle() %></td>
                            <td>
                                <span class="status-badge status-<%= req.getStatus().toLowerCase().replace(" ", "") %>">
                                    <%= req.getStatus() %>
                                </span>
                            </td>
                            <td>
                                <% if ("Emergency".equals(req.getPriority())) { %>
                                    <span style="color: #ef4444;">Emergency</span>
                                <% } else if ("Urgent".equals(req.getPriority())) { %>
                                    <span style="color: #f59e0b;">Urgent</span>
                                <% } else { %>
                                    Normal
                                <% } %>
                            </td>
                            <td><%= req.getSubmittedAt() %></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm">
                                    <i class="fas fa-eye"></i> View
                                </a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>