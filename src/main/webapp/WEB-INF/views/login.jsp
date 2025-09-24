<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login - FoodieExpress</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/login.css">
</head>
<body>

<section class="login-container">
    <div class="login-box">
        <h2>Welcome Back!</h2>
        <p>Login to continue ordering delicious food 🍔🍕</p>

        <!-- Show error/success -->
        <c:if test="${not empty error}">
            <p style="color:red;">${error}</p>
        </c:if>
        <c:if test="${not empty message}">
            <p style="color:green;">${message}</p>
        </c:if>

        <!-- CORRECT ACTION: post to /login -->
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label>Email:</label>
                <input type="text" name="email" required />
            </div>

            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" required />
            </div>

            <button type="submit" class="btn-login">Login</button>
        </form>

        <p class="signup-link">Don’t have an account?
            <a href="${pageContext.request.contextPath}/signup">Sign Up</a>
        </p>
    </div>
</section>

</body>
</html>