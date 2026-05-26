package com.approval.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class EmailUtil {
    
    private static final String SMTP_HOST = "smtp.gmail.com";
    private static final String SMTP_PORT = "587";
    private static final String EMAIL_USERNAME = "Fc.otpSystem@gmail.com";
    private static final String EMAIL_PASSWORD = "nxzmwyquvqfpvhfv";
    
    public boolean sendOTPEmail(String toEmail, String userName, String otpCode) {
        
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", SMTP_HOST);
        props.put("mail.smtp.port", SMTP_PORT);
        
        Session session = Session.getInstance(props, new Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(EMAIL_USERNAME, EMAIL_PASSWORD);
            }
        });
        
        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(EMAIL_USERNAME));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("OTP for Request Approval - Approval System");
            
            String htmlContent = "<h2>Hello " + userName + ",</h2>"
                    + "<p>Your OTP for request approval is: <strong>" + otpCode + "</strong></p>"
                    + "<p>This OTP is valid for 15 minutes.</p>"
                    + "<p>Thank you,<br>Approval System</p>";
            
            message.setContent(htmlContent, "text/html");
            Transport.send(message);
            
            System.out.println("OTP sent to: " + toEmail);
            return true;
            
        } catch (MessagingException e) {
            e.printStackTrace();
            return false;
        }
    }
}