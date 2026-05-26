<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User, com.approval.dao.RequestDAO, java.util.*" %>
<%@ page import="com.approval.model.Request" %>
<!DOCTYPE html>
<html>
<head>
    <title>Principal Dashboard - Approval System</title>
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
        
        .badge-principal {
            background: #e0e7ff;
            color: #4f46e5;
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
        
        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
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
            flex-wrap: wrap;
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
        
        .filter-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        
        .filter-tab {
            padding: 10px 20px;
            background: #f0f0f0;
            border-radius: 10px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
        }
        
        .filter-tab.active {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .filter-tab:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            User user = (User) session.getAttribute("user");
            if (user == null || !"Principal".equals(user.getRole())) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            RequestDAO requestDAO = new RequestDAO();
            List<Request> pendingRequests = requestDAO.getPendingRequestsForPrincipal();
            List<Request> approvedRequests = requestDAO.getApprovedPrincipalRequests();
            List<Request> rejectedRequests = requestDAO.getRejectedPrincipalRequests();
            List<Request> allRequests = requestDAO.getAllRequests();
        %>
        
        <!-- Header -->
        <div class="glass-card">
            <div class="header">
                <div class="user-info">
                    <div class="avatar">
                        <%= user.getFullName().charAt(0) %>
                    </div>
                    <div class="user-details">
                        <h2>Welcome, <%= user.getFullName() %>! <span class="badge badge-principal">Principal</span></h2>
                        <p>
                            <i class="fas fa-envelope"></i> <%= user.getEmail() %> 
                            <span class="badge">Administration</span>
                        </p>
                    </div>
                </div>
                <div>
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
            <div class="stat-card" style="border-left-color: #10b981;">
                <h3><%= requestDAO.getTotalApprovedRequests() %></h3>
                <p>Total Approved</p>
            </div>
            <div class="stat-card" style="border-left-color: #ef4444;">
                <h3><%= requestDAO.getTotalRejectedRequests() %></h3>
                <p>Total Rejected</p>
            </div>
            <div class="stat-card" style="border-left-color: #f59e0b;">
                <h3><%= requestDAO.getTotalRequests() %></h3>
                <p>Total Requests</p>
            </div>
        </div>
        
        <!-- Filter Tabs -->
        <div class="filter-tabs">
            <div class="filter-tab active" onclick="showTab('pending')">Pending (<%= pendingRequests.size() %>)</div>
            <div class="filter-tab" onclick="showTab('approved')">Approved (<%= approvedRequests.size() %>)</div>
            <div class="filter-tab" onclick="showTab('rejected')">Rejected (<%= rejectedRequests.size() %>)</div>
            <div class="filter-tab" onclick="showTab('all')">All Requests (<%= allRequests.size() %>)</div>
        </div>
        
        <!-- Pending Requests Section -->
        <div id="pending-section" class="glass-card">
            <h2 style="margin-bottom: 20px; color: #333;">
                <i class="fas fa-clock" style="color: #f59e0b;"></i> 
                Pending Principal Approval (<%= pendingRequests.size() %>)
            </h2>
            
            <% if (pendingRequests.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-check-circle" style="color: #10b981;"></i>
                    <h3>No pending requests</h3>
                    <p>All requests have been processed.</p>
                </div>
            <% } else { %>
                <table class="request-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Department</th>
                            <th>Submitted By</th>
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
                                <td><%= req.getHodDepartment() %></td>
                                <td>
                                    <strong><%= req.getSubmittedByName() %></strong>
                                    <br>
                                    <small><%= req.getSubmittedByRole() %></small>
                                </td>
                                <td><%= req.getTitle() %></td>
                                <td><%= req.getRequestType() %></td>
                                <td>
                                    <% if ("Emergency".equals(req.getPriority())) { %>
                                        <span class="priority-emergency"><i class="fas fa-exclamation-triangle"></i> Emergency</span>
                                    <% } else if ("Urgent".equals(req.getPriority())) { %>
                                        <span class="priority-urgent"><i class="fas fa-exclamation"></i> Urgent</span>
                                    <% } else { %>
                                        Normal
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
        
        <!-- Approved Requests Section -->
        <div id="approved-section" class="glass-card" style="display: none;">
            <h2 style="margin-bottom: 20px; color: #10b981;">
                <i class="fas fa-check-circle"></i> 
                Approved Requests (<%= approvedRequests.size() %>)
            </h2>
            
            <% if (approvedRequests.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-check-circle" style="color: #10b981;"></i>
                    <h3>No approved requests</h3>
                </div>
            <% } else { %>
                <table class="request-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Department</th>
                            <th>Submitted By</th>
                            <th>Title</th>
                            <th>Type</th>
                            <th>Approved Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Request req : approvedRequests) { %>
                            <tr>
                                <td>#<%= req.getRequestId() %></td>
                                <td><%= req.getHodDepartment() %></td>
                                <td><%= req.getSubmittedByName() %> (<%= req.getSubmittedByRole() %>)</td>
                                <td><%= req.getTitle() %></td>
                                <td><%= req.getRequestType() %></td>
                                <td><%= req.getApprovedAtPrincipal() %></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
        
        <!-- Rejected Requests Section -->
        <div id="rejected-section" class="glass-card" style="display: none;">
            <h2 style="margin-bottom: 20px; color: #ef4444;">
                <i class="fas fa-times-circle"></i> 
                Rejected Requests (<%= rejectedRequests.size() %>)
            </h2>
            
            <% if (rejectedRequests.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-times-circle" style="color: #ef4444;"></i>
                    <h3>No rejected requests</h3>
                </div>
            <% } else { %>
                <table class="request-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Department</th>
                            <th>Submitted By</th>
                            <th>Title</th>
                            <th>Type</th>
                            <th>Rejected Date</th>
                            <th>Reason</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Request req : rejectedRequests) { %>
                            <tr>
                                <td>#<%= req.getRequestId() %></td>
                                <td><%= req.getHodDepartment() %></td>
                                <td><%= req.getSubmittedByName() %> (<%= req.getSubmittedByRole() %>)</td>
                                <td><%= req.getTitle() %></td>
                                <td><%= req.getRequestType() %></td>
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
            <% } %>
        </div>
        
        <!-- All Requests Section -->
        <div id="all-section" class="glass-card" style="display: none;">
            <h2 style="margin-bottom: 20px; color: #333;">
                <i class="fas fa-history"></i> 
                All Requests (<%= allRequests.size() %>)
            </h2>
            
            <table class="request-table">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Department</th>
                        <th>Submitted By</th>
                        <th>Title</th>
                        <th>Type</th>
                        <th>Status</th>
                        <th>Priority</th>
                        <th>Submitted</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Request req : allRequests) { %>
                        <tr>
                            <td>#<%= req.getRequestId() %></td>
                            <td><%= req.getHodDepartment() %></td>
                            <td><%= req.getSubmittedByName() %> (<%= req.getSubmittedByRole() %>)</td>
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
    
    <script>
        function showTab(tabName) {
            // Hide all sections
            document.getElementById('pending-section').style.display = 'none';
            document.getElementById('approved-section').style.display = 'none';
            document.getElementById('rejected-section').style.display = 'none';
            document.getElementById('all-section').style.display = 'none';
            
            // Show selected section
            document.getElementById(tabName + '-section').style.display = 'block';
            
            // Update active tab styling
            var tabs = document.getElementsByClassName('filter-tab');
            for (var i = 0; i < tabs.length; i++) {
                tabs[i].classList.remove('active');
            }
            event.target.classList.add('active');
        }
    </script>
	
</body>
</html>