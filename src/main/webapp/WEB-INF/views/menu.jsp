<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>${restaurant.name} - Menu</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #fff3e0;
            margin: 0;
            padding: 20px;
        }
        .menu-container {
            max-width: 800px;
            margin: auto;
        }
        h1 {
            text-align: center;
            color: #d84315;
            margin-bottom: 30px;
        }
        .menu-item {
            background: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .menu-item-name {
            font-size: 20px;
            font-weight: bold;
        }
        .menu-item-price {
            font-size: 18px;
            color: #388e3c;
        }
        .btn-add {
            background: #f44336;
            color: white;
            padding: 8px 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .btn-add:hover {
            background: #d32f2f;
        }
    </style>
</head>
<body>
    <div class="menu-container">
        <h1>${restaurant.name} - Menu</h1>
        
        <c:forEach var="item" items="${menuItems}">
            <div class="menu-item">
                <div>
                    <div class="menu-item-name">${item.name}</div>
                    <div class="menu-item-price">₹ ${item.price}</div>
                </div>
                <!-- Add to Cart form -->
                <form action="${pageContext.request.contextPath}/addItem" method="post">
                    <input type="hidden" name="productName" value="${item.name}">
                    <input type="hidden" name="price" value="${item.price}">
                    <input type="number" name="quantity" value="1" min="1" style="width:50px;">
                    <button type="submit" class="btn-add">Add to Cart</button>
                </form>
            </div>
        </c:forEach>
        
    </div>
</body>
</html>