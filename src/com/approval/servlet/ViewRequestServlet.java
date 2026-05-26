package com.approval.servlet;

import com.approval.dao.RequestDAO;
import com.approval.model.Request;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/view-request")
public class ViewRequestServlet extends HttpServlet {
    private RequestDAO requestDAO = new RequestDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        User user = (User) session.getAttribute("user");
        
        // Get request ID from URL
        String requestIdParam = request.getParameter("id");
        if (requestIdParam == null || requestIdParam.isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
            return;
        }
        
        try {
            int requestId = Integer.parseInt(requestIdParam);
            
            // Fetch request details
            Request req = requestDAO.getRequestById(requestId);
            
            if (req == null) {
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
                return;
            }
            
            // Check if user has permission to view this request
            boolean hasPermission = false;
            
            if (user.isAdmin() || user.isPrincipal() || user.isVP()) {
                // Admin, Principal, VP can view all requests
                hasPermission = true;
            } else if (user.isHOD()) {
                // HOD can view requests from their department
                hasPermission = user.getDepartment().equals(req.getHodDepartment());
            } else if (user.isTeacher()) {
                // Teacher can only view their own requests
                hasPermission = (req.getSubmittedBy() == user.getUserId());
            }
            
            if (!hasPermission) {
                response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
                return;
            }
            
            // Set request attribute and forward to view page
            request.setAttribute("request", req);
            request.getRequestDispatcher("/viewRequest.jsp").forward(request, response);
            
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/dashboard.jsp");
        }
    }
}