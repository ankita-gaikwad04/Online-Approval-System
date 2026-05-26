package com.approval.servlet;

import com.approval.dao.UserDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/edit-user")
public class EditUserServlet extends HttpServlet {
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
        String email = request.getParameter("email");
        String fullName = request.getParameter("fullName");
        String department = request.getParameter("department");
        String role = request.getParameter("role");
        boolean isActive = request.getParameter("isActive") != null;
        
        User user = new User();
        user.setUserId(userId);
        user.setEmail(email);
        user.setFullName(fullName);
        user.setDepartment(department);
        user.setRole(role);
        user.setActive(isActive);
        
        boolean success = userDAO.updateUser(user);
        
        if (success) {
            session.setAttribute("message", "User updated successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to update user!");
            session.setAttribute("messageType", "error");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    }
}