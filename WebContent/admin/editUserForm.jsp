<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit User - Approval System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            max-width: 500px;
            width: 100%;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 35px rgba(0, 0, 0, 0.2);
            padding: 40px;
        }
        
        h1 {
            color: #333;
            margin-bottom: 30px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #666;
        }
        
        input, select {
            width: 100%;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-secondary {
            background: #f0f0f0;
            color: #666;
        }
        
        .actions {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="glass-card">
            <h1><i class="fas fa-edit"></i> Edit User</h1>
            
            <%
                User editUser = (User) request.getAttribute("editUser");
                if (editUser == null) {
                    response.sendRedirect("dashboard.jsp");
                    return;
                }
            %>
            
            <form action="${pageContext.request.contextPath}/admin/edit-user" method="post">
                <input type="hidden" name="userId" value="<%= editUser.getUserId() %>">
                
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="fullName" value="<%= editUser.getFullName() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email" value="<%= editUser.getEmail() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Department</label>
                    <select name="department">
                        <option value="">Select Department</option>
                        <option value="Mathematics" <%= "Mathematics".equals(editUser.getDepartment()) ? "selected" : "" %>>Mathematics</option>
                        <option value="Science" <%= "Science".equals(editUser.getDepartment()) ? "selected" : "" %>>Science</option>
                        <option value="English" <%= "English".equals(editUser.getDepartment()) ? "selected" : "" %>>English</option>
                        <option value="Arts" <%= "Arts".equals(editUser.getDepartment()) ? "selected" : "" %>>Arts</option>
                        <option value="Administration" <%= "Administration".equals(editUser.getDepartment()) ? "selected" : "" %>>Administration</option>
                        <option value="IT" <%= "IT".equals(editUser.getDepartment()) ? "selected" : "" %>>IT</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Role *</label>
                    <select name="role" required>
                        <option value="Teacher" <%= "Teacher".equals(editUser.getRole()) ? "selected" : "" %>>Teacher</option>
                        <option value="HOD" <%= "HOD".equals(editUser.getRole()) ? "selected" : "" %>>HOD</option>
                        <option value="Vice Principal" <%= "Vice Principal".equals(editUser.getRole()) ? "selected" : "" %>>Vice Principal</option>
                        <option value="Principal" <%= "Principal".equals(editUser.getRole()) ? "selected" : "" %>>Principal</option>
                        <option value="Admin" <%= "Admin".equals(editUser.getRole()) ? "selected" : "" %>>Admin</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>
                        <input type="checkbox" name="isActive" <%= editUser.isActive() ? "checked" : "" %>> Active
                    </label>
                </div>
                
                <div class="actions">
                    <a href="dashboard.jsp" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Update User
                    </button>
                </div>
            </form>
        </div>
    </div>
</body>
</html>