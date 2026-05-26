package com.approval.servlet;

import com.approval.dao.UserDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/delete-user")
public class DeleteUserServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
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
        
        int userId = Integer.parseInt(request.getParameter("id"));
        String action = request.getParameter("action");
        
        boolean success = false;
        
        if ("deactivate".equals(action)) {
            success = userDAO.deactivateUser(userId);
        } else if ("activate".equals(action)) {
            success = userDAO.activateUser(userId);
        } else if ("delete".equals(action)) {
            success = userDAO.deleteUser(userId);
        }
        
        if (success) {
            session.setAttribute("message", "User " + action + "d successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to " + action + " user!");
            session.setAttribute("messageType", "error");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    }
}