<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
    /* Styling to center the form and make it look modern */
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f9;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .login-container {
        background: white;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        width: 300px;
    }
    h2 { text-align: center; color: #333; }
    .input-group { margin-bottom: 15px; }
    .input-group label { display: block; margin-bottom: 5px; color: #666; }
    .input-group input { 
        width: 100%; 
        padding: 10px; 
        border: 1px solid #ddd; 
        border-radius: 5px; 
        box-sizing: border-box; 
    }
    .login-button {
        width: 100%;
        padding: 10px;
        background-color: #007bff;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
    }
    .login-button:hover { background-color: #0056b3; }
    .footer-text { text-align: center; font-size: 12px; margin-top: 15px; }
    /* Toast styling */
.toast {
    visibility: hidden;
    min-width: 250px;
    background-color: #ef4444;
    color: white;
    text-align: center;
    border-radius: 8px;
    padding: 12px;
    position: fixed;
    top: 20px;
    right: 20px;
    z-index: 100;
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
    transition: visibility 0s, opacity 0.5s linear;
    opacity: 0;
}

.toast.show {
    visibility: visible;
    opacity: 1;
}
</style>
</head>
<body>

<div class="login-container">
  <form class="login-form" action="login" method="POST">
    <h2>Login</h2>
    
    <div class="input-group">
      <label for="username">Username</label>
      <input type="text" id="username" name="username" required>
    </div>
    
    <div class="input-group">
      <label for="password">Password</label>
      <input type="password" id="password" name="password" required>
    </div>
    
    <button type="submit" class="login-button">Sign In</button>
   
    <p class="footer-text">Don't have an account? <a href="signup.jsp">Sign up</a></p>
  </form>
</div>
<!-- Toast HTML -->
<div id="toast" class="toast">
    ${loginError}
</div>
<script>
window.onload = function() {
    var toast = document.getElementById("toast");
    // Show toast only if loginError exists
    if (toast.innerHTML.trim() !== "") {
        toast.classList.add("show");
        setTimeout(function(){ toast.classList.remove("show"); }, 3000);
    }
};
</script>
</body>
</html>