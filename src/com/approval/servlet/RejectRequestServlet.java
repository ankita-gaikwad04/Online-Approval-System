package com.approval.servlet;

import com.approval.dao.RequestDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/reject-request")
public class RejectRequestServlet extends HttpServlet {
    private RequestDAO requestDAO = new RequestDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        // Get request ID and reason from form
        String requestIdParam = request.getParameter("id");
        String reason = request.getParameter("reason");
        
        if (requestIdParam == null || requestIdParam.isEmpty()) {
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        if (reason == null || reason.trim().isEmpty()) {
            reason = "No reason provided";
        }
        
        try {
            int requestId = Integer.parseInt(requestIdParam);
            
            // Reject the request
            boolean success = requestDAO.rejectRequest(requestId, user.getUserId(), reason);
            
            if (success) {
                session.setAttribute("message", "Request rejected successfully!");
                session.setAttribute("messageType", "success");
            } else {
                session.setAttribute("message", "Failed to reject request.");
                session.setAttribute("messageType", "error");
            }
            
            // Redirect back to appropriate dashboard
            redirectToDashboard(user, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect("dashboard.jsp");
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Show rejection form
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String requestId = request.getParameter("id");
        if (requestId == null || requestId.isEmpty()) {
            response.sendRedirect("dashboard.jsp");
            return;
        }
        
        request.setAttribute("requestId", requestId);
        request.getRequestDispatcher("reject-form.jsp").forward(request, response);
    }
    
    private void redirectToDashboard(User user, HttpServletResponse response) 
            throws IOException {
        switch(user.getRole()) {
            case "HOD":
                response.sendRedirect("hod/dashboard.jsp");
                break;
            case "Vice Principal":
                response.sendRedirect("vp/dashboard.jsp");
                break;
            case "Principal":
                response.sendRedirect("principal/dashboard.jsp");
                break;
            default:
                response.sendRedirect("dashboard.jsp");
        }
    }
}