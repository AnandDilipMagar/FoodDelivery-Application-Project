<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
	<meta charset="UTF-8">
    <title>Order Bill</title>
    <link rel="stylesheet" type="text/css" href="${pageContext.request.contextPath}/css/orderBill.css">
    <style>
        body { font-family: Arial, sans-serif; background: #f8f9fa; margin: 0; padding: 20px; }
        .bill-container {
            max-width: 800px;
            margin: auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        h1 { color: #28a745; text-align: center; }
        h2 { margin-top: 0; color: #333; }
        .customer-details { margin-bottom: 20px; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 15px;
        }
        th, td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: center;
        }
        th { background: #007bff; color: #fff; }
        .total-section {
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            margin-top: 10px;
        }
        .actions {
            text-align: center;
            margin-top: 20px;
        }
        .actions button, .actions a {
            display: inline-block;
            margin: 8px;
            padding: 10px 18px;
            border: none;
            background: #007bff;
            color: #fff;
            text-decoration: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
            transition: 0.3s;
        }
        .actions button:hover, .actions a:hover {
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
    <div class="bill-container">
        <h1>✅ Order Placed Successfully!</h1>
        <h2>E-Bill</h2>

        <div class="customer-details">
            <p><strong>Order ID:</strong> ${order.id}</p>
            <p><strong>Customer Name:</strong> ${customer.name}</p>
            <p><strong>Email:</strong> ${customer.email}</p>
			<p><strong>Payment Method:</strong> ${paymentMethod}</p>

			<c:if test="${paymentMethod eq 'upi'}">
			    <p><strong>UPI ID:</strong> ${upiId}</p>
			</c:if>

			<c:if test="${paymentMethod eq 'card'}">
			    <p><strong>Card Payment:</strong> **** **** **** ${fn:substring(cardNumber, cardNumber.length()-4, cardNumber.length())}</p>
			    <p><strong>Expiry:</strong> ${expiryDate}</p>
			</c:if>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Product</th>
                    <th>Qty</th>
                    <th>Price</th>
                    <th>Total</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>${item.productName}</td>
                        <td>${item.quantity}</td>
                        <td>₹${item.price}</td>
                        <td>₹${item.quantity * item.price}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <div class="total-section">
            <h3>Grand Total: ₹${grandTotal}</h3>
        </div>

        <div class="actions">
            <button onclick="window.print()">🖨 Print Bill</button>
            <a href="${pageContext.request.contextPath}/home">🏠 Back to Home</a>
            <c:if test="${not empty order}">
                <a href="${pageContext.request.contextPath}/trackOrder.jsp?orderId=${order.id}" class="btn-track">🚚 Track Order</a>
            </c:if>
        </div>
    </div>
</body>
</html>