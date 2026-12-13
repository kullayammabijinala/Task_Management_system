
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Login User</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: Arial, sans-serif;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    background: linear-gradient(135deg,
        #667eea, #764ba2, #f093fb);
    overflow: hidden;
    padding: 20px;
}

/* Floating Flowers */
.flower {
    position: fixed;
    font-size: 35px;
    animation: float 6s ease-in-out infinite;
    opacity: 0.8;
    pointer-events: none;
}

.flower:nth-child(1) {
    top: 10%;
    left: 10%;
}

.flower:nth-child(2) {
    top: 25%;
    right: 10%;
    animation-delay: 1s;
}

.flower:nth-child(3) {
    bottom: 15%;
    left: 8%;
    animation-delay: 2s;
}

.flower:nth-child(4) {
    bottom: 12%;
    right: 12%;
    animation-delay: 3s;
}

@keyframes float {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
    }

    50% {
        transform: translateY(-25px) rotate(15deg);
    }
}

/* Login Card */
.login-container {
    width: 100%;
    max-width: 400px;
    background: rgba(255, 255, 255, 0.96);
    padding: 40px 35px;
    border-radius: 22px;
    box-shadow: 0 15px 40px rgba(0, 0, 0, 0.2);
    position: relative;
    z-index: 1;
}

/* Header */
.header {
    text-align: center;
    margin-bottom: 35px;
}

.header h1 {
    font-size: 30px;
    color: #764ba2;
    margin-bottom: 12px;
}

.header p {
    color: #888;
    font-size: 14px;
}

/* Form Fields */
.form-group {
    margin-bottom: 23px;
}

.form-group label {
    display: block;
    margin-bottom: 9px;
    color: #55415f;
    font-weight: bold;
    font-size: 15px;
}

.form-group input {
    width: 100%;
    padding: 14px;
    border: 2px solid #ead5f3;
    border-radius: 12px;
    outline: none;
    font-size: 15px;
    background: #fffaff;
    transition: 0.3s;
}

.form-group input:focus {
    border-color: #b44bc4;
    box-shadow: 0 0 8px rgba(180, 75, 196, 0.2);
}

/* Login Button */
.login-btn {
    width: 100%;
    padding: 15px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg,
        #f093fb, #764ba2);
    color: white;
    font-size: 17px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}

.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 8px 18px rgba(118, 75, 162, 0.3);
}

/* Footer */
.footer {
    text-align: center;
    margin-top: 28px;
    font-size: 14px;
    color: #777;
}

.footer a {
    color: #a044a9;
    font-weight: bold;
    text-decoration: none;
}

.footer a:hover {
    text-decoration: underline;
}

/* Responsive */
@media(max-width: 480px) {
    .login-container {
        padding: 30px 25px;
    }

    .header h1 {
        font-size: 26px;
    }
}
</style>

</head>

<body>

<!-- Flower Decorations -->
<div class="flower">&#127800;</div>
<div class="flower">&#127800;</div>
<div class="flower">&#127802;</div>
<div class="flower">&#127799;</div>

<div class="login-container">

    <div class="header">
        <h1>Welcome Back!</h1>
        <p>Login to continue your journey</p>
    </div>

    <form action="login" method="post">

        <div class="form-group">
            <label>Email Address</label>
            <input type="email"
                   name="email"
                   placeholder="Enter your email"
                   required>
        </div>

        <div class="form-group">
            <label>Password</label>
            <input type="password"
                   name="password"
                   placeholder="Enter your password"
                   required>
        </div>

        <button type="submit" class="login-btn">
            Login Now
        </button>

    </form>

    <div class="footer">
        Don't have an account?
        <a href="register.jsp">Register Now</a>
    </div>

</div>

</body>
</html>
