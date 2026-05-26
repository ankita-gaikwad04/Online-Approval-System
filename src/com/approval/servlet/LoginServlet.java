package com.approval.servlet;

import com.approval.dao.UserDAO;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO = new UserDAO();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User user = userDAO.authenticate(email, password);
		System.out.println("=== LOGIN DEBUG ===");
        System.out.println("Email: " + email);
       System.out.println("User found: " + (user != null));
if (user != null) {
    System.out.println("Role: " + user.getRole());
    System.out.println("Redirecting to: " + user.getRole().toLowerCase() + "/dashboard.jsp");
}
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("user", user);
            
            // Redirect based on role
            switch(user.getRole()) {
                case "Admin":
                    response.sendRedirect("admin/dashboard.jsp");
                    break;
                case "Principal":
                    response.sendRedirect("principal/dashboard.jsp");
                    break;
                case "Vice Principal":
                    response.sendRedirect("vp/dashboard.jsp");
                    break;
                case "HOD":
                    response.sendRedirect("hod/dashboard.jsp");
				
                    break;
                default:
                    response.sendRedirect("teacher/dashboard.jsp");
            }
        } else {
            request.setAttribute("error", "Invalid email or password");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("login.jsp");
    }
}