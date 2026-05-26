package com.approval.servlet;

import com.approval.dao.RequestDAO;
import com.approval.dao.OTPDAO;
import com.approval.model.User;
import com.approval.util.EmailUtil;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;



@WebServlet("/approve-request")
public class ApproveRequestServlet extends HttpServlet {
    private RequestDAO requestDAO = new RequestDAO();
    private OTPDAO otpDAO = new OTPDAO();
    private EmailUtil emailUtil = new EmailUtil();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String requestIdParam = request.getParameter("id");
        
        if (requestIdParam == null || requestIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }
        
        // Check if user has active OTP session (within 15 minutes)
// Use user-specific session attributes
Boolean otpVerified = (Boolean) session.getAttribute("otp_verified_" + user.getUserId());
Long otpVerifiedAt = (Long) session.getAttribute("otp_verified_at_" + user.getUserId());

System.out.println("=== OTP DEBUG ===");
System.out.println("User: " + user.getEmail() + " (" + user.getRole() + ")");
System.out.println("Session ID: " + session.getId());
System.out.println("otpVerified: " + otpVerified);
System.out.println("otpVerifiedAt: " + otpVerifiedAt);

boolean hasActiveOTPSession = false;

if (otpVerified != null && otpVerified && otpVerifiedAt != null) {
    // Check if 15 minutes haven't passed
    long currentTime = System.currentTimeMillis();
    long timeDiff = currentTime - otpVerifiedAt;
    long fifteenMinutesInMs = 15 * 60 * 1000; // 15 minutes in milliseconds
    
    System.out.println("Time difference: " + (timeDiff/1000) + " seconds");
    
    if (timeDiff < fifteenMinutesInMs) {
        hasActiveOTPSession = true;
        System.out.println("✅ Active OTP session found for user: " + user.getEmail());
    } else {
        // Session expired
        session.removeAttribute("otp_verified_" + user.getUserId());
        session.removeAttribute("otp_verified_at_" + user.getUserId());
        System.out.println("⏰ OTP session expired for user: " + user.getEmail());
    }
} else {
    System.out.println("❌ No active OTP session found");
}
        
        if (hasActiveOTPSession) {
            // Active session - approve directly without OTP
            try {
                int requestId = Integer.parseInt(requestIdParam);
                boolean success = requestDAO.approveRequest(requestId, user.getUserId(), user.getRole());
                
                if (success) {
                    session.setAttribute("message", "Request approved successfully!");
                    session.setAttribute("messageType", "success");
                    System.out.println("✅ Request #" + requestId + " approved by " + user.getEmail());
                } else {
                    session.setAttribute("message", "Failed to approve request!");
                    session.setAttribute("messageType", "error");
                }
            } catch (NumberFormatException e) {
                session.setAttribute("message", "Invalid request ID!");
                session.setAttribute("messageType", "error");
            }
            
            response.sendRedirect(request.getContextPath() + getDashboardUrl(user));
            
        } else {
            // No active session - need OTP verification
            try {
                // Generate OTP
                String otp = otpDAO.generateOTP();
                
                // Save OTP session in database
                boolean otpSaved = otpDAO.createOTPSession(user.getUserId(), otp);
                
                if (!otpSaved) {
                    session.setAttribute("message", "Error generating OTP. Please try again.");
                    session.setAttribute("messageType", "error");
                    response.sendRedirect(request.getContextPath() + getDashboardUrl(user));
                    return;
                }
                
                // Send OTP via email
                boolean emailSent = emailUtil.sendOTPEmail(user.getEmail(), user.getFullName(), otp);
                
                if (!emailSent) {
                    session.setAttribute("message", "Failed to send OTP email. Check email configuration.");
                    session.setAttribute("messageType", "error");
                    response.sendRedirect(request.getContextPath() + getDashboardUrl(user));
                    return;
                }
                
                System.out.println("📧 OTP sent to: " + user.getEmail() + " for request #" + requestIdParam);
                
                // Store requestId in session to process after OTP verification
                session.setAttribute("pendingApprovalId", requestIdParam);
                
                // Redirect to OTP verification page
                response.sendRedirect(request.getContextPath() + "/verify-otp");
                
            } catch (Exception e) {
                e.printStackTrace();
                session.setAttribute("message", "Error: " + e.getMessage());
                session.setAttribute("messageType", "error");
                response.sendRedirect(request.getContextPath() + getDashboardUrl(user));
            }
        }
    }
    
    private String getDashboardUrl(User user) {
        switch(user.getRole()) {
            case "Teacher":
                return "/teacher/dashboard.jsp";
            case "HOD":
                return "/hod/dashboard.jsp";
            case "Vice Principal":
                return "/vp/dashboard.jsp";
            case "Principal":
                return "/principal/dashboard.jsp";
            case "Admin":
                return "/admin/dashboard.jsp";
            default:
                return "/dashboard.jsp";
        }
    }
}