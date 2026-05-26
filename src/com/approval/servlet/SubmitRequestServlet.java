package com.approval.servlet;

import com.approval.dao.RequestDAO;
import com.approval.model.Request;
import com.approval.model.User;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/submit-request")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024, // 1 MB
    maxFileSize = 1024 * 1024 * 10,   // 10 MB
    maxRequestSize = 1024 * 1024 * 15  // 15 MB
)
public class SubmitRequestServlet extends HttpServlet {
    private RequestDAO requestDAO = new RequestDAO();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Forward to the request form
        request.getRequestDispatcher("submitRequest.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check if user is logged in
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        User currentUser = (User) session.getAttribute("user");
        
        try {
            // Create new request object
            Request newRequest = new Request();
            
            // Basic Information
            String requestType = request.getParameter("requestType");
            newRequest.setRequestType(requestType);
            newRequest.setTitle(request.getParameter("title"));
            newRequest.setDescription(request.getParameter("description"));
            
            // Submitter Information
            newRequest.setSubmittedBy(currentUser.getUserId());
            newRequest.setSubmittedByName(currentUser.getFullName());
            newRequest.setSubmittedByRole(currentUser.getRole());
            newRequest.setSubmittedByDepartment(currentUser.getDepartment());
            
            // Priority
            String priority = request.getParameter("priority");
            if (priority != null && !priority.isEmpty()) {
                newRequest.setPriority(priority);
            } else {
                newRequest.setPriority("Normal");
            }
            
            // Handle different request types
            if ("Leave".equals(requestType)) {
                // Parse dates
                String fromDateStr = request.getParameter("fromDate");
                String toDateStr = request.getParameter("toDate");
                
                if (fromDateStr != null && !fromDateStr.isEmpty()) {
                    LocalDate fromDate = LocalDate.parse(fromDateStr);
                    newRequest.setFromDate(fromDate);
                }
                
                if (toDateStr != null && !toDateStr.isEmpty()) {
                    LocalDate toDate = LocalDate.parse(toDateStr);
                    newRequest.setToDate(toDate);
                    
                    // Calculate duration if both dates are present
                    if (newRequest.getFromDate() != null) {
                        long days = ChronoUnit.DAYS.between(newRequest.getFromDate(), toDate) + 1;
                        newRequest.setDurationDays((int) days);
                    }
                }
            }
            
            else if ("Equipment".equals(requestType) || "Budget".equals(requestType)) {
                // Parse financial fields
                String amountStr = request.getParameter("estimatedAmount");
                if (amountStr != null && !amountStr.isEmpty()) {
                    newRequest.setEstimatedAmount(new BigDecimal(amountStr));
                }
                
                String quantityStr = request.getParameter("quantity");
                if (quantityStr != null && !quantityStr.isEmpty()) {
                    newRequest.setQuantity(Integer.parseInt(quantityStr));
                }
            }
            
            else if ("Travel".equals(requestType)) {
                newRequest.setDestination(request.getParameter("destination"));
                newRequest.setTravelMode(request.getParameter("travelMode"));
                
                // Parse dates for travel
                String fromDateStr = request.getParameter("fromDate");
                String toDateStr = request.getParameter("toDate");
                
                if (fromDateStr != null && !fromDateStr.isEmpty()) {
                    newRequest.setFromDate(LocalDate.parse(fromDateStr));
                }
                
                if (toDateStr != null && !toDateStr.isEmpty()) {
                    newRequest.setToDate(LocalDate.parse(toDateStr));
                }
                
                // Parse amount
                String amountStr = request.getParameter("estimatedAmount");
                if (amountStr != null && !amountStr.isEmpty()) {
                    newRequest.setEstimatedAmount(new BigDecimal(amountStr));
                }
            }
            
            // Handle file upload (optional)
            Part filePart = request.getPart("attachment");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = System.currentTimeMillis() + "_" + filePart.getSubmittedFileName();
                String uploadPath = getServletContext().getRealPath("") + "uploads" + java.io.File.separator + fileName;
                java.io.File uploadDir = new java.io.File(getServletContext().getRealPath("") + "uploads");
                if (!uploadDir.exists()) uploadDir.mkdir();
                
                filePart.write(uploadPath);
                newRequest.setAttachmentPath("uploads/" + fileName);
            }
            
            // Set approval routing based on submitter's role
            String hodDepartment = request.getParameter("hodDepartment");
            if (hodDepartment != null && !hodDepartment.isEmpty()) {
                newRequest.setHodDepartment(hodDepartment);
            } else {
                // Default to submitter's department
                newRequest.setHodDepartment(currentUser.getDepartment());
            }
            
            // Set current level and status based on who is submitting
            if (currentUser.isTeacher()) {
                newRequest.setCurrentLevel("HOD");
                newRequest.setStatus("Pending HOD");
            } else if (currentUser.isHOD()) {
                newRequest.setCurrentLevel("VP");
                newRequest.setStatus("Pending VP");
            } else if (currentUser.isVP()) {
                newRequest.setCurrentLevel("Principal");
                newRequest.setStatus("Pending Principal");
            } else {
                // Others cannot submit requests (should be handled in JSP)
                response.sendRedirect("dashboard.jsp");
                return;
            }
            
            // Save the request
boolean success = requestDAO.submitRequest(newRequest);

if (success) {
    // Create notification for next approver
    createNotificationForNextApprover(newRequest, currentUser);
    
    // Redirect to dashboard with success message
    session.setAttribute("message", "Request submitted successfully!");
    session.setAttribute("messageType", "success");
    
    // Redirect to role-specific dashboard
    String role = currentUser.getRole();
    switch(role) {
        case "Teacher":
            response.sendRedirect("teacher/dashboard.jsp");
            break;
        case "HOD":
            response.sendRedirect("hod/dashboard.jsp");
            break;
        case "Vice Principal":
            response.sendRedirect("vp/dashboard.jsp");
            break;
        case "Principal":
            response.sendRedirect("principal/dashboard.jsp");
            break;
        case "Admin":
            response.sendRedirect("admin/dashboard.jsp");
            break;
        default:
            response.sendRedirect("dashboard.jsp");
    }
} else {
    // Handle error
    request.setAttribute("error", "Failed to submit request. Please try again.");
    request.getRequestDispatcher("submitRequest.jsp").forward(request, response);
}
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("submitRequest.jsp").forward(request, response);
        }
    }
    
    private void createNotificationForNextApprover(Request request, User submitter) {
        // This will be implemented with NotificationDAO
        // For now, just print to console
        System.out.println("🔔 Notification: Request " + request.getRequestId() + 
                           " submitted by " + submitter.getFullName() + 
                           " is pending at " + request.getCurrentLevel() + " level");
        
        // In real implementation, we would:
        // 1. Find the next approver(s)
        // 2. Insert notification in database
        // 3. Possibly send email
    }
}