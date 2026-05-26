<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.approval.model.User" %>
<!DOCTYPE html>
<html>
<head>
    <title>Submit Request - Approval System</title>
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
        
        h1 {
            font-size: 28px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 10px;
        }
        
        .subtitle {
            color: #666;
            margin-bottom: 30px;
            font-size: 14px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }
        
        label i {
            color: #667eea;
            margin-right: 8px;
            width: 20px;
        }
        
        input, select, textarea {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            font-size: 14px;
            transition: all 0.3s ease;
            font-family: 'Inter', sans-serif;
        }
        
        input:focus, select:focus, textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        
        .row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }
        
        .priority-section {
            background: #f8fafc;
            padding: 20px;
            border-radius: 12px;
            margin: 20px 0;
        }
        
        .priority-options {
            display: flex;
            gap: 20px;
            margin-top: 10px;
        }
        
        .priority-option {
            flex: 1;
        }
        
        .priority-option input[type="radio"] {
            display: none;
        }
        
        .priority-option label {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            padding: 12px;
            background: white;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 0;
        }
        
        .priority-option input[type="radio"]:checked + label {
            border-color: #667eea;
            background: linear-gradient(135deg, #667eea10 0%, #764ba210 100%);
        }
        
        .priority-normal label { color: #666; }
        .priority-urgent label { color: #f59e0b; }
        .priority-emergency label { color: #ef4444; }
        
        .file-upload {
            border: 2px dashed #e0e0e0;
            border-radius: 10px;
            padding: 30px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }
        
        .file-upload:hover {
            border-color: #667eea;
            background: #f8fafc;
        }
        
        .file-upload i {
            font-size: 40px;
            color: #667eea;
            margin-bottom: 10px;
        }
        
        .file-upload p {
            color: #666;
            font-size: 14px;
        }
        
        .file-upload small {
            color: #999;
            font-size: 12px;
        }
        
        .file-upload input[type="file"] {
            display: none;
        }
        
        .actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn {
            flex: 1;
            padding: 14px 24px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            font-size: 16px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        
        .btn-secondary {
            background: #f0f0f0;
            color: #666;
        }
        
        .btn-secondary:hover {
            background: #e0e0e0;
        }
        
        .error-message {
            background: #fee2e2;
            color: #dc2626;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }
        
        .department-badge {
            display: inline-block;
            padding: 4px 12px;
            background: #dbeafe;
            color: #1d4ed8;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }
        
        @media (max-width: 600px) {
            .row {
                grid-template-columns: 1fr;
            }
            
            .priority-options {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="glass-card">
            <% 
                User user = (User) session.getAttribute("user");
                if (user == null) {
                    response.sendRedirect("login.jsp");
                    return;
                }
                
                // Check if user can submit requests (Teacher, HOD, VP)
                if (user.isPrincipal() || user.isAdmin()) {
                    response.sendRedirect("dashboard.jsp");
                    return;
                }
            %>
            
            <div style="display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px;">
                <div>
                    <h1><i class="fas fa-paper-plane"></i> Submit New Request</h1>
                    <div class="subtitle">
                        <i class="fas fa-user"></i> <%= user.getFullName() %> 
                        <span class="department-badge"><%= user.getDepartment() %></span>
                        <span style="margin-left: 10px; color: #667eea;"><%= user.getRole() %></span>
                    </div>
                </div>
                <a href="dashboard.jsp" style="color: #666; text-decoration: none;">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="submit-request" method="post" enctype="multipart/form-data" id="requestForm">
                <!-- Request Type -->
                <div class="form-group">
                    <label><i class="fas fa-tag"></i> Request Type *</label>
                    <select name="requestType" id="requestType" required onchange="toggleFields()">
                        <option value="">Select Request Type</option>
                        <option value="Leave">Leave Request</option>
                        <option value="Equipment">Equipment Request</option>
                        <option value="Travel">Travel Request</option>
                        <option value="Budget">Budget Request</option>
                        <option value="Other">Other</option>
                    </select>
                </div>
                
                <!-- Title -->
                <div class="form-group">
                    <label><i class="fas fa-heading"></i> Title/Subject *</label>
                    <input type="text" name="title" placeholder="e.g., 3 Days Leave Request" required>
                </div>
                
                <!-- Department (for HOD routing) -->
                <input type="hidden" name="hodDepartment" value="<%= user.getDepartment() %>">
                
                <!-- Description -->
                <div class="form-group">
                    <label><i class="fas fa-align-left"></i> Description *</label>
                    <textarea name="description" rows="5" placeholder="Provide detailed description of your request..." required></textarea>
                </div>
                
                <!-- Leave Fields (shown only for Leave) -->
                <div id="leaveFields" style="display: none;">
                    <div class="row">
                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> From Date</label>
                            <input type="date" name="fromDate">
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> To Date</label>
                            <input type="date" name="toDate">
                        </div>
                    </div>
                </div>
                
                <!-- Equipment/Budget Fields -->
                <div id="financialFields" style="display: none;">
                    <div class="row">
                        <div class="form-group">
                            <label><i class="fas fa-rupee-sign"></i> Estimated Amount (₹)</label>
                            <input type="number" step="0.01" name="estimatedAmount" placeholder="0.00">
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-hashtag"></i> Quantity</label>
                            <input type="number" name="quantity" placeholder="1">
                        </div>
                    </div>
                </div>
                
                <!-- Travel Fields -->
                <div id="travelFields" style="display: none;">
                    <div class="row">
                        <div class="form-group">
                            <label><i class="fas fa-map-marker-alt"></i> Destination</label>
                            <input type="text" name="destination" placeholder="e.g., Delhi">
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-plane"></i> Travel Mode</label>
                            <select name="travelMode">
                                <option value="">Select Mode</option>
                                <option value="Flight">Flight</option>
                                <option value="Train">Train</option>
                                <option value="Bus">Bus</option>
                                <option value="Own Vehicle">Own Vehicle</option>
                            </select>
                        </div>
                    </div>
                    <div class="row">
                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> From Date</label>
                            <input type="date" name="fromDate">
                        </div>
                        <div class="form-group">
                            <label><i class="fas fa-calendar"></i> To Date</label>
                            <input type="date" name="toDate">
                        </div>
                    </div>
                    <div class="form-group">
                        <label><i class="fas fa-rupee-sign"></i> Estimated Amount (₹)</label>
                        <input type="number" step="0.01" name="estimatedAmount" placeholder="0.00">
                    </div>
                </div>
                
                <!-- Priority -->
                <div class="priority-section">
                    <label><i class="fas fa-exclamation-triangle"></i> Priority Level</label>
                    <div class="priority-options">
                        <div class="priority-option priority-normal">
                            <input type="radio" name="priority" value="Normal" id="normal" checked>
                            <label for="normal"><i class="fas fa-clock"></i> Normal</label>
                        </div>
                        <div class="priority-option priority-urgent">
                            <input type="radio" name="priority" value="Urgent" id="urgent">
                            <label for="urgent"><i class="fas fa-exclamation"></i> Urgent</label>
                        </div>
                        <div class="priority-option priority-emergency">
                            <input type="radio" name="priority" value="Emergency" id="emergency">
                            <label for="emergency"><i class="fas fa-exclamation-triangle"></i> Emergency</label>
                        </div>
                    </div>
                </div>
                
                <!-- File Attachment -->
                <div class="form-group">
                    <label><i class="fas fa-paperclip"></i> Supporting Document (Optional)</label>
                    <div class="file-upload" onclick="document.getElementById('fileInput').click()">
                        <i class="fas fa-cloud-upload-alt"></i>
                        <p>Click to upload or drag and drop</p>
                        <small>PDF, DOC, JPG (Max 10MB)</small>
                        <input type="file" name="attachment" id="fileInput">
                    </div>
                </div>
                
                <!-- Actions -->
                <div class="actions">
                    <button type="button" class="btn btn-secondary" onclick="window.location.href='dashboard.jsp'">
                        <i class="fas fa-times"></i> Cancel
                    </button>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-paper-plane"></i> Submit Request
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        function toggleFields() {
            var requestType = document.getElementById('requestType').value;
            
            // Hide all conditional fields
            document.getElementById('leaveFields').style.display = 'none';
            document.getElementById('financialFields').style.display = 'none';
            document.getElementById('travelFields').style.display = 'none';
            
            // Show relevant fields
            if (requestType === 'Leave') {
                document.getElementById('leaveFields').style.display = 'block';
            } else if (requestType === 'Equipment' || requestType === 'Budget') {
                document.getElementById('financialFields').style.display = 'block';
            } else if (requestType === 'Travel') {
                document.getElementById('travelFields').style.display = 'block';
            }
        }
        
        // Display filename when selected
        document.getElementById('fileInput').addEventListener('change', function(e) {
            var fileName = e.target.files[0] ? e.target.files[0].name : 'Click to upload or drag and drop';
            document.querySelector('.file-upload p').textContent = fileName;
        });
    </script>
</body>
</html>