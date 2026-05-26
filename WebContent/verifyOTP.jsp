<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Verify OTP - Approval System</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .container {
            max-width: 400px;
            width: 100%;
        }
        
        .glass-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 35px rgba(0, 0, 0, 0.2);
            padding: 40px;
        }
        
        h2 {
            color: #333;
            margin-bottom: 10px;
        }
        
        .subtitle {
            color: #666;
            font-size: 14px;
            margin-bottom: 30px;
        }
        
        .otp-input {
            width: 100%;
            padding: 15px;
            font-size: 24px;
            text-align: center;
            letter-spacing: 8px;
            border: 2px solid #e0e0e0;
            border-radius: 10px;
            margin-bottom: 20px;
        }
        
        .otp-input:focus {
            outline: none;
            border-color: #667eea;
        }
        
        .btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            font-size: 16px;
        }
        
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.3);
        }
        
        .error {
            background: #fee2e2;
            color: #dc2626;
            padding: 12px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
        }
        
        .info {
            background: #e0f2fe;
            color: #0369a1;
            padding: 15px;
            border-radius: 10px;
            margin-top: 20px;
            font-size: 14px;
        }
        
        .resend {
            text-align: center;
            margin-top: 20px;
        }
        
        .resend a {
            color: #667eea;
            text-decoration: none;
            cursor: pointer;
        }
        
        .resend a:hover {
            text-decoration: underline;
        }
        
        #resendMessage {
            margin-top: 10px;
            font-size: 14px;
            text-align: center;
            min-height: 20px;
        }
        
        .success-message {
            color: #10b981;
        }
        
        .error-message {
            color: #dc2626;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="glass-card">
            <h2><i class="fas fa-shield-alt"></i> OTP Verification</h2>
            <div class="subtitle">Enter the 6-digit code sent to your email</div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="verify-otp" method="post">
                <input type="hidden" name="requestId" value="<%= request.getAttribute("requestId") != null ? request.getAttribute("requestId") : "" %>">
                <input type="text" name="otp" class="otp-input" maxlength="6" placeholder="••••••" required>
                <button type="submit" class="btn">Verify OTP</button>
            </form>
            
            <div class="info">
                <i class="fas fa-clock"></i> 
                This OTP is valid for 15 minutes. Your approval session will remain active for 15 minutes after verification.
            </div>
            
            <div class="resend">
                <a href="#" onclick="resendOTP()"><i class="fas fa-redo-alt"></i> Resend OTP</a>
            </div>
            
            <div id="resendMessage"></div>
        </div>
    </div>

    <script>
    function resendOTP() {
        // Disable the link to prevent multiple clicks
        var resendLink = document.querySelector('.resend a');
        resendLink.style.pointerEvents = 'none';
        resendLink.style.opacity = '0.5';
        
        // Show loading message
        document.getElementById('resendMessage').innerHTML = 'Sending...';
        document.getElementById('resendMessage').className = '';
        
        fetch('${pageContext.request.contextPath}/resend-otp')
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    document.getElementById('resendMessage').innerHTML = '✅ OTP resent successfully! Please check your email.';
                    document.getElementById('resendMessage').className = 'success-message';
                } else {
                    document.getElementById('resendMessage').innerHTML = '❌ Failed to resend OTP: ' + data.message;
                    document.getElementById('resendMessage').className = 'error-message';
                }
            })
            .catch(error => {
                document.getElementById('resendMessage').innerHTML = '❌ Error resending OTP';
                document.getElementById('resendMessage').className = 'error-message';
                console.error('Error:', error);
            })
            .finally(() => {
                // Re-enable the link after 3 seconds
                setTimeout(function() {
                    resendLink.style.pointerEvents = 'auto';
                    resendLink.style.opacity = '1';
                }, 3000);
            });
    }
    </script>
</body>
</html>