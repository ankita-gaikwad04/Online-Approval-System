<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User, com.approval.dao.RequestDAO, java.util.*" %>
<%@ page import="com.approval.model.Request" %>
<!DOCTYPE html>
<html>
<head>
    <title>Teacher Dashboard - Approval System</title>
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
            max-width: 1200px;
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
    </style>
</head>
<body>
    <div class="container">
        <%
            User user = (User) session.getAttribute("user");
            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            RequestDAO requestDAO = new RequestDAO();
            List<Request> userRequests = requestDAO.getRequestsBySubmitter(user.getUserId());
        %>
        
        <!-- Header -->
        <div class="glass-card">
            <div class="header">
                <div class="user-info">
                    <div class="avatar">
                        <%= user.getFullName().charAt(0) %>
                    </div>
                    <div class="user-details">
                        <h2>Welcome, <%= user.getFullName() %>!</h2>
                        <p>
                            <i class="fas fa-envelope"></i> <%= user.getEmail() %> 
                            <span class="badge"><%= user.getDepartment() %></span>
                            <span class="badge" style="background: #e0e7ff; color: #4f46e5;"><%= user.getRole() %></span>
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
                <h3><%= userRequests.size() %></h3>
                <p>Total Requests</p>
            </div>
            <div class="stat-card" style="border-left-color: #f59e0b;">
                <h3><%= userRequests.stream().filter(r -> r.getStatus().startsWith("Pending")).count() %></h3>
                <p>Pending</p>
            </div>
            <div class="stat-card" style="border-left-color: #10b981;">
                <h3><%= userRequests.stream().filter(r -> "Approved".equals(r.getStatus())).count() %></h3>
                <p>Approved</p>
            </div>
            <div class="stat-card" style="border-left-color: #ef4444;">
                <h3><%= userRequests.stream().filter(r -> "Rejected".equals(r.getStatus())).count() %></h3>
                <p>Rejected</p>
            </div>
        </div>
        
        <!-- My Requests -->
        <div class="glass-card">
            <h2 style="margin-bottom: 20px; color: #333;">My Requests</h2>
            
            <% if (userRequests.isEmpty()) { %>
                <div class="empty-state">
                    <i class="fas fa-inbox"></i>
                    <h3>No requests yet</h3>
                    <p>Click the "New Request" button to create your first request.</p>
                </div>
            <% } else { %>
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
                        <% for (Request req : userRequests) { %>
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
                                    <% if ("Urgent".equals(req.getPriority())) { %>
                                        <span style="color: #f59e0b;"><i class="fas fa-exclamation"></i> Urgent</span>
                                    <% } else if ("Emergency".equals(req.getPriority())) { %>
                                        <span style="color: #ef4444;"><i class="fas fa-exclamation-triangle"></i> Emergency</span>
                                    <% } else { %>
                                        <span style="color: #666;">Normal</span>
                                    <% } %>
                                </td>
                                <td><%= req.getSubmittedAt() %></td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/view-request?id=<%= req.getRequestId() %>" class="btn btn-primary btn-sm" style="padding: 6px 12px; font-size: 12px; background: #667eea; color: white; text-decoration: none; border-radius: 5px;">
                                        <i class="fas fa-eye"></i> View
                                    </a>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } %>
        </div>
    </div>
</body>
</html>