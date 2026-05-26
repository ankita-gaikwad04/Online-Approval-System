package com.approval.servlet;

import com.approval.dao.UserDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/reset-password")
public class ResetUserServlet extends HttpServlet {  // Changed from ResetPasswordServlet to ResetUserServlet
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User admin = (User) session.getAttribute("user");
        if (!"Admin".equals(admin.getRole())) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }
        
        int userId = Integer.parseInt(request.getParameter("userId"));
        String newPassword = request.getParameter("newPassword");
        
        boolean success = userDAO.resetPassword(userId, newPassword);
        
        if (success) {
            session.setAttribute("message", "Password reset successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to reset password!");
            session.setAttribute("messageType", "error");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    }
}