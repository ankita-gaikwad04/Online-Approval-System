package com.approval.servlet;

import com.approval.dao.OTPDAO;
import com.approval.dao.RequestDAO;
import com.approval.model.User;
import com.approval.util.EmailUtil;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/verify-otp")
public class OTPVerificationServlet extends HttpServlet {
    private OTPDAO otpDAO = new OTPDAO();
    private RequestDAO requestDAO = new RequestDAO();
    private EmailUtil emailUtil = new EmailUtil();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Show OTP verification page
        request.getRequestDispatcher("verifyOTP.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        String enteredOTP = request.getParameter("otp");
        String requestIdParam = request.getParameter("requestId");
        
        if (enteredOTP == null || enteredOTP.isEmpty()) {
            request.setAttribute("error", "OTP is required");
            request.getRequestDispatcher("verifyOTP.jsp").forward(request, response);
            return;
        }
        
        // Verify OTP
        boolean valid = otpDAO.verifyOTP(user.getUserId(), enteredOTP);
        
        if (valid) {
            // OTP verified - mark THIS USER's session as authenticated for approvals
            session.setAttribute("otp_verified_" + user.getUserId(), true);
            session.setAttribute("otp_verified_at_" + user.getUserId(), System.currentTimeMillis());
            
            System.out.println("✅ OTP verified for user: " + user.getEmail() + " (ID: " + user.getUserId() + ")");
            
            // If there's a pending approval, process it
            if (requestIdParam != null && !requestIdParam.isEmpty()) {
                try {
                    int requestId = Integer.parseInt(requestIdParam);
                    boolean approved = requestDAO.approveRequest(requestId, user.getUserId(), user.getRole());
                    
                    if (approved) {
                        session.setAttribute("message", "Request approved successfully!");
                        session.setAttribute("messageType", "success");
                        System.out.println("✅ Request #" + requestId + " approved after OTP");
                    } else {
                        session.setAttribute("message", "Failed to approve request!");
                        session.setAttribute("messageType", "error");
                        System.out.println("❌ Failed to approve request #" + requestId);
                    }
                } catch (NumberFormatException e) {
                    session.setAttribute("message", "Invalid request ID!");
                    session.setAttribute("messageType", "error");
                }
            }
            
            // Redirect to dashboard
            response.sendRedirect(getDashboardUrl(user));
            
        } else {
            System.out.println("❌ Invalid OTP entered for user: " + user.getEmail());
            request.setAttribute("error", "Invalid or expired OTP");
            request.setAttribute("requestId", requestIdParam);
            request.getRequestDispatcher("verifyOTP.jsp").forward(request, response);
        }
    }
    
    private String getDashboardUrl(User user) {
        switch(user.getRole()) {
            case "Teacher":
                return "teacher/dashboard.jsp";
            case "HOD":
                return "hod/dashboard.jsp";
            case "Vice Principal":
                return "vp/dashboard.jsp";
            case "Principal":
                return "principal/dashboard.jsp";
            case "Admin":
                return "admin/dashboard.jsp";
            default:
                return "dashboard.jsp";
        }
    }
}