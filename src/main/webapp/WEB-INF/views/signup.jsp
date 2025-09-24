<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - FoodieExpress</title>
    <style>
        body {
            background: #f8f9fa;
            font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }

        .signup-container {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 90vh;
        }

        .signup-box {
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            width: 380px;
            text-align: center;
        }

        .signup-box h2 {
            margin-bottom: 15px;
            color: #333;
        }

        .signup-box p {
            margin-bottom: 20px;
            color: #666;
        }

        .form-group {
            text-align: left;
            margin-bottom: 15px;
        }

        .form-group label {
            font-weight: 500;
            color: #444;
            display: block;
            margin-bottom: 6px;
        }

        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            transition: 0.3s;
        }

        .form-group input:focus {
            border-color: #28a745;
            outline: none;
        }

        .btn-signup {
            width: 100%;
            padding: 12px;
            background: #ff4d4d;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 10px;
            transition: 0.3s;
        }

        .btn-signup:hover {
            background: #e60000;
        }

        .login-link {
            margin-top: 15px;
            font-size: 14px;
            color: #444;
        }

        .login-link a {
            color: #ff4d4d;
            text-decoration: none;
        }

        .login-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="signup-container">
        <div class="signup-box">
            <h2>Create Account</h2>
            <p>Join FoodieExpress and order your favorite meals 🍔🍕</p>

            <!-- Show error/success -->
            <c:if test="${not empty error}">
                <p style="color:red;">${error}</p>
            </c:if>
            <c:if test="${not empty message}">
                <p style="color:green;">${message}</p>
            </c:if>

            <!-- Corrected action and fields -->
            <form action="${pageContext.request.contextPath}/signup" method="post">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" placeholder="Enter your full name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" placeholder="Enter your email" required>
                </div>

                <div class="form-group">
                    <label for="number">Mobile Number</label>
                    <input type="text" id="number" name="number" placeholder="Enter your mobile number" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn-signup">Sign Up</button>
            </form>

            <p class="login-link">Already have an account? 
               <a href="${pageContext.request.contextPath}/login">Login</a>
            </p>
        </div>
    </div>

</body>
</html>