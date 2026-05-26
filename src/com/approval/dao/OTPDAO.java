package com.approval.dao;

import com.approval.model.OTPSession;
import com.approval.util.DBConnection;
import java.sql.*;
import java.util.Random;

public class OTPDAO {
    
    // Generate OTP
    public String generateOTP() {
        Random random = new Random();
        int otp = 100000 + random.nextInt(900000); // 6-digit OTP
        return String.valueOf(otp);
    }
    
    // Create new OTP session
    public boolean createOTPSession(int userId, String otpCode) {
        String sql = "INSERT INTO otp_sessions (user_id, otp_code, expires_at, is_active) " +
                     "VALUES (?, ?, DATE_ADD(NOW(), INTERVAL 15 MINUTE), TRUE)";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, otpCode);
            
            int result = pstmt.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Check if user has active session
    public boolean hasActiveSession(int userId) {
        String sql = "SELECT * FROM otp_sessions WHERE user_id = ? AND is_active = TRUE AND expires_at > NOW()";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Verify OTP
    public boolean verifyOTP(int userId, String enteredOTP) {
        String sql = "SELECT * FROM otp_sessions WHERE user_id = ? AND otp_code = ? AND is_active = TRUE AND expires_at > NOW()";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.setString(2, enteredOTP);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Mark this session as used (optional - can keep active for 15 min)
                // deactivateOtherSessions(userId);
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
    
    // Deactivate all other sessions for user
    public void deactivateOtherSessions(int userId) {
        String sql = "UPDATE otp_sessions SET is_active = FALSE WHERE user_id = ? AND is_active = TRUE";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
	// Invalidate all active OTPs for a user
public boolean invalidateUserOTPs(int userId) {
    String sql = "UPDATE otp_sessions SET is_active = FALSE WHERE user_id = ? AND is_active = TRUE";
    
    try (Connection conn = DBConnection.getConnection();
         PreparedStatement pstmt = conn.prepareStatement(sql)) {
        
        pstmt.setInt(1, userId);
        pstmt.executeUpdate();
        return true;
    } catch (SQLException e) {
        e.printStackTrace();
    }
    return false;
}
    // Invalidate session (logout or manual)
    public boolean invalidateSession(int userId) {
        String sql = "UPDATE otp_sessions SET is_active = FALSE WHERE user_id = ?";
        
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, userId);
            int result = pstmt.executeUpdate();
            return result > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}	