<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Success - FoodieExpress</title>
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/success.css' />">
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f8f9fa;
            margin: 0;
            padding: 0;
        }
        .success-container {
            text-align: center;
            background: #fff;
            margin: 80px auto;
            padding: 30px;
            max-width: 500px;
            border-radius: 12px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
        }
        h2 {
            color: #28a745;
        }
        p {
            font-size: 16px;
            color: #333;
        }
        .btn {
            display: inline-block;
            margin: 10px;
            padding: 12px 20px;
            background: #007bff;
            color: #fff;
            text-decoration: none;
            font-weight: bold;
            border-radius: 6px;
            transition: 0.3s;
        }
        .btn:hover {
            background: #0056b3;
        }
        .btn-track {
            background: #17a2b8;
        }
        .btn-track:hover {
            background: #117a8b;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <h2>✅ Order Placed Successfully!</h2>
        <p>${message}</p>

        <c:if test="${not empty order}">
            <p><strong>Order ID:</strong> ${order.id}</p>
            <p><strong>Customer:</strong> ${customer.name}</p>
        </c:if>

        <!-- Buttons -->
        <a href="${pageContext.request.contextPath}/home" class="btn">Back to Home</a>
        <c:if test="${not empty order}">
    </div>
</body>
</html>