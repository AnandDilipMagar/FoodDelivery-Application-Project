<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <!-- Link to external CSS -->
    <link rel="stylesheet" type="text/css" href="<c:url value='/css/cart.css' />">
</head>
<body>
    <div class="cart-container">
        <h2>Your Cart</h2>

        <c:if test="${empty cartItems}">
            <p class="empty">Your cart is empty.</p>
        </c:if>

        <c:if test="${not empty cartItems}">
            <table>
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Quantity</th>
                        <th>Price (each)</th>
                        <th>Total</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${cartItems}">
                        <tr>
                            <td><c:out value="${item.productName}" /></td>
                            <td><c:out value="${item.quantity}" /></td>
                            <td>&#8377;<c:out value="${item.price}" /></td>
                            <td>&#8377;<c:out value="${item.quantity * item.price}" /></td>
                            <td>
                                <a href="${pageContext.request.contextPath}/remove/${item.id}" class="btn remove-btn">Remove</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <div class="cart-actions">
                <a href="${pageContext.request.contextPath}/clear" class="btn clear-btn">Clear Cart</a>
                <a href="${pageContext.request.contextPath}/checkout" class="btn checkout-btn">Proceed to Checkout</a>
				<a href="${pageContext.request.contextPath}/products" class="btn add-btn">Add More Items</a>
            </div>
        </c:if>

        <a href="${pageContext.request.contextPath}/home" class="btn home-btn">Back to Home</a>
    </div>
</body>
</html>