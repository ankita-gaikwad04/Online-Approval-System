package com.approval.dao;

import com.approval.model.Request;
import com.approval.model.User;
import com.approval.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RequestDAO {
    
    // ========== CREATE NEW REQUEST ==========
    public boolean submitRequest(Request request) {
        String sql = "INSERT INTO requests (" +
            "request_type, title, description, " +
            "submitted_by, submitted_by_name, submitted_by_role, submitted_by_department, " +
            "from_date, to_date, duration_days, " +
            "estimated_amount, quantity, destination, travel_mode, " +
            "current_level, status, hod_department, priority, attachment_path" +
            ") VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            // Basic info
            pstmt.setString(1, request.getRequestType());
            pstmt.setString(2, request.getTitle());
            pstmt.setString(3, request.getDescription());
            
            // Submitter info
            pstmt.setInt(4, request.getSubmittedBy());
            pstmt.setString(5, request.getSubmittedByName());
            pstmt.setString(6, request.getSubmittedByRole());
            pstmt.setString(7, request.getSubmittedByDepartment());
            
            // Date fields (can be null)
            if (request.getFromDate() != null) {
                pstmt.setDate(8, Date.valueOf(request.getFromDate()));
            } else {
                pstmt.setNull(8, Types.DATE);
            }
            
            if (request.getToDate() != null) {
                pstmt.setDate(9, Date.valueOf(request.getToDate()));
            } else {
                pstmt.setNull(9, Types.DATE);
            }
            
            if (request.getDurationDays() != null) {
                pstmt.setInt(10, request.getDurationDays());
            } else {
                pstmt.setNull(10, Types.INTEGER);
            }
            
            // Financial fields
            if (request.getEstimatedAmount() != null) {
                pstmt.setBigDecimal(11, request.getEstimatedAmount());
            } else {
                pstmt.setNull(11, Types.DECIMAL);
            }
            
            if (request.getQuantity() != null) {
                pstmt.setInt(12, request.getQuantity());
            } else {
                pstmt.setNull(12, Types.INTEGER);
            }
            
            // Travel fields
            pstmt.setString(13, request.getDestination());
            pstmt.setString(14, request.getTravelMode());
            
            // Status fields
            pstmt.setString(15, request.getCurrentLevel());
            pstmt.setString(16, request.getStatus());
            pstmt.setString(17, request.getHodDepartment());
            pstmt.setString(18, request.getPriority());
            pstmt.setString(19, request.getAttachmentPath());
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                // Get generated request ID
                ResultSet rs = pstmt.getGeneratedKeys();
                if (rs.next()) {
                    request.setRequestId(rs.getInt(1));
                }
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // ========== GET REQUESTS BY USER ROLE ==========
    
    // For Teacher: Get their own requests
    public List<Request> getRequestsBySubmitter(int userId) {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE submitted_by = ? ORDER BY submitted_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // For HOD: Get pending requests from their department
    public List<Request> getPendingRequestsForHOD(String department) {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE hod_department = ? AND current_level = 'HOD' AND status = 'Pending HOD' ORDER BY " +
                    "CASE priority WHEN 'Emergency' THEN 1 WHEN 'Urgent' THEN 2 ELSE 3 END, submitted_at ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }

    // Get all requests from a specific department 
    public List<Request> getRequestsByDepartment(String department) {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE hod_department = ? ORDER BY submitted_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
	// ========== HOD ADDITIONAL METHODS ==========

// Get list of approved HOD requests (requests approved by this HOD)
public List<Request> getApprovedHODRequests(String department) {
    List<Request> requests = new ArrayList<>();
    String sql = "SELECT * FROM requests WHERE hod_department = ? AND approved_by_hod IS NOT NULL ORDER BY approved_at_hod DESC";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setString(1, department);
        ResultSet rs = pstmt.executeQuery();
        
        while (rs.next()) {
            requests.add(mapResultSetToRequest(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return requests;
}

// Get list of rejected HOD requests (rejected at HOD level)
public List<Request> getRejectedHODRequests(String department) {
    List<Request> requests = new ArrayList<>();
    String sql = "SELECT * FROM requests WHERE hod_department = ? AND status = 'Rejected' AND current_level = 'HOD' ORDER BY rejected_at DESC";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setString(1, department);
        ResultSet rs = pstmt.executeQuery();
        
        while (rs.next()) {
            requests.add(mapResultSetToRequest(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return requests;
}

// Get count of approved HOD requests
public int getApprovedHODRequestsCount(String department) {
    String sql = "SELECT COUNT(*) FROM requests WHERE hod_department = ? AND approved_by_hod IS NOT NULL";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setString(1, department);
        ResultSet rs = pstmt.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return 0;
}

// Get count of rejected HOD requests
public int getRejectedHODRequestsCount(String department) {
    String sql = "SELECT COUNT(*) FROM requests WHERE hod_department = ? AND status = 'Rejected' AND current_level = 'HOD'";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setString(1, department);
        ResultSet rs = pstmt.executeQuery();
        
        if (rs.next()) {
            return rs.getInt(1);
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return 0;
}
    
    // ========== GET REQUEST BY ID ==========
    
    // Get request by ID
    public Request getRequestById(int requestId) {
        String sql = "SELECT * FROM requests WHERE request_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, requestId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return mapResultSetToRequest(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
    
    // For VP: Get all pending VP requests
    public List<Request> getPendingRequestsForVP() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE current_level = 'VP' AND status = 'Pending VP' ORDER BY " +
                    "CASE priority WHEN 'Emergency' THEN 1 WHEN 'Urgent' THEN 2 ELSE 3 END, submitted_at ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // For Principal: Get all pending Principal requests
    public List<Request> getPendingRequestsForPrincipal() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE current_level = 'Principal' AND status = 'Pending Principal' ORDER BY " +
                    "CASE priority WHEN 'Emergency' THEN 1 WHEN 'Urgent' THEN 2 ELSE 3 END, submitted_at ASC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // ========== APPROVAL METHODS ==========
    
   public boolean approveRequest(int requestId, int approverId, String approverRole) {
    String sql = "";
    
    System.out.println("approveRequest called with role: " + approverRole);
    
    if ("HOD".equals(approverRole)) {
        sql = "UPDATE requests SET approved_by_hod = ?, approved_at_hod = NOW(), " +
              "current_level = 'VP', status = 'Pending VP' WHERE request_id = ?";
        System.out.println("Using HOD SQL");
    } else if ("Vice Principal".equals(approverRole)) {
        sql = "UPDATE requests SET approved_by_vp = ?, approved_at_vp = NOW(), " +
              "current_level = 'Principal', status = 'Pending Principal' WHERE request_id = ?";
        System.out.println("Using VP SQL");
    } else if ("Principal".equals(approverRole)) {
        sql = "UPDATE requests SET approved_by_principal = ?, approved_at_principal = NOW(), " +
              "status = 'Approved' WHERE request_id = ?";
        System.out.println("Using Principal SQL");
    }
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setInt(1, approverId);
        pstmt.setInt(2, requestId);
        
        int result = pstmt.executeUpdate();
        System.out.println("Rows updated: " + result);
        return result > 0;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
    
   public boolean rejectRequest(int requestId, int rejectedBy, String reason) {
    Connection conn = null;
    PreparedStatement pstmt = null;
    PreparedStatement updateStmt = null;
    ResultSet rs = null;
    
    try {
        conn = DBConnection.getConnection();
        
        // First, get the rejector's name
        String getNameSql = "SELECT full_name FROM users WHERE user_id = ?";
        pstmt = conn.prepareStatement(getNameSql);
        pstmt.setInt(1, rejectedBy);
        rs = pstmt.executeQuery();
        
        String rejectedByName = "";
        if (rs.next()) {
            rejectedByName = rs.getString("full_name");
        }
        
        // Then update the request with rejection details including name
        String sql = "UPDATE requests SET status = 'Rejected', rejection_reason = ?, " +
                     "rejected_by = ?, rejected_at = NOW(), rejected_by_name = ? WHERE request_id = ?";
        
        updateStmt = conn.prepareStatement(sql);
        updateStmt.setString(1, reason);
        updateStmt.setInt(2, rejectedBy);
        updateStmt.setString(3, rejectedByName);
        updateStmt.setInt(4, requestId);
        
        int result = updateStmt.executeUpdate();
        return result > 0;
        
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        // Close resources
        try { if (rs != null) rs.close(); } catch (SQLException e) {}
        try { if (pstmt != null) pstmt.close(); } catch (SQLException e) {}
        try { if (updateStmt != null) updateStmt.close(); } catch (SQLException e) {}
        try { if (conn != null) conn.close(); } catch (SQLException e) {}
    }
    return false;
}
    
    // ========== ESCALATION METHODS ==========
    
    public List<Request> getStuckHODRequests() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE current_level = 'HOD' AND status = 'Pending HOD' " +
                     "AND submitted_at < DATE_SUB(NOW(), INTERVAL 24 HOUR)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    public boolean escalateToVP(int requestId) {
        String sql = "UPDATE requests SET current_level = 'VP', status = 'Pending VP', " +
                     "escalated_to_vp_at = NOW(), escalation_count = escalation_count + 1 " +
                     "WHERE request_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, requestId);
            int result = pstmt.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // ========== VP DASHBOARD METHODS ==========
    
    // Get escalated VP requests (where HOD didn't respond in 24h)
    public List<Request> getEscalatedVPRequests() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE current_level = 'VP' AND status = 'Pending VP' AND escalated_to_vp_at IS NOT NULL ORDER BY escalated_to_vp_at DESC";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // Get count of approved VP requests
    public int getApprovedVPRequests() {
        String sql = "SELECT COUNT(*) FROM requests WHERE approved_by_vp IS NOT NULL";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get count of rejected VP requests
    public int getRejectedVPRequests() {
        String sql = "SELECT COUNT(*) FROM requests WHERE status = 'Rejected' AND current_level = 'VP'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get pending count by department
    public int getDepartmentPendingCount(String department) {
        String sql = "SELECT COUNT(*) FROM requests WHERE hod_department = ? AND status LIKE 'Pending%'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get approved count by department
    public int getDepartmentApprovedCount(String department) {
        String sql = "SELECT COUNT(*) FROM requests WHERE hod_department = ? AND status = 'Approved'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, department);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    // Get list of approved VP requests
public List<Request> getApprovedVPRequestsList() {
    List<Request> requests = new ArrayList<>();
    String sql = "SELECT * FROM requests WHERE approved_by_vp IS NOT NULL ORDER BY approved_at_vp DESC";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
            requests.add(mapResultSetToRequest(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return requests;
}

// Get list of rejected VP requests
public List<Request> getRejectedVPRequestsList() {
    List<Request> requests = new ArrayList<>();
    String sql = "SELECT * FROM requests WHERE status = 'Rejected' AND current_level = 'VP' ORDER BY rejected_at DESC";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
            requests.add(mapResultSetToRequest(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return requests;
}
    // ========== PRINCIPAL DASHBOARD METHODS ==========
    
    // Get approved requests for Principal
    public List<Request> getApprovedPrincipalRequests() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests WHERE approved_by_principal IS NOT NULL ORDER BY approved_at_principal DESC LIMIT 50";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
	// Get rejected requests for Principal
public List<Request> getRejectedPrincipalRequests() {
    List<Request> requests = new ArrayList<>();
    String sql = "SELECT * FROM requests WHERE status = 'Rejected' ORDER BY rejected_at DESC LIMIT 50";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        ResultSet rs = pstmt.executeQuery();
        while (rs.next()) {
            requests.add(mapResultSetToRequest(rs));
        }
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return requests;
}
    // Get all requests (for Principal overview)
    public List<Request> getAllRequests() {
        List<Request> requests = new ArrayList<>();
        String sql = "SELECT * FROM requests ORDER BY submitted_at DESC LIMIT 100";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            while (rs.next()) {
                requests.add(mapResultSetToRequest(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return requests;
    }
    
    // Get total approved requests count
    public int getTotalApprovedRequests() {
        String sql = "SELECT COUNT(*) FROM requests WHERE status = 'Approved'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get total rejected requests count
    public int getTotalRejectedRequests() {
        String sql = "SELECT COUNT(*) FROM requests WHERE status = 'Rejected'";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // Get total requests count
    public int getTotalRequests() {
        String sql = "SELECT COUNT(*) FROM requests";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
    
    // ========== HELPER METHOD ==========
    
    private Request mapResultSetToRequest(ResultSet rs) throws SQLException {
        Request req = new Request();
        req.setRequestId(rs.getInt("request_id"));
        req.setRequestType(rs.getString("request_type"));
        req.setTitle(rs.getString("title"));
        req.setDescription(rs.getString("description"));
        req.setSubmittedBy(rs.getInt("submitted_by"));
        req.setSubmittedByName(rs.getString("submitted_by_name"));
        req.setSubmittedByRole(rs.getString("submitted_by_role"));
        req.setSubmittedByDepartment(rs.getString("submitted_by_department"));
        req.setSubmittedAt(rs.getTimestamp("submitted_at"));
        
        // Date fields
        Date fromDate = rs.getDate("from_date");
        if (fromDate != null) req.setFromDate(fromDate.toLocalDate());
        
        Date toDate = rs.getDate("to_date");
        if (toDate != null) req.setToDate(toDate.toLocalDate());
        
        req.setDurationDays(rs.getInt("duration_days"));
        if (rs.wasNull()) req.setDurationDays(null);
        
        req.setEstimatedAmount(rs.getBigDecimal("estimated_amount"));
        req.setQuantity(rs.getInt("quantity"));
        if (rs.wasNull()) req.setQuantity(null);
        
        req.setDestination(rs.getString("destination"));
        req.setTravelMode(rs.getString("travel_mode"));
        req.setCurrentLevel(rs.getString("current_level"));
        req.setStatus(rs.getString("status"));
        req.setHodDepartment(rs.getString("hod_department"));
        req.setPriority(rs.getString("priority"));
        req.setAttachmentPath(rs.getString("attachment_path"));
        
        req.setApprovedByHod(rs.getInt("approved_by_hod"));
        if (rs.wasNull()) req.setApprovedByHod(null);
        
        req.setApprovedByVp(rs.getInt("approved_by_vp"));
        if (rs.wasNull()) req.setApprovedByVp(null);
        
        req.setApprovedByPrincipal(rs.getInt("approved_by_principal"));
        if (rs.wasNull()) req.setApprovedByPrincipal(null);
        
        req.setApprovedAtHod(rs.getTimestamp("approved_at_hod"));
        req.setApprovedAtVp(rs.getTimestamp("approved_at_vp"));
        req.setApprovedAtPrincipal(rs.getTimestamp("approved_at_principal"));
        
        req.setRejectionReason(rs.getString("rejection_reason"));
        req.setRejectedBy(rs.getInt("rejected_by"));
        if (rs.wasNull()) req.setRejectedBy(null);
        req.setRejectedByName(rs.getString("rejected_by_name"));
        req.setRejectedAt(rs.getTimestamp("rejected_at"));
        req.setHodReminderSent(rs.getBoolean("hod_reminder_sent"));
        req.setVpReminderSent(rs.getBoolean("vp_reminder_sent"));
        req.setPrincipalReminderSent(rs.getBoolean("principal_reminder_sent"));
        req.setEscalatedToVpAt(rs.getTimestamp("escalated_to_vp_at"));
        req.setEscalatedToPrincipalAt(rs.getTimestamp("escalated_to_principal_at"));
        req.setEscalationCount(rs.getInt("escalation_count"));
        req.setAdminReminderSent(rs.getBoolean("admin_reminder_sent"));
        req.setAdminReminderCount(rs.getInt("admin_reminder_count"));
        req.setLastReminderSentAt(rs.getTimestamp("last_reminder_sent_at"));
        req.setLastUpdated(rs.getTimestamp("last_updated"));
        
        return req;
    }
    
    // ========== TEST METHOD ==========
    public static void main(String[] args) {
        RequestDAO dao = new RequestDAO();
        
        // Test getting pending requests for Math HOD
        System.out.println("=== Pending Requests for Math HOD ===");
        List<Request> mathRequests = dao.getPendingRequestsForHOD("Mathematics");
        for (Request req : mathRequests) {
            System.out.println(req);
        }
        
        // Test getting stuck requests
        System.out.println("\n=== Stuck HOD Requests (>24 hours) ===");
        List<Request> stuckRequests = dao.getStuckHODRequests();
        for (Request req : stuckRequests) {
            System.out.println(req);
        }
        
        // Test VP methods
        System.out.println("\n=== VP Dashboard Stats ===");
        System.out.println("Approved VP Requests: " + dao.getApprovedVPRequests());
        System.out.println("Rejected VP Requests: " + dao.getRejectedVPRequests());
        System.out.println("Math Dept Pending: " + dao.getDepartmentPendingCount("Mathematics"));
        System.out.println("Science Dept Approved: " + dao.getDepartmentApprovedCount("Science"));
        
        // Test Principal methods
        System.out.println("\n=== Principal Dashboard Stats ===");
        System.out.println("Total Requests: " + dao.getTotalRequests());
        System.out.println("Total Approved: " + dao.getTotalApprovedRequests());
        System.out.println("Total Rejected: " + dao.getTotalRejectedRequests());
        
        // Test getRequestById
        System.out.println("\n=== Test getRequestById ===");
        Request req = dao.getRequestById(1);
        if (req != null) {
            System.out.println("Found request: " + req.getTitle());
        } else {
            System.out.println("Request not found");
        }
    }
}