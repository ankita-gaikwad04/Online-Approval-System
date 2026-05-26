package com.approval.servlet;

import com.approval.dao.UserDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/admin/add-user")
public class AddUserServlet extends HttpServlet {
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
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String fullName = request.getParameter("fullName");
        String department = request.getParameter("department");
        String role = request.getParameter("role");
        
        // Validate
        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            fullName == null || fullName.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            
            session.setAttribute("message", "All fields are required!");
            session.setAttribute("messageType", "error");
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            return;
        }
        
        // Check if email already exists
        if (userDAO.isEmailExists(email)) {
            session.setAttribute("message", "Email already exists!");
            session.setAttribute("messageType", "error");
            response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
            return;
        }
        
        User newUser = new User();
        newUser.setEmail(email);
        newUser.setFullName(fullName);
        newUser.setDepartment(department);
        newUser.setRole(role);
        newUser.setActive(true);
        
        boolean success = userDAO.addUser(newUser, password);
        
        if (success) {
            session.setAttribute("message", "User added successfully!");
            session.setAttribute("messageType", "success");
        } else {
            session.setAttribute("message", "Failed to add user!");
            session.setAttribute("messageType", "error");
        }
        
        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
    }
}