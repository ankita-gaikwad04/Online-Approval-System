package com.approval.servlet;

import com.approval.dao.OTPDAO;
import com.approval.model.User;
import com.approval.util.EmailUtil;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/resend-otp")
public class ResendOTPServlet extends HttpServlet {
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
        
        try {
            // Generate new OTP
            String newOtp = otpDAO.generateOTP();
            
            // Save new OTP in database (invalidate old one)
            otpDAO.invalidateUserOTPs(user.getUserId());
            boolean otpSaved = otpDAO.createOTPSession(user.getUserId(), newOtp);
            
            if (!otpSaved) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to generate OTP\"}");
                return;
            }
            
            // Send new OTP via email
            boolean emailSent = emailUtil.sendOTPEmail(user.getEmail(), user.getFullName(), newOtp);
            
            if (emailSent) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"OTP resent successfully\"}");
                System.out.println("📧 OTP resent to: " + user.getEmail());
            } else {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to send OTP email\"}");
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.getWriter().write("{\"success\": false, \"message\": \"Error: " + e.getMessage() + "\"}");
        }
    }
}