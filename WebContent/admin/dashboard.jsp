<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User, com.approval.dao.UserDAO, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - Approval System</title>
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
            font-size: 14px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-success {
            background: #10b981;
            color: white;
        }
        
        .btn-warning {
            background: #f59e0b;
            color: white;
        }
        
        .btn-danger {
            background: #ef4444;
            color: white;
        }
        
        .btn-info {
            background: #3b82f6;
            color: white;
        }
        
        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
        }
        
        .user-table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 15px;
            overflow: hidden;
        }
        
        .user-table th {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            font-weight: 600;
            padding: 15px;
            text-align: left;
        }
        
        .user-table td {
            padding: 15px;
            border-bottom: 1px solid #e0e0e0;
        }
        
        .user-table tr:hover {
            background: #f8fafc;
        }
        
        .role-badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 12px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .role-admin { background: #fee2e2; color: #dc2626; }
        .role-principal { background: #fef3c7; color: #d97706; }
        .role-viceprincipal { background: #e0e7ff; color: #4f46e5; }
        .role-hod { background: #dbeafe; color: #1d4ed8; }
        .role-teacher { background: #d1fae5; color: #059669; }
        
        .status-active {
            color: #10b981;
            font-weight: 600;
        }
        
        .status-inactive {
            color: #ef4444;
            font-weight: 600;
        }
        
        .action-buttons {
            display: flex;
            gap: 5px;
            flex-wrap: wrap;
        }
        
        .modal {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.5);
            justify-content: center;
            align-items: center;
            z-index: 1000;
        }
        
        .modal-content {
            background: white;
            padding: 40px;
            border-radius: 20px;
            width: 500px;
            max-width: 90%;
            max-height: 80vh;
            overflow-y: auto;
        }
        
        .modal-content h2 {
            margin-bottom: 20px;
            color: #333;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: 600;
            color: #666;
        }
        
        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 14px;
        }
        
        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .modal-actions {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }
        
        .search-box {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
        }
        
        .search-box input {
            flex: 1;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
        }
        
        .search-box select {
            width: 200px;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
        }
        
        .alert {
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .alert-success {
            background: #d1fae5;
            color: #059669;
        }
        
        .alert-error {
            background: #fee2e2;
            color: #dc2626;
        }
    </style>
</head>
<body>
    <div class="container">
        <%
            User admin = (User) session.getAttribute("user");
            if (admin == null || !"Admin".equals(admin.getRole())) {
                response.sendRedirect("login.jsp");
                return;
            }
            
            UserDAO userDAO = new UserDAO();
            List<User> allUsers = userDAO.getAllUsers();
            
            // Calculate stats
            long totalUsers = allUsers.size();
            long activeUsers = allUsers.stream().filter(User::isActive).count();
            long teacherCount = allUsers.stream().filter(u -> "Teacher".equals(u.getRole())).count();
            long hodCount = allUsers.stream().filter(u -> "HOD".equals(u.getRole())).count();
            long vpCount = allUsers.stream().filter(u -> "Vice Principal".equals(u.getRole())).count();
            long principalCount = allUsers.stream().filter(u -> "Principal".equals(u.getRole())).count();
            
            // Get message from session
            String message = (String) session.getAttribute("message");
            String messageType = (String) session.getAttribute("messageType");
            if (message != null) {
                session.removeAttribute("message");
                session.removeAttribute("messageType");
            }
        %>
        
        <!-- Alert Message -->
        <% if (message != null) { %>
            <div class="alert alert-<%= messageType %>">
                <i class="fas <%= messageType.equals("success") ? "fa-check-circle" : "fa-exclamation-circle" %>"></i>
                <%= message %>
            </div>
        <% } %>
        
        <!-- Header -->
        <div class="glass-card">
            <div class="header">
                <div class="user-info">
                    <div class="avatar">
                        <%= admin.getFullName().charAt(0) %>
                    </div>
                    <div>
                        <h2>Admin Dashboard</h2>
                        <p><%= admin.getFullName() %> (Administrator)</p>
                    </div>
                </div>
                <div>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger">
                        <i class="fas fa-sign-out-alt"></i> Logout
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Statistics -->
        <div class="stats-grid">
            <div class="stat-card">
                <h3><%= totalUsers %></h3>
                <p>Total Users</p>
            </div>
            <div class="stat-card" style="border-left-color: #10b981;">
                <h3><%= activeUsers %></h3>
                <p>Active Users</p>
            </div>
            <div class="stat-card" style="border-left-color: #059669;">
                <h3><%= teacherCount %></h3>
                <p>Teachers</p>
            </div>
            <div class="stat-card" style="border-left-color: #1d4ed8;">
                <h3><%= hodCount %></h3>
                <p>HODs</p>
            </div>
            <div class="stat-card" style="border-left-color: #4f46e5;">
                <h3><%= vpCount %></h3>
                <p>Vice Principals</p>
            </div>
            <div class="stat-card" style="border-left-color: #d97706;">
                <h3><%= principalCount %></h3>
                <p>Principals</p>
            </div>
        </div>
        
        <!-- Actions -->
        <div class="glass-card">
            <div style="display: flex; justify-content: space-between; align-items: center;">
                <h3>User Management</h3>
                <button class="btn btn-success" onclick="showAddUserModal()">
                    <i class="fas fa-user-plus"></i> Add New User
                </button>
            </div>
            
            <!-- Search and Filter -->
            <div class="search-box">
                <input type="text" id="searchInput" placeholder="Search by name, email, department..." onkeyup="searchTable()">
                <select id="roleFilter" onchange="filterByRole()">
                    <option value="">All Roles</option>
                    <option value="Teacher">Teacher</option>
                    <option value="HOD">HOD</option>
                    <option value="Vice Principal">Vice Principal</option>
                    <option value="Principal">Principal</option>
                    <option value="Admin">Admin</option>
                </select>
            </div>
            
            <!-- Users Table -->
            <table class="user-table" id="userTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Department</th>
                        <th>Role</th>
                        <th>Status</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (User u : allUsers) { %>
                    <tr>
                        <td>#<%= u.getUserId() %></td>
                        <td><%= u.getFullName() %></td>
                        <td><%= u.getEmail() %></td>
                        <td><%= u.getDepartment() != null ? u.getDepartment() : "-" %></td>
                        <td>
                            <span class="role-badge role-<%= u.getRole().toLowerCase().replace(" ", "") %>">
                                <%= u.getRole() %>
                            </span>
                        </td>
                        <td>
                            <% if (u.isActive()) { %>
                                <span class="status-active">Active</span>
                            <% } else { %>
                                <span class="status-inactive">Inactive</span>
                            <% } %>
                        </td>
                        <td>
                            <div class="action-buttons">
                                <button class="btn btn-warning btn-sm" onclick="editUser(<%= u.getUserId() %>)">
                                    <i class="fas fa-edit"></i> Edit
                                </button>
                                <% if (u.isActive()) { %>
                                    <button class="btn btn-danger btn-sm" onclick="deactivateUser(<%= u.getUserId() %>)">
                                        <i class="fas fa-ban"></i> Deactivate
                                    </button>
                                <% } else { %>
                                    <button class="btn btn-success btn-sm" onclick="activateUser(<%= u.getUserId() %>)">
                                        <i class="fas fa-check-circle"></i> Activate
                                    </button>
                                <% } %>
                                <button class="btn btn-info btn-sm" onclick="resetPassword(<%= u.getUserId() %>)">
                                    <i class="fas fa-key"></i> Reset
                                </button>
                            </div>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </div>
    
    <!-- Add User Modal -->
    <div id="addUserModal" class="modal">
        <div class="modal-content">
            <h2><i class="fas fa-user-plus"></i> Add New User</h2>
            <form action="${pageContext.request.contextPath}/admin/add-user" method="post">
                <div class="form-group">
                    <label>Full Name *</label>
                    <input type="text" name="fullName" required>
                </div>
                <div class="form-group">
                    <label>Email *</label>
                    <input type="email" name="email" required>
                </div>
                <div class="form-group">
                    <label>Password *</label>
                    <input type="password" name="password" required>
                </div>
                <div class="form-group">
                    <label>Department</label>
                    <select name="department">
                        <option value="">Select Department</option>
                        <option value="Mathematics">Mathematics</option>
                        <option value="Science">Science</option>
                        <option value="English">English</option>
                        <option value="Arts">B.Voc</option>
                        <option value="Administration">Administration</option>
                        <option value="IT">IT</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Role *</label>
                    <select name="role" required>
                        <option value="">Select Role</option>
                        <option value="Teacher">Teacher</option>
                        <option value="HOD">HOD</option>
                        <option value="Vice Principal">Vice Principal</option>
                        <option value="Principal">Principal</option>
                        <option value="Admin">Admin</option>
                    </select>
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn btn-danger" onclick="hideAddUserModal()">Cancel</button>
                    <button type="submit" class="btn btn-success">Add User</button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Reset Password Modal -->
    <div id="resetPasswordModal" class="modal">
        <div class="modal-content">
            <h2><i class="fas fa-key"></i> Reset Password</h2>
            <form action="${pageContext.request.contextPath}/admin/reset-password" method="post">
                <input type="hidden" name="userId" id="resetUserId">
                <div class="form-group">
                    <label>New Password *</label>
                    <input type="password" name="newPassword" required>
                </div>
                <div class="modal-actions">
                    <button type="button" class="btn btn-danger" onclick="hideResetPasswordModal()">Cancel</button>
                    <button type="submit" class="btn btn-info">Reset Password</button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Modal functions
        function showAddUserModal() {
            document.getElementById('addUserModal').style.display = 'flex';
        }
        
        function hideAddUserModal() {
            document.getElementById('addUserModal').style.display = 'none';
        }
        
        function showResetPasswordModal() {
            document.getElementById('resetPasswordModal').style.display = 'flex';
        }
        
        function hideResetPasswordModal() {
            document.getElementById('resetPasswordModal').style.display = 'none';
        }
        
        // Edit user function
        function editUser(userId) {
            window.location.href = '${pageContext.request.contextPath}/admin/edit-user-form?id=' + userId;
        }
        
        // Deactivate user
        function deactivateUser(userId) {
            if (confirm('Are you sure you want to deactivate this user?')) {
                window.location.href = '${pageContext.request.contextPath}/admin/delete-user?id=' + userId + '&action=deactivate';
            }
        }
        
        // Activate user
        function activateUser(userId) {
            if (confirm('Are you sure you want to activate this user?')) {
                window.location.href = '${pageContext.request.contextPath}/admin/delete-user?id=' + userId + '&action=activate';
            }
        }
        
        // Reset password
        function resetPassword(userId) {
            document.getElementById('resetUserId').value = userId;
            showResetPasswordModal();
        }
        
        // Search table
        function searchTable() {
            let input = document.getElementById('searchInput').value.toLowerCase();
            let rows = document.querySelectorAll('#userTable tbody tr');
            
            rows.forEach(row => {
                let text = row.textContent.toLowerCase();
                row.style.display = text.includes(input) ? '' : 'none';
            });
        }
        
        // Filter by role
        function filterByRole() {
            let role = document.getElementById('roleFilter').value;
            let rows = document.querySelectorAll('#userTable tbody tr');
            
            rows.forEach(row => {
                let roleCell = row.cells[4].textContent.trim();
                if (role === '' || roleCell === role) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        }
        
        // Close modals when clicking outside
        window.onclick = function(event) {
            let modals = document.getElementsByClassName('modal');
            for (let i = 0; i < modals.length; i++) {
                if (event.target == modals[i]) {
                    modals[i].style.display = 'none';
                }
            }
        }
    </script>
	
</body>
</html>